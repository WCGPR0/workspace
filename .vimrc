set nocompatible              " be iMproved, required
filetype off                  " required

" Use same autoload as Vim for nvim
"set rtp+=/.vim/autoload/plug.vim "Doesn't work, so we have
"plug.vim in both ~/.vim/auto/plug.vim and ~/.config/nvim/autoload/plug.vim

set rtp+=/usr/local/opt/fzf
call plug#begin()

Plug 'tpope/vim-fugitive'
"Plug 'vim-autoformat/vim-autoformat'
" Color scheme
Plug 'EdenEast/nightfox.nvim'
" CoC
Plug 'neoclide/coc.nvim', { 'branch': 'release' } " Vundle doesn't provide the option to specify the branch, so we have to build this from source if master, see #https://github.com/neoclide/coc.nvim/issues/3258
" Nerdtree (Tree Explorer)
Plug 'preservim/nerdtree' |
	\ Plug 'Xuyuanp/nerdtree-git-plugin'
" Telescope
Plug 'nvim-telescope/telescope.nvim', { 'branch': '0.1.x' }
Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-treesitter/nvim-treesitter'
" git-blame
Plug 'zivyangll/git-blame.vim'
" gh integrated in vim
Plug 'ldelossa/gh.nvim'

call plug#end()

" Carbonfox (nightfox) styles, mirroring live ~/.config/nvim/lua/plugins/nightfox.lua
if has('nvim')
  lua local ok, nf = pcall(require, 'nightfox'); if ok then nf.setup({ options = { transparent = false, terminal_colors = true, styles = { comments = 'italic', keywords = 'bold', functions = 'italic,bold', variables = 'bold' } } }) end
endif

filetype plugin indent on    " required

" fzf (native w/ vim)
" - Popup window (anchored to the bottom of the current window)
let g:fzf_layout = { 'down': '40%' }

syntax on
set number
" 120 character ruler
set colorcolumn=120

" make searches case-sensitive only if they contain upper-case characters
set ignorecase smartcase
" highlight current line
set cursorline
" keep more context when scrolling off the end of a buffer
set scrolloff=3
" Don't make backups at all
set nobackup
set nowritebackup
" True color mode! (Requires a fancy modern terminal, but iTerm works.)
set termguicolors

autocmd vimenter * ++nested colorscheme carbonfox
"Nerdtree (Tree Explorer) - https://github.com/preservim/nerdtree
"" Start NERDTree and put the cursor back in the other window.
autocmd VimEnter * NERDTree | wincmd p
" Close the tab if NERDTree is the only window remaining in it.
autocmd BufEnter * if winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif

" FZF & NerdTree compatability fix
" (https://github.com/junegunn/fzf/issues/453)
map <c-p> :FZF<CR>
nnoremap <silent> <expr> <c-p> (expand('%') =~ 'NERD_tree' ? "\<c-w>\<c-w>" : '').":FZF\<cr>"

map <c-t> :Telescope live_grep<CR>

" Check if NERDTree is open or active
function! IsNERDTreeOpen()        
  return exists("t:NERDTreeBufName") && (bufwinnr(t:NERDTreeBufName) != -1)
endfunction
" Call NERDTreeFind iff NERDTree is active, current window contains a modifiable
" file, and we're not in vimdiff
function! SyncTree()
  if &modifiable && IsNERDTreeOpen() && strlen(expand('%')) > 0 && !&diff
    NERDTreeFind
    wincmd p
  endif
endfunction
" Highlight currently open buffer in NERDTree
autocmd BufEnter * call SyncTree()
autocmd VimEnter * call SyncTree()

" Git blame
nnoremap <Leader>s :<C-u>call gitblame#echo()<CR>
