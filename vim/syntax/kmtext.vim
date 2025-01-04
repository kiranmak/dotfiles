" Vim syntax file
" Language: kmtext

if exists("b:current_syntax")
  syntax clear
end

" syn match kmtComment ' *#.*$'
syn match kmtComment '@km:.*$'
syn match kmtComment '@km>.*$'
syn match kmtComment '>>.*$'
syn match kmtComment 'kmak>.*$'
syn match kmtKeyPt   '@key>.*$'
syn match kmtKeyPt   '@KP>.*$'
syn match kmtKeyPt   '@key:.*$'
syn match kmQuest   '@ques:.*$'
syn match kmQuest   '@Q:.*$'
syn match kmQuest   '??:.*$'

syn match kmtHeading '^\d{0,2}\..*$'
syn match kmtHeading '^\d\{0,2}\.\d\{0,2}..*$'
syn match kmtHeading '^\d\.\d\{0,2}..*$'
syn match kmtHeading '^# .*$'
syn match kmtHeading '^## .*$'
syn match kmtHeading '^### .*$'

syn keyword kmtSection Subection
syn keyword kmtSection Section
syn keyword kmtSection Chapter

syn keyword kmtDirectiveBlock Slide
syn keyword kmtDirectiveBlock Strategy
syn keyword kmtDirectiveBlock Objective
syn keyword kmtDirectiveBlock Definition
syn keyword kmtDirectiveBlock Goal

syn keyword kmtDirectiveImportant Product
syn keyword kmtDirectiveImportant Roadmap
syn keyword kmtDirectiveImportant Problem-Statement
syn keyword kmtDirectiveImportant Summary

syn keyword kmtDirectiveControl MUST
syn keyword kmtDirectiveControl SHOULD
syn keyword kmtDirectiveControl should
syn keyword kmtDirectiveControl must

syn keyword kmtDirective Business
syn keyword kmtDirective Technical
syn keyword kmtDirective Advantage
syn keyword kmtDirective Value
syn keyword kmtDirective Competitive Install

syntax region O_Region start=/+--$/ end=/--+$/
syntax region I_Region start=/+--/ end=/--+/
syntax region R_Region start=/@km===/ end=/@km===/
"
" hi R_Region ctermfg=5 guifg='Magenta'
hi R_Region cterm=bold ctermfg=red guifg=lightred
hi I_Region ctermfg=10 guifg=blue
hi O_Region ctermfg=10 guifg=blue

" highlight
highlight Identifier ctermfg=99AA00
hi      kmtComment            ctermfg=124
hi link kmtDirectiveBlock     Keyword
hi link kmtDirectiveImportant Type
hi link kmtDirectiveControl   Keyword
hi      kmtDirective          ctermbg=LightYellow ctermfg=16
hi      kmtSection           cterm=bold ctermfg=40
hi      kmtHeading           ctermbg=LightGrey cterm=bold ctermfg=52
hi      kmtKeyPt             ctermfg=26
hi      kmQuest             ctermbg=LightCyan ctermfg=34

let b:current_syntax = "kmtext"
