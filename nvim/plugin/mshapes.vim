"
" mshapes.vim
" Author: Christian Doolittle
" Created: 15-Jun-2026
" Keymaps for common code-restructuring actions.
"

" For all references:
" A '█' full block is used to represent where the cursor will end up when a
" shape is created. This does not apply to one-line shapes.

augroup mshapes
au!


" make a doc comment above the current line
au FileType java,cs nno <buffer> md O**/<esc>O/**<cr>


" For reference below:
" ┌───────────────────────────────┐
" │ fn foo(a: Bar, b: Baz) void { ╞═╡ wide function
" ├───────────────────────────────┤
" │ fn foo(                       │
" │   a: Bar,                     ╞═╡ tall function
" │   b: Baz,█                    │
" │ ) void {                      │
" └───────────────────────────────┘

" tall function <-> wide function
nno mt ^f(a<cr><esc><cmd>s/, /,\r/g\|noh<cr>f)i,<cr><esc>=ab$%k$
nno mw vabJ%lxh%h<cmd>s/,)/)/\|noh<cr>


" For reference below:
" ┌─────────────────────┐
" │ if (foo) bar();     ╞═╡ one-liner
" ├─────────────────────┤
" │ if (foo)            ╞═╡ unbraced block
" │   bar();            │
" ├─────────────────────┤
" │ if (foo) { bar(); } ╞═╡ braced one-liner
" ├─────────────────────┤
" │ if (foo) {          │
" │   bar();█           ╞═╡ braced block
" │ }                   │
" └─────────────────────┘

" braced one-liner <-> braced block
nno m1 $va{J
nno m3 ^f{%i<cr><esc>%a<cr><esc><cmd>s/\s\+$//\|noh<cr>=aBj$

" unbraced block -> braced block
nno mb A {<esc>jA<cr>}<esc>k$

" one-liner -> unbraced block
nno m2 ^f(%a<cr><esc>==


augroup END
