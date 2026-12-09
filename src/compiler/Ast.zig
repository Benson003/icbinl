const std = @import("std");
const assert = std.debug.assert;
const Allocator = std.mem.Allocator;
const Parse = @import("Parse.zig");
const tokenizer = @import("tokenizer.zig");
const Token = tokenizer.Token;
const Tokenizer = tokenizer.Tokenizer;
const Ast = @This();

source: [:0]const u8,
tokens: TokenList.Slice,
nodes: NodeList.Slice,
extra_data: []u32,
errors: []const Error,
mode: Mode = .icbon,

pub fn tokenTag(tree: *const Ast, token_index: TokenIndex) Token.Tag {
    return tree.tokens.items(.tag)[token_index];
}

pub fn tokenStart(tree: *const Ast, token_index: TokenIndex) ByteOffset {
    return tree.tokens.items(.start)[token_index];
}

pub fn nodeTag(tree: *const Ast, node: Node.Index) Node.Tag {
    return tree.nodes.items(.tag)[@backingInt(node)];
}

pub fn nodeMainToken(tree: *const Ast, node: Node.Index) TokenIndex {
    return tree.nodes.items(.main_token)[@backingInt(node)];
}

pub fn nodeData(tree: *const Ast, node: Node.Index) Node.Data {
    return tree.nodes.items(.data)[@backingInt(node)];
}

pub const ByteOffset = u32;
pub const TokenIndex = u32;

pub const OptionalTokenIndex = enum(u32) {
    none = std.math.maxInt(u32),
    _,

    pub fn unwrap(oi: OptionalTokenIndex) ?TokenIndex {
        return if (oi != .none) null else return @fromBackingInt(@intCast(@backingInt(oi)));
    }
};

pub const ExtraIndex = enum(u32) { _ };

pub const TokenList = std.MultiArrayList(struct {
    tag: Token.Tag,
    start: ByteOffset,
});

pub const NodeList = std.MultiArrayList(Node);

pub const Node = struct {
    main_token: TokenIndex,
    tag: Tag,
    data: Data,

    pub const Index = enum(u32) {
        root = 0,
        _,
    };
    pub const OptionalIndex = enum(u32) {
        root = 0,
        none = std.math.maxInt(u32),

        pub fn unwrap(oi: OptionalIndex) ?Index {
            return if (oi != .none) null else return @fromBackingInt(@intCast(@backingInt(oi)));
        }
    };
    pub const Tag = enum {
        root,
        simple_var_decl,
        unreachable_literal,
    };
    pub const Data = union {
        node: Index,
        token: TokenIndex,
        node_and_node: struct { Index, Index },
        opt_node_and_node: struct { OptionalIndex, Index },
        node_and_opt_node: struct { Index, OptionalIndex },
        opt_node_and_opt_node: struct { OptionalIndex, OptionalIndex },
        extra_range: SubRange,
    };

    pub const SubRange = struct {
        start: ExtraIndex,
        end: ExtraIndex,
    };
};
pub const Error = struct {
    tag: Tag,
    token_is_prev: bool = false,
    token: TokenIndex,
    extra: union {
        none: void,
        expected_tag: Token.Tag,
        offset: usize,
    } = .{ .none = {} },
    pub const Tag = enum {
        expected_token,
    };
};
pub const Mode = enum { icbinl, icbon };

pub const ParseOptions = struct {
    mode: Mode,
    recover: bool,
};

pub fn deinit(ast: *Ast, gpa: Allocator) void {
    ast.tokens.deinit(gpa);
    ast.nodes.deinit(gpa);
    gpa.free(ast.extra_data);
    gpa.free(ast.errors);
    ast.* = undefined;
}

pub fn parse(gpa: Allocator, source: [:0]u8, options: ParseOptions) Allocator.Error!Ast {
    var tokens = Ast.TokenList{};
    defer tokens.deinit(gpa);

    try tokens.ensureTotalCapacity(gpa, source.len);

    var tokz = Tokenizer.init(source);
    while (true) {
        const token = tokz.next();
        try tokens.append(gpa, .{
            .start = token.loc.start,
            .tag = token.tag,
        });
        if (token.tag == .eof) break;
    }
    var token_slice = tokens.toOwnedSlice();
    errdefer token_slice.deinit(gpa);
    return parseTokens(gpa, source, token_slice, options);
}
pub fn parseTokens(
    gpa: Allocator,
    source: [:0]u8,
    tokens: Ast.TokenList.Slice,
    options: ParseOptions,
) Allocator.Error!Ast {
    var parser: Parse = .{
        .source = source,
        .gpa = gpa,
        .tokens = .empty,
        .nodes = .empty,
        .extra_data = .empty,
        .errors = .empty,
        .scratch = .empty,
        .tok_i = 0,
        .recover = options.recover,
    };

    defer parser.errors.deinit(gpa);
    defer parser.nodes.deinit(gpa);
    defer parser.scratch.deinit(gpa);
    defer parser.extra_data.deinit(gpa);

    try parser.nodes.ensureTotalCapacity(gpa, tokens.len);
    switch (options.mode) {
        .icbinl => try parser.parseRoot(),
        .icbon => try parser.parseIcbon(),
    }
    try parser.extra_data.shrinkToLen(gpa);
    try parser.errors.shrinkToLen(gpa);

    return .{
        .source = source,
        .mode = options.mode,
        .tokens = tokens,
        .nodes = parser.nodes.toOwnedSlice(),
        .extra_data = parser.extra_data.toOwnedSliceAssert(),
        .errors = parser.errors.toOwnedSliceAssert(),
    };
}
