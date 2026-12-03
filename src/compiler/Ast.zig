const std = @import("std");
const assert = std.debug.assert;
const tokenizer = @import("tokenizer.zig");
const Token = tokenizer.Token;
const Tokenizer = tokenizer.Tokenizer;
const Ast = @This();

source: [:0]const u8,
nodes: NodeList.Slice,
tokens: TokenList.Slice,
extra_data: []u32,

errors: []const Error,

pub const ByteOffset = u32;
pub const TokenIndex = u32;

pub const Location = struct {
    line: usize,
    column: usize,
    line_start: usize,
    line_end: usize,
};

pub const Span = struct {
    start: u32,
    end: u32,
    main: u32,
};

pub const OptionalTokenIndex = enum(u32) {
    none = std.math.maxInt(u32),
    _,

    pub fn fromOptional(oti: ?TokenIndex) OptionalTokenIndex {
        return if (oti) |ti| @fromBackingInt(@intCast(ti)) else .none;
    }

    pub fn fromToken(ti: TokenIndex) OptionalTokenIndex {
        return @fromBackingInt(@intCast(ti));
    }
    pub fn unwrap(oti: OptionalTokenIndex) ?TokenIndex {
        return if (oti == .none) null else @backingInt(oti);
    }
};

pub const ExtraIndex = enum(u32) {
    _,
};
pub const TokenList = std.MultiArrayList(struct {
    tag: Token.Tag,
    start: ByteOffset,
});

pub const NodeList = std.MultiArrayList(Node);

pub const Node = struct {
    tag: Tag,
    main_token: TokenIndex,
    data: Data,

    pub const Index = enum(u32) {
        root = 0,
        _,
        pub fn toOptional(i: Index) OptionalIndex {
            const result: OptionalIndex = @fromBackingInt(@intCast(@backingInt(i)));
            assert(result != .none);
            return result;
        }
    };
    pub const OptionalIndex = enum(u32) {
        root = 0,
        none = std.math.maxInt(u32),
        _,

        pub fn fromOptional(oi: ?Index) OptionalIndex {
            return if (oi) |i| i.toOptional() else .none;
        }
        pub fn unwrap(oi: OptionalIndex) ?Index {
            return if (oi == .none) null else @fromBackingInt(@intCast(@backingInt(oi)));
        }
    };

    pub const Data = union {
        node: Index,
        opt_node: OptionalIndex,
        token: TokenIndex,
        node_and_node: struct { Index, Index },
        opt_node_and_opt_node: struct { OptionalIndex, OptionalIndex },
        node_and_opt_node: struct { Index, OptionalIndex },
        opt_node_and_node: struct { OptionalIndex, Index },
        node_and_extra: struct { Index, ExtraIndex },
        extra_and_node: struct { ExtraIndex, Index },
        extra_and_opt_node: struct { ExtraIndex, OptionalIndex },
        node_and_token: struct { Index, TokenIndex },
        token_and_node: struct { TokenIndex, Index },
        token_and_token: struct { TokenIndex, TokenIndex },
        opt_node_and_token: struct { OptionalIndex, TokenIndex },
        opt_token_and_node: struct { OptionalTokenIndex, Index },
        opt_token_and_opt_node: struct { OptionalTokenIndex, OptionalIndex },
        opt_token_and_opt_token: struct { OptionalTokenIndex, OptionalTokenIndex },
        @"for": struct { ExtraIndex, For },
        extra_range: SubRange,
    };

    pub const For = bitpack struct(u32) {
        inputs: u31,
        has_else: bool,
    };
    pub const SubRange = struct {
        start: ExtraIndex,
        end: ExtraIndex,
    };
    pub const ArrayTypeSentinel = struct {
        sentinel: Index,
        elem_type: Index,
    };

    pub const ContainerField = struct {
        align_expr: Index,
        value_expr: Index,
    };
    pub const FnProto = struct {
        params_start: ExtraIndex,
        params_end: ExtraIndex,
        callconv_expr: OptionalIndex,
    };

    pub const Asm = struct {
        params_start: ExtraIndex,
        params_end: ExtraIndex,
    };
    pub const FnProtoOne = struct {
        param: OptionalIndex,
        callconv_expr: OptionalIndex,
    };
    pub const GlobalVarDecl = struct {
        type_node: OptionalIndex,
        align_node: OptionalIndex,
        addrspace_node: OptionalIndex,
        section_node: OptionalIndex,
    };
    pub const If = struct {
        then_expr: Index,
        else_expr: Index,
    };

    pub const LocalVarDecl = struct {
        type_node: Index,
        align_node: Index,
    };
    pub const PtrType = struct {
        sentinel: OptionalIndex,
        align_node: OptionalIndex,
        addrspace_node: OptionalIndex,
    };
    pub const PtrTypeBit = struct {
        sentinel: OptionalIndex,
        align_node: OptionalIndex,
        addrspace_node: OptionalIndex,
        bit_range_start: Index,
        bit_range_end: Index,
    };
    pub const Slice = struct {
        start: Index,
        end: Index,
    };
    pub const SliceSentinel = struct {
        start: Index,
        end: OptionalIndex,
        sentinel: Index,
    };
    pub const While = struct {
        cont_expr: OptionalIndex,
        then_expr: Index,
        else_expr: Index,
    };

    pub const WhileCont = struct {
        cont_expr: Index,
        then_expr: Index,
    };

    pub const Tag = enum {
        root,
        test_decl,
        global_var_decl,
        local_var_decl,
        simple_var_decl,
        align_var_decl,
        @"defer",
        field_access,
        equal_equal,
        bang_equal,
        less_than,
        greater_than,
        less_or_equal,
        greater_or_equal,
        assign_mul,
        assign_div,
        assign_mod,
        assign_add,
        assign_sub,
        assign_shl,
        assign_shr,
        assign_bit_and,
        assign_bit_xor,
        assign_bit_or,
        assign,
        assign_destructure,
        mul,
        div,
        mod,
        add,
        sub,
        shl,
        shr,
        bit_and,
        bit_xor,
        bit_or,
        bool_and,
        bool_or,
        bool_not,
        negation,
        bit_not,
        address_of,
        array_type,
        array_type_sentinel,
        ptr_type_alinged,
        ptr_type_sentinel,
        ptr_type,
        ptr_type_bit_range,
        slice_open,
        slice,
        slice_sentinel,
        deref,
        array_access,
        array_init_one,
        array_init_one_comma,
        array_init_dot_two,
        array_init_dot_two_comma,
        array_init_dot,
        array_init_dot_comma,
        array_init,
        array_init_comma,
        struct_init_one,
        struct_init_one_comma,
        struct_init_dot_two,
        struct_init_dot_two_comma,
        struct_init_dot,
        struct_init_dot_comma,
        struct_init,
        struct_init_comma,
        call_one,
        call_one_comma,
        call,
        call_comma,
        @"switch",
        switch_case_one,
        switch_case_inline_one,
        switch_case,
        switch_case_inline,
        switch_range,
        while_simple,
        while_cont,
        @"while",
        for_simple,
        @"for",
        for_range,
        @"if",
        @"continue",
        @"break",
        @"return",
        fn_proto_one,
        fn_proto,
        fn_decl,
        char_literal,
        number_literal,
        unreachable_literal,
        identifier,
        enum_literal,
        string_literal,
        multiline_string_literal,
        grouped_expression,
        builtin_call_two,
        builtin_call_two_comma,
        builtin_call,
        builtin_call_comma,
        error_set_decl,
        container_decl,
        container_decl_trailing,
        container_decl_arg,
        container_decl_arg_trailing,
        container_field_init,
        container_field_align,
        container_field,
        @"comptime",
        block_two,
        block_two_semicolon,
        block,
        block_semicolon,
        error_value,

        pub fn isContainerField(tag: Tag) bool {
            return switch (tag) {
                .container_field,
                .container_field_init,
                .container_field_align,
                => true,
                else => false,
            };
        }
    };
};

pub const Error = struct {
    tag: Tag,
    is_note: bool = false,
    token_is_prev: bool = false,
    token: TokenIndex,
    extra: union {
        none: void,
        expected_tag: Token.Tag,
        offset: usize,
    } = .{ .none = {} },

    pub const Tag = enum {
        chained_comparison_operators,
        decl_between_fields,
        expected_block,
        expected_block_or_assignment,
        expected_block_or_expr,
        expected_block_or_field,
        expected_container_members,
        expected_expr,
        expected_expr_or_assignment,
    };
};

pub const full = struct {
    pub const ArrayInit = struct {
        ast: Components,
        pub const Components = struct {
            lbrace: TokenIndex,
            elements: []const Node.Index,
            type_expr: Node.OptionalIndex,
        };
    };
};
