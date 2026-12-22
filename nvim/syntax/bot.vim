" Clear old syntax definitions
syntax clear

" Define some simple rules

syntax match JumpTarget        "\([^ \t:]\+\)" contains=botComment
syntax keyword infoType      none energy red green blue x y ix age pc health flux material color fire water rocket lazer lava temperature
syntax match direction        "\(\s\|\^\)\@<=\c\(n\|e\|s\|w\|nw\|ne\|sw\|se\)\($\|\s\)\@="
syntax match botLabel        "^\s*\zs\(\w\|\.\)\+\ze:"
" TODO ask gpt4 to support negative numbers
syntax match botHexOrDecimal "\<\(0x\x\+\|\d\+\)\>"
"al|eq|ne|cs|cc|mi|pl|vs|fl|hi|ls|ge|lt|gt|le
syn match register             "\<\c\(r[0-7]\)\>"

"syntax match ConditionGroup "\(\.\)\?\c\(al\|eq\|ne\|cs\|cc\|mi\|pl\|vs\|fl\|hi\|ls\|ge\|lt\|gt\|le\)\>"

syntax match Opcode "\c\<\(frk\|call\|hlt\|dc\|hcf\|rest\|ret\|go\|rand\|time\|dir\|inc\|dec\|send\|recv\|mark\|spot\|push\|pop\|ldr\|str\|sub\|sbc\|jmp\|rjmp\|setc\|add\|mul\|cmp\|lbi\|lsr\|lsl\|and\|zap\|fab\|put\|cut\|rkt\|movi\|scn\|findb\|findm\|movs\|nav\|mov\|eat\|clr\|red\|green\|blue\|divu\|divs\|movi0\)" contained

syntax match Condition "\c\(al\|eq\|ne\|cs\|cc\|mi\|pl\|vs\|fl\|hi\|ls\|ge\|lt\|gt\|le\)\>" contained

" Define the larger pattern that contains either
syntax match OpCond "\c\<\(frk\|call\|hlt\|dc\|hcf\|rest\|ret\|go\|rand\|time\|dir\|inc\|dec\|send\|recv\|mark\|spot\|push\|pop\|ldr\|str\|sub\|sbc\|jmp\|rjmp\|setc\|add\|mul\|cmp\|lbi\|lsr\|lsl\|and\|zap\|fab\|put\|cut\|rkt\|movi\|scn\|findb\|findm\|movs\|mov\|nav\|eat\|clr\|red\|green\|blue\|divu\|divs\|movi0\)\(\(\.\)\?\c\(al\|eq\|ne\|cs\|cc\|mi\|pl\|vs\|fl\|hi\|ls\|ge\|lt\|gt\|le\)\)\?\>" contains=Opcode,Condition

syntax match botComment        "\s*;.*$"

highlight link Opcode          Keyword
highlight link botHexOrDecimal Number
highlight link botLabel        Label
highlight link register        Register
highlight link infoType        InfoType
highlight link direction       Special
highlight link JumpTarget      Label
highlight link botComment      Comment

hi Register       gui=NONE   guifg=blue      guibg=#507b8f
hi InfoType       gui=NONE   guifg=yellow    guibg=#306b8f "guibg=NONE
hi Condition      gui=ITALIC guifg=violet    guibg=#306b8f "guibg=NONE
