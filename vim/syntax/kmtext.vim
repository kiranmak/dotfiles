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

syn match kmtHeading '^\d\..*$'
syn match kmtHeading '^\d\.\d\..*$'
syn match kmtHeading '^\d\.\d\.\d\..*$'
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


" highlight
highlight Identifier ctermfg=99AA00
hi      kmtComment            ctermfg=red
hi link kmtDirectiveBlock     Keyword
hi link kmtDirectiveImportant Type
hi link kmtDirectiveControl   Keyword
hi      kmtDirective          ctermbg=LightYellow ctermfg=16
hi      kmtSection           cterm=bold ctermfg=40
hi      kmtHeading           ctermbg=LightGrey cterm=bold ctermfg=52
hi      kmtKeyPt             ctermfg=25

let b:current_syntax = "kmtext"
