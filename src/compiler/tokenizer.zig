// Copyright (c) 2026 Onyedika Nwankwo Benson
// All rights reserved.
//
// This source code is licensed under the BSD 3-Clause License found in the
// LICENSE file in the root directory of this source tree.

const std = @import("std");

pub const Token = struct {
    loc: Loc,
    tag: Tag,
    pub const Loc = struct {
        start: u32,
        end: u32,
    };

    pub const keywords = std.StaticStringMap(Tag).initComptime(.{
        .{ "const", .keyword_const },
        .{ "var", .keyword_var },
        .{ "pub", .keyword_pub },
        .{ "export", .keyword_export },
        .{ "extern", .keyword_extern },
        .{ "linksection", .keyword_linksection },
        .{ "addrspace", .keyword_addrspace },
        .{ "inline", .keyword_inline },
        .{ "noinline", .keyword_noinline },
        .{ "func", .keyword_func },
        .{ "enum", .keyword_enum },
        .{ "union", .keyword_union },
        .{ "struct", .keyword_struct },
        .{ "error", .keyword_error },
        .{ "if", .keyword_if },
        .{ "else", .keyword_else },
        .{ "switch", .keyword_switch },
        .{ "for", .keyword_for },
        .{ "while", .keyword_while },
        .{ "loop", .keyword_loop },
        .{ "defer", .keyword_defer },
        .{ "continue", .keyword_continue },
        .{ "comptime", .keyword_comptime },
        .{ "aligned", .keyword_aligned },
        .{ "packed", .keyword_packed },
        .{ "unreachable", .keyword_unreachable },
        .{ "test", .keyword_test },
        .{ "break", .keyword_break },
        .{ "volatile", .keyword_volatile },
        .{ "allowzero", .keyword_allowzero },
        .{ "opaque", .keyword_opaque },
        .{ "anytype", .keyword_anytype },
        .{ "rawptr", .keyword_rawptr },
        .{ "noalias", .keyword_noalias },
        .{ "threadlocal", .keyword_threadlocal },
    });

    pub const Tag = enum {
        keyword_const,
        keyword_var,
        keyword_pub,
        keyword_export,
        keyword_extern,
        keyword_linksection,
        keyword_addrspace,
        keyword_inline,
        keyword_noinline,
        keyword_function,
        keyword_enum,
        keyword_union,
        keyword_struct,
        keyword_error,
        keyword_if,
        keyword_else,
        keyword_switch,
        keyword_for,
        keyword_while,
        keyword_defer,
        keyword_continue,
        keyword_comptime,
        keyword_aligned,
        keyword_packed,
        keyword_unreachable,
        keyword_test,
        keyword_break,
        keyword_volatile,
        keyword_allowzero,
        keyword_opaque,
        keyword_anytype,
        keyword_loop,
        keyword_rawptr,
        keyword_noalias,
        keyword_threadlocal,

        semicolon,
        comma,
        colon,
        equal,
        equal_equal,
        equal_r_angle,
        plus,
        plus_equal,
        minus,
        minus_equal,
        star,
        star_equal,
        slash,
        slash_equal,
        tilde,
        caret,
        caret_equal,
        bang,
        bang_equal,
        percent,
        percent_equal,
        pipe,
        pipe_pipe,
        pipe_equal,
        amperstand,
        amperstand_amperstand,
        amperstand_equal,
        dot,
        dot2,
        dot3,
        dot_star,
        l_angle,
        l_angle_equal,
        l_angle_l_angle,
        l_angle_l_angle_equal,
        r_angle,
        r_angle_equal,
        r_angle_r_angle,
        r_angle_r_angle_equal,
        l_brace,
        r_brace,
        l_bracket,
        r_bracket,
        l_paren,
        r_paren,

        char_literal,
        string_literal,
        multi_line_string_literal,
        number_literal,
        identifier,
        doc_comment,
        container_doc_comment,

        invalid,
        comp_var,
        builtin,
        comment,
        eof,

        pub fn lexeme(tag: Tag) ?[]const u8 {
            return switch (tag) {
                .invalid,
                .char_literal,
                .string_literal,
                .multi_line_string_literal,
                .number_literal,
                .identifier,
                .builtin,
                .comp_var,
                .doc_comment,
                .container_doc_comment,
                .eof,
                => null,

                .keyword_const => "const",
                .keyword_var => "var",
                .keyword_pub => "pub",
                .keyword_export => "export",
                .keyword_extern => "extern",
                .keyword_linksection => "linksection",
                .keyword_addrspace => "addrspace",
                .keyword_inline => "inline",
                .keyword_noinline => "noinline",
                .keyword_function => "function",
                .keyword_enum => "enum",
                .keyword_union => "union",
                .keyword_struct => "struct",
                .keyword_error => "error",
                .keyword_if => "if",
                .keyword_else => "else",
                .keyword_switch => "switch",
                .keyword_for => "for",
                .keyword_while => "while",
                .keyword_defer => "defer",
                .keyword_continue => "continue",
                .keyword_comptime => "comptime",
                .keyword_aligned => "aligned",
                .keyword_packed => "packed",
                .keyword_unreachable => "unreachable",
                .keyword_test => "test",
                .keyword_break => "break",
                .keyword_volatile => "volatile",
                .keyword_allowzero => "allowzero",
                .keyword_anytype => "anytype",
                .keyword_loop => "loop",
                .keyword_opaque => "opaque",

                .semicolon => ";",
                .comma => ",",
                .colon => ":",
                .equal => "=",
                .equal_equal => "==",
                .equal_r_angle => "=>",
                .plus => "+",
                .plus_equal => "+=",
                .minus => "-",
                .minus_equal => "-=",
                .star => "*",
                .star_equal => "*=",
                .slash => "/",
                .slash_equal => "/=",
                .tilde => "~",
                .caret => "^",
                .caret_equal => "^=",
                .bang => "!",
                .bang_equal => "!=",
                .percent => "%",
                .percent_equal => "%=",
                .pipe => "|",
                .pipe_pipe => "||",
                .pipe_equal => "|=",
                .amperstand => "&",
                .amperstand_amperstand => "&&",
                .amperstand_equal => "&=",
                .dot => ".",
                .dot2 => "..",
                .dot_star => ".*",
                .dot3 => "...",
                .l_angle => "<",
                .l_angle_equal => "<=",
                .l_angle_l_angle => "<<",
                .l_angle_l_angle_equal => "<<=",
                .r_angle => ">",
                .r_angle_equal => ">=",
                .r_angle_r_angle => ">>",
                .r_angle_r_angle_equal => ">>=",
                .l_brace => "{",
                .r_brace => "}",
                .l_bracket => "[",
                .r_bracket => "]",
            };
        }

        pub fn symbol(tag: Tag) []const u8 {
            return tag.lexeme() orelse switch (tag) {
                .invalid => "invalid token",
                .char_literal => "a char literal",
                .string_literal => "a string literal",
                .multi_line_string_literal => "a multiline string literal",
                .number_literal => "a number literal",
                .identifier => "an identifier",
                .builtin => "a builtin function",
                .comp_var => "a compiler variable",
                .container_doc_comment, .doc_comment => "a document comment",
                .eof => "EOF",
                else => unreachable,
            };
        }
    };
    pub fn getKeyword(bytes: []const u8) ?Tag {
        return keywords.get(bytes);
    }
    pub fn isCompilerVar(bytes: []const u8) Tag {
        return if (bytes.len >= 8 and std.mem.eql(u8, "__icbnl_", bytes[0..8])) .comp_var else .identifier;
    }
};

const token_string =
    \\{{
    \\  "tag_name": "{s}",
    \\  "string": "{s}",
    \\  "loc":{{
    \\      "start":"{d}",
    \\      "end":"{d}"
    \\  }}
    \\}}
    \\
;

pub const Tokenizer = struct {
    index: u32,
    buffer: [:0]const u8,

    pub fn dump(self: *Tokenizer, token: *const Token, writer: *std.Io.Writer) !void {
        try writer.print(token_string, .{
            @tagName(token.tag),
            self.buffer[token.loc.start..token.loc.end],
            token.loc.start,
            token.loc.end,
        });
        try writer.flush();
    }

    pub fn init(buffer: [:0]const u8) Tokenizer {
        return .{
            .buffer = buffer,
            .index = if (std.mem.startsWith(u8, buffer, "\xEF\xBB\xBF")) 3 else 0,
        };
    }

    const State = enum {
        start,
        int,
        int_period,
        int_exponent,
        float,
        float_exponent,
        l_angle,
        l_angle_l_angle,
        r_angle,
        r_angle_r_angle,
        percent,
        bang,
        equal,
        plus,
        minus,
        star,
        slash,
        pipe,
        amperstand,
        caret,
        dot,
        dot2,
        string,
        string_backslash,
        char,
        char_backslash,
        multiline_string_literal_line,
        identifier,
        invalid,
        builtin,
        comment,
        backslash,
        expect_newline,
    };

    pub fn next(self: *Tokenizer) Token {
        var result: Token = .{
            .tag = undefined,
            .loc = .{
                .start = self.index,
                .end = undefined,
            },
        };

        state: switch (State.start) {
            .start => switch (self.buffer[self.index]) {
                0 => {
                    if (self.index == self.buffer.len) {
                        return .{
                            .tag = .eof,
                            .loc = .{ .start = self.index, .end = self.index },
                        };
                    } else {
                        continue :state .invalid;
                    }
                },

                ' ', '\t', '\n', '\r' => {
                    self.index += 1;
                    result.loc.start = self.index;
                    continue :state .start;
                },

                ',' => {
                    self.index += 1;
                    result.tag = .comma;
                },

                '{' => {
                    self.index += 1;
                    result.tag = .l_brace;
                },

                '}' => {
                    self.index += 1;
                    result.tag = .r_brace;
                },

                '(' => {
                    self.index += 1;
                    result.tag = .l_paren;
                },

                ')' => {
                    self.index += 1;
                    result.tag = .r_paren;
                },

                '[' => {
                    self.index += 1;
                    result.tag = .l_bracket;
                },

                ']' => {
                    self.index += 1;
                    result.tag = .r_bracket;
                },

                '~' => {
                    self.index += 1;
                    result.tag = .tilde;
                },

                'a'...'z', 'A'...'Z', '_' => {
                    result.tag = .identifier;
                    continue :state .identifier;
                },
                '0'...'9' => {
                    result.tag = .number_literal;
                    continue :state .int;
                },

                '"' => {
                    result.tag = .string_literal;
                    continue :state .string;
                },
                '\'' => {
                    result.tag = .char_literal;
                    continue :state .char;
                },

                '.' => continue :state .dot,
                '!' => continue :state .bang,
                '%' => continue :state .percent,
                '+' => continue :state .plus,
                '-' => continue :state .minus,
                '*' => continue :state .star,
                '/' => continue :state .slash,
                '\\' => continue :state .backslash,
                '<' => continue :state .l_angle,
                '>' => continue :state .r_angle,
                '&' => continue :state .amperstand,
                '|' => continue :state .pipe,
                '^' => continue :state .caret,
                '@' => continue :state .builtin,
                '=' => continue :state .equal,
                else => continue :state .invalid,
            },
            .expect_newline => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    0 => {
                        if (self.index == self.buffer.len) {
                            result.tag = .invalid;
                        } else {
                            continue :state .invalid;
                        }
                    },
                    '\n' => {
                        self.index += 1;
                        result.loc.start = self.index;
                        continue :state .start;
                    },
                    else => continue :state .invalid,
                }
            },
            .dot => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    '.' => continue :state .dot2,
                    '*' => {
                        self.index += 1;
                        result.tag = .dot_star;
                    },

                    else => result.tag = .dot,
                }
            },
            .dot2 => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    '.' => {
                        result.tag = .dot3;
                        self.index += 1;
                    },
                    else => result.tag = .dot2,
                }
            },
            .percent => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    '=' => {
                        result.tag = .percent_equal;
                        self.index += 1;
                    },
                    else => result.tag = .percent,
                }
            },
            .bang => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    '=' => {
                        result.tag = .bang_equal;
                        self.index += 1;
                    },
                    else => result.tag = .bang,
                }
            },
            .equal => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    '=' => {
                        result.tag = .equal_equal;
                        self.index += 1;
                    },
                    '>' => {
                        result.tag = .equal_r_angle;
                        self.index += 1;
                    },
                    else => result.tag = .equal,
                }
            },
            .plus => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    '=' => {
                        result.tag = .plus_equal;
                        self.index += 1;
                    },
                    else => result.tag = .plus,
                }
            },
            .multiline_string_literal_line => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    0 => if (self.index != self.buffer.len) {
                        continue :state .invalid;
                    },
                    '\n' => {},
                    '\r' => if (self.buffer[self.index + 1] != '\n') {
                        continue :state .invalid;
                    },
                    0x01...0x09, 0x0b...0x0c, 0x0e...0x1f, 0x7f => continue :state .invalid,
                    else => continue :state .multiline_string_literal_line,
                }
            },
            .minus => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    '=' => {
                        result.tag = .minus_equal;
                        self.index += 1;
                    },
                    else => result.tag = .minus,
                }
            },
            .caret => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    '=' => {
                        result.tag = .caret_equal;
                        self.index += 1;
                    },
                    else => result.tag = .caret,
                }
            },
            .star => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    '=' => {
                        result.tag = .star_equal;
                        self.index += 1;
                    },
                    else => result.tag = .star,
                }
            },

            .slash => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    '=' => {
                        result.tag = .slash_equal;
                        self.index += 1;
                    },
                    '/' => continue :state .comment,
                    else => result.tag = .slash,
                }
            },
            .comment => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    0 => {
                        if (self.index == self.buffer.len) {
                            result.tag = .comment;
                        } else {
                            continue :state .invalid;
                        }
                    },
                    '\n', '\r' => {
                        result.tag = .comment;
                        self.index += 1;
                    },
                    else => continue :state .comment,
                }
            },

            .backslash => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    0 => result.tag = .invalid,
                    '\\' => {
                        result.tag = .multi_line_string_literal;
                        continue :state .multiline_string_literal_line;
                    },
                    '\n' => result.tag = .invalid,
                    else => continue :state .invalid,
                }
            },

            .amperstand => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    '=' => {
                        result.tag = .amperstand_equal;
                        self.index += 1;
                    },
                    '&' => {
                        result.tag = .amperstand_amperstand;
                        self.index += 1;
                    },
                    else => result.tag = .amperstand,
                }
            },

            .pipe => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    '=' => {
                        result.tag = .pipe_equal;
                        self.index += 1;
                    },
                    '|' => {
                        result.tag = .pipe_pipe;
                        self.index += 1;
                    },
                    else => result.tag = .pipe,
                }
            },

            .l_angle => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    '=' => {
                        result.tag = .l_angle_equal;
                        self.index += 1;
                    },
                    '<' => continue :state .l_angle_l_angle,
                    else => result.tag = .l_angle,
                }
            },

            .l_angle_l_angle => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    '=' => {
                        result.tag = .l_angle_l_angle_equal;
                        self.index += 1;
                    },
                    else => result.tag = .l_angle_l_angle,
                }
            },

            .r_angle => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    '=' => {
                        result.tag = .r_angle_equal;
                        self.index += 1;
                    },
                    '>' => continue :state .r_angle_r_angle,
                    else => result.tag = .r_angle,
                }
            },

            .r_angle_r_angle => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    '=' => {
                        result.tag = .r_angle_r_angle_equal;
                        self.index += 1;
                    },
                    else => result.tag = .r_angle_r_angle,
                }
            },

            .builtin => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    0, '\n' => result.tag = .invalid,
                    '"' => {
                        result.tag = .identifier;
                        continue :state .string;
                    },
                    'a'...'z', 'A'...'Z', '_' => continue :state .builtin,
                    else => result.tag = .builtin,
                }
            },
            .int => switch (self.buffer[self.index]) {
                '.' => continue :state .int_period,
                'a'...'d', 'g'...'o', 'q'...'z', 'A'...'D', 'G'...'O', 'Q'...'Z', '0'...'9', '_' => {
                    self.index += 1;
                    continue :state .int;
                },
                'e', 'E', 'p', 'P' => {
                    continue :state .int_exponent;
                },
                else => {},
            },
            .int_period => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    'a'...'d', 'g'...'o', 'q'...'z', 'A'...'D', 'G'...'O', 'Q'...'Z', '0'...'9', '_' => {
                        self.index += 1;
                        continue :state .float;
                    },
                    'e', 'E', 'p', 'P' => {
                        continue :state .float_exponent;
                    },
                    else => self.index -= 1,
                }
            },
            .int_exponent => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    '-', '+' => {
                        self.index += 1;
                        continue :state .float;
                    },
                    else => continue :state .int,
                }
            },

            .float => switch (self.buffer[self.index]) {
                'a'...'d', 'g'...'o', 'q'...'z', 'A'...'D', 'G'...'O', 'Q'...'Z', '0'...'9', '_' => {
                    self.index += 1;
                    continue :state .float;
                },
                'e', 'E', 'p', 'P' => {
                    continue :state .float_exponent;
                },
                else => {},
            },
            .float_exponent => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    '-', '+' => {
                        self.index += 1;
                        continue :state .float;
                    },
                    else => continue :state .float,
                }
            },

            .string => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    0 => {
                        if (self.index != self.buffer.len) {
                            continue :state .invalid;
                        } else {
                            result.tag = .invalid;
                        }
                    },
                    '"' => self.index += 1,
                    '\n' => result.tag = .invalid,
                    '\\' => continue :state .string_backslash,
                    0x01...0x09, 0x0b...0x1f, 0x7f => {
                        continue :state .invalid;
                    },
                    else => continue :state .string,
                }
            },
            .string_backslash => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    0, '\n' => result.tag = .invalid,
                    0x01...0x09, 0x0b...0x1f, 0x7f => {
                        continue :state .invalid;
                    },
                    else => continue :state .string,
                }
            },
            .char => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    0 => {
                        if (self.index != self.buffer.len) {
                            continue :state .invalid;
                        } else {
                            result.tag = .invalid;
                        }
                    },
                    '\'' => self.index += 1,
                    '\n' => result.tag = .invalid,
                    '\\' => continue :state .char_backslash,
                    0x01...0x09, 0x0b...0x1f, 0x7f => {
                        continue :state .invalid;
                    },
                    else => continue :state .char_backslash,
                }
            },
            .char_backslash => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    0, '\n' => result.tag = .invalid,
                    0x01...0x09, 0x0b...0x1f, 0x7f => {
                        continue :state .invalid;
                    },
                    else => continue :state .char,
                }
            },
            .identifier => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    'a'...'z', 'A'...'Z', '_', '0'...'9' => continue :state .identifier,
                    else => {
                        const ident = self.buffer[result.loc.start..self.index];
                        if (Token.getKeyword(ident)) |tag| {
                            result.tag = tag;
                        } else {
                            result.tag = Token.isCompilerVar(ident);
                        }
                    },
                }
            },

            .invalid => {
                self.index += 1;
                switch (self.buffer[self.index]) {
                    0 => if (self.index == self.buffer.len) {
                        result.tag = .invalid;
                    } else {
                        continue :state .invalid;
                    },
                    '\n' => result.tag = .invalid,
                    else => continue :state .invalid,
                }
            },
        }

        result.loc.end = self.index;
        return result;
    }
};
