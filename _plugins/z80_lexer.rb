# frozen_string_literal: true

# Custom Rouge lexer for Z80 assembly used by this documentation site.
#
# Attribution (MIT-licensed reference grammar):
# - Project: https://github.com/Imanolea/z80asm-vscode
# - Source: syntaxes/z80-asm.tmLanguage
# - Copyright (c) 2016 Imanol Barriuso
#
# This lexer reimplements token categories and mnemonic/register/directive
# sets from the reference grammar for Rouge/Jekyll.

require "rouge"

module Rouge
  module Lexers
    class Z80 < RegexLexer
      title "Z80 Assembly"
      desc "Zilog Z80 assembly language"

      tag "z80"
      aliases "asm", "z80asm"
      filenames "*.z80", "*.asm", "*.s"
      mimetypes "text/x-z80", "text/x-asm"

      state :root do
        mixin :whitespace
        mixin :strings

        # Labels (for example: loop:)
        rule %r/[A-Za-z_.$?@~][\w.$?@~]*:/, Name::Label

        # Data/assembler directives inspired by the VS Code grammar.
        rule %r/\b(?:defm|defb|defs|defw|org|equ|ent|disp|db|dw)\b/i, Keyword::Declaration

        # Z80 condition codes.
        rule %r/\b(?:z|nz|c|nc|m|p|pe|po)\b/i, Keyword::Constant

        # Z80 instructions.
        rule %r/\b(?:adc|add|and|bit|call|ccf|cp|cpd|cpdr|cpi|cpir|cpl|daa|dec|di|djnz|ei|ex|exx|halt|im|in|inc|ind|indr|ini|inir|jp|jr|ld|lda|ldd|lddr|ldi|ldir|neg|nop|nv|or|otdr|otir|out|outd|outi|pop|push|res|ret|reti|retn|rl|rla|rlc|rlca|rld|rr|rra|rrc|rrca|rrd|rst|sbc|scf|set|sla|sra|srl|sub|swap|stop|xor)\b/i, Keyword

        # Registers and register pairs.
        rule %r/\b(?:af'|af|bc|de|hl|pc|sp|ixh|ixl|iyh|iyl|ix|iy|a|b|c|d|e|f|h|l|i|r|hli|hld|z)\b/i, Name::Builtin

        # Numeric formats used in the reference grammar.
        rule %r/[#$%]-?(?:0x)?[0-9a-f]+\b/i, Num::Hex
        rule %r/\b0x[0-9a-f]+\b/i, Num::Hex
        rule %r/\b-?\d+\b/, Num::Integer

        rule %r/[,():\[\]]+/, Punctuation
        rule %r/[&|^<>+*\/%~-]+/, Operator

        # Symbols/identifiers.
        rule %r/[A-Za-z_.$?@~][\w.$?@~]*/, Name
      end

      state :strings do
        rule %r/"(?:\\.|[^"\\])*"/, Str::Double
        rule %r/'(?:\\.|[^'\\])*'/, Str::Single
      end

      state :whitespace do
        rule %r/\s+/, Text
        rule %r/;.*$/, Comment::Single
      end
    end
  end
end
