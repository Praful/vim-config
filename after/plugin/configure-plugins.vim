"=============================================================================
"
" File: configure-plugins.vim
" Description: Set mappings, etc once plugins have been loaded. 
"              Plugin pre-load work is done in vimrc.
" Author: Praful https://github.com/Praful/vim-config
" Licence: GPL v3
"=============================================================================

let g:airline#extensions#searchcount#enabled = 0
" * enable/disable coc integration >
let g:airline#extensions#coc#enabled = 1
" * change error symbol: >
let airline#extensions#coc#error_symbol = 'E:'
" * change warning symbol: >
let airline#extensions#coc#warning_symbol = 'W:'
" * enable/disable coc status display >
let g:airline#extensions#coc#show_coc_status = 1
" * change the error format (%C - error count, %L - line number): >
let airline#extensions#coc#stl_format_err = '%C(L%L)'
" * change the warning format (%C - error count, %L - line number): >
let airline#extensions#coc#stl_format_warn = '%C(L%L)'
" disables display of git change counts which produces an error in nvim healthcheck
let g:airline#extensions#hunks#enabled = 0

" https://github.com/andymass/vim-matchup#deferred-highlighting
let g:matchup_matchparen_deferred = 1
let g:matchup_delim_stopline      = 5000000 " generally
let g:matchup_matchparen_stopline = 5000000  " for match highlighting only
let g:matchup_matchparen_timeout = 5000
let g:matchup_matchparen_insert_timeout = 2500

" ---------------
" FZF MRU
" ---------------
let g:fzf_mru_case_sensitive = 0


" ---------------
" Speeddating
" ---------------
if exists("g:loaded_speeddating")
  " 20131105 - now hooked to speeddating in ~\vimfiles\after\plugin\speeddating.vim
  " +/-: Increment number
  " nnoremap + <c-a>
  " nnoremap - <c-x>
  " Disable default key mappings
  let g:speeddating_no_mappings=1
  SpeedDatingFormat %d%[/-]%m%1%Y
  "dd/mm/yyyy hh:mm:ss [timezone] = SQL format 
  SpeedDatingFormat %d%[/-]%m%1%Y%[ T_-]%H:%M:%S%?[Z]  

  " Define some aliases. Defaults to ^A/^X
  nmap  +     <Plug>SpeedDatingUp
  nmap  -     <Plug>SpeedDatingDown

  vmap  +     <Plug>SpeedDatingUp
  vmap  -     <Plug>SpeedDatingDown
endif


" ---------------
" Bufkill
" ---------------
"close current buffer - use uppercase bufkill plugin command to close buffer without
"closing window
" noremap <leader>q :BD<CR>
nnoremap Q :BD<CR>


" ---------------
" Unimpaired
" ---------------
"  not using plugin
" if exists("g:loaded_unimpaired")
  " "Provide aliases for moving lines up/down (m=meta key, which on Windows is Alt)
  " nmap <m-k> [e
  " nmap <m-j> ]e
  " vmap <m-k> [egv
  " vmap <m-j> ]egv
" endif

" ---------------
" Ruby
" ---------------
" Execute current buffer as ruby
" This is replaced by forrestgump plugin, which uses <leader>r to run file or selected lines.
"map <leader>rr :w !ruby<CR>map <S-r> :w !ruby<CR>
if has("autocmd")
  augroup PK1
    autocmd!
    autocmd FileType ruby,eruby let g:rubycomplete_buffer_loading = 1
    autocmd FileType ruby,eruby let g:rubycomplete_rails = 1
    autocmd FileType ruby,eruby let g:rubycomplete_classes_in_global = 1

    " Set ruby compiler
    autocmd FileType ruby compiler ruby
  augroup END
endif

" For the vim ruby do plugin, set the command to run a command.
"- RB for Ruby
"- RS for RSpec
"- RR for Rails
let g:ruby_doc_command='explorer.exe '
let ruby_operators = 1

" ---------------
" Shell
" ---------------
" F11 puts vim in full screen; hide menu and toolbar (e hides the tabs)
let g:shell_fullscreen_items='mT'
" disable always on top
let g:shell_fullscreen_always_on_top = 0

" ---------------
" NERDCommenter
" ---------------

" Note: to set NERDCommenter global vars, do before initialising plugin in 
" plugins.vim
"
"Toggle comments
"https://vi.stackexchange.com/questions/26611/is-it-possible-to-map-control-forward-slash-with-vim
"https://stackoverflow.com/questions/9051837/how-to-map-c-to-toggle-comments-in-vim
nmap <C-/>   <Plug>NERDCommenterToggle
vmap <C-/>   <Plug>NERDCommenterToggle<CR>gv


" ---------------
" Bbye (Buffer Bye)
" ---------------
nnoremap <Leader>bd :Bdelete<CR>

" ---------------
" vim-plug
" ---------------
nnoremap <Leader>bi :PlugInstall<cr>
nnoremap <nowait> <Leader>bu :PlugUpdate<cr>
"Upgrade plug-in manager
nnoremap <Leader>bp :PlugUpgrade<cr>
" Run :PlugClean. It will detect and remove undeclared plugins.
nnoremap <Leader>bc :PlugClean<cr>

" ---------------
" pydoc
" ---------------
let g:pydoc_cmd = 'python3 -m pydoc'
let g:pydoc_highlight=0
" percentage of current window
let g:pydoc_window_lines=0.5
" ---------------
" Ruff Linter

function! RuffSortImports()
    let l:pos = getpos('.')
    silent execute '!ruff check --select I --fix ' . shellescape(expand('%:p'))
    edit!
    call setpos('.', l:pos)
endfunction
command! RuffImports call RuffSortImports()
nnoremap <leader>ri :RuffImports<CR>

" open first URL in Vim popup window
function! OpenPopupURL()
    for id in popup_list()
        let bufnr = winbufnr(id)
        let lines = getbufline(bufnr, 1, '$')
        let text = join(lines, ' ')
        let url = matchstr(text, 'https\?://[^[:space:])>]*')

        if !empty(url)
            call job_start(['xdg-open', url])
            return
        endif
    endfor

    echo 'No URL found in popup'
endfunction

nnoremap <leader>ur :call OpenPopupURL()<CR>

" ---------------
" Web search 
" ---------------
let g:search_engine = "https://www.duckduckgo.com/search?q="

function! OpenURL(url)
  let l:url = a:url
  if has('mac')
    call system('open ' . shellescape(l:url))
  elseif has('unix')
    call system('xdg-open ' . shellescape(l:url) . ' &')
  elseif has('win32') || has('win64')
    call system('start "" ' . shellescape(l:url))
  else
    echo "Unsupported OS"
  endif
endfunction

" https://stackoverflow.com/questions/1533565/how-to-get-visually-selected-text-in-vimscript#6271254
function! s:get_visual_selection()
    let [line_start, column_start] = getpos("'<")[1:2]
    let [line_end, column_end] = getpos("'>")[1:2]
    let lines = getline(line_start, line_end)
    if len(lines) == 0
        return ''
    endif
    let lines[-1] = lines[-1][: column_end - (&selection == 'inclusive' ? 1 : 2)]
    let lines[0] = lines[0][column_start - 1:]
    return join(lines, "\n")
endfunction

function! SearchWeb(from_visual)
  let l:search_term = ''

  if a:from_visual
    let l:search_term = s:get_visual_selection()
  else
    let l:search_term = expand('<cword>')
  endif

  " Strip newline and URL-encode
  let l:search_term = substitute(l:search_term, '\n', ' ', 'g')
  let l:encoded = substitute(l:search_term, ' ', '+', 'g')
  let l:url = 'https://www.duckduckgo.com/search?q=' . l:encoded

  call OpenURL(l:url)
endfunction

command! SearchWeb call SearchWeb()

" Paste current word or selection in x register
nnoremap gs :silent! :call SearchWeb(0)<CR>
vnoremap gs :silent! :<C-U>call SearchWeb(1)<CR>

" ---------------
" ALE
" ---------------
let g:ale_fixers = {
\   '*': ['remove_trailing_lines', 'trim_whitespace'],
\   'javascript': ['eslint'],
\}

" Enable completion where available.
let g:ale_completion_enabled = 1

" check JSX files with stylelint and eslint
augroup FiletypeGroup
    autocmd!
    au BufNewFile,BufRead *.jsx setlocal filetype=javascript.jsx
augroup END
let g:ale_linters = {'jsx': ['stylelint', 'eslint']}
let g:ale_linter_aliases = {'jsx': 'css'}

" ---------------
" Easymotion
" ---------------
if exists("g:EasyMotion_loaded")
  " noremap <leader>s <Plug>(easymotion-S)

  " Set colour for target letter and background.
  " hi link EasyMotionTarget IncSearch
 hi EasyMotionTarget guifg=red
  " hi EasyMotionShade  guifg=#FFFF80

  " nnoremap <Leader> <Plug>(easymotion-prefix)
  let g:EasyMotion_do_mapping = 0 " Disable default mappings
  nmap s <Plug>(easymotion-overwin-f)

  " Ignore case unless uppercase character specified.
  let g:EasyMotion_smartcase = 1

  " select lines usng c<leader><leader>l - c can be replaced by d, v, or y)
  " use p instead of l to act on two random points instead of the whole line.
  " let g:EasyMotion_do_special_mapping = 1
endif

" ---------------
" Send to terminal
" ---------------
" Calls SlimeConfig then makes the setting the same for all buffers and 
" doesn't ask again.
function! CustomSlimeConfig()
  SlimeConfig
  let g:slime_dont_ask_default = 1
  let g:slime_default_config = b:slime_config
  " echo "SlimeConfig executed"
endfunction

nnoremap <F2> :call CustomSlimeConfig()<CR>

" set deafult kitty tab for slime output from env vars; assumes vim launched from 
" that kitty tab so that the env vars are set 
let g:slime_default_config = {'window_id': $KITTY_WINDOW_ID, 'listen_on': $KITTY_LISTEN_ON}
let g:slime_dont_ask_default = 1
" disable default slime mapping
let g:slime_no_mappings = 1
let g:slime_target = "kitty"
let g:slime_bracketed_paste = 1
nmap <silent> <C-ENTER> :SlimeSendCurrentLine<cr>
" send selected text to terminal
xmap <silent> <C-ENTER> <Plug>SlimeRegionSend

" Previously used jupyter-vim; replaced by slime above
" jupyter-vim: Send current line to jupyter console 
" nnoremap <buffer> <silent> <F3> :JupyterSendCode getline('.')<CR>
"
" let g:jupyter_highlight_cells=1
" let g:jupyter_cell_separators=''

" nnoremap <silent> <F2> :JupyterConnect<CR>
" nnoremap <silent> <C-ENTER> :JupyterSendCode getline('.')<CR>
" vmap <silent> <C-ENTER> <plug>JupyterRunVisual
"
" ---------------
" vim-dragvisual
" ---------------
" Block dragging mappings
" runtime dragvisuals.vim
" vmap   <expr> H  DVB_Drag('left')
" vmap   <expr> L  DVB_Drag('right')
" vmap   <expr> J  DVB_Drag('down')
" vmap   <expr> K  DVB_Drag('up')
" vmap   <expr> D  DVB_Duplicate()
"
" ---------------
"  LLMs:
if has('nvim')
    lua require('codex_complete').setup()
else
    let g:copilot_enabled = 1
  " chatgpt.vim plugin and copilot.vim plugin
    imap <silent><script><expr> <C-o> copilot#Accept("\<CR>")
    let g:copilot_no_tab_map = v:true
    imap <C-w> <Plug>(copilot-accept-word)
    let g:copilot_idle_delay=400
endif
"
" codeium
"
" disable tab mapping since coc uses it
" let g:codeium_no_map_tab = v:true
" let g:codeium_server_config = "~/.codeium/config.json"

" use c-o, which we also use in zsh to accept suggestion
" imap <script><silent><nowait><expr> <C-o> codeium#Accept()


" Set URL of Tabby server
" didn't work well; try again when it matures
" let g:tabby_server_url = 'http://127.0.0.1:8080'
" let g:tabby_accept_binding = '<C-O>'
" let g:tabby_dismiss_binding = '<C-]>'

" vim_ai
" https://github.com/madox2/vim-ai?tab=readme-ov-file

" :AIChat works but is very slow. Disable for now.
" let g:vim_ai_chat = {
"
" \  "options": {
" \    "model": "gpt-3.5-turbo",
" \    "endpoint_url": "http://localhost:8080/v1/chat/completions",
" \    "temperature": 1,
" \    "enable_auth": 0,
" \    "max_tokens": 50, 
" \		 "request_timeout": 20,
" \  },
" \  "ui": {
" \    "code_syntax_enabled": 1,
" \    "populate_options": 0,
" \    "open_chat_command": "preset_below",
" \    "scratch_buffer_keep_open": 0,
" \    "paste_mode": 1,
" \  },
" \}
" let g:vim_ai_complete = {
" \  "engine": "complete",
" \  "options": {
" \    "model": "gpt-3.5-turbo-instruct",
" \    "endpoint_url": "http://localhost:8080/v1/completions",
" \    "max_tokens": 50,
" \    "temperature": 0.1,
" \    "request_timeout": 20,
" \    "enable_auth": 0,
" \    "selection_boundary": "#####",
" \  },
" \  "ui": {
" \    "paste_mode": 1,
" \  },
" \}

" let g:vim_ai_edit = {
" \  "engine": "complete",
" \  "options": {
" \    "model": "gpt-3.5-turbo-instruct",
" \    "endpoint_url": "http://localhost:8080/v1/completions",
" \    "max_tokens": 50,
" \    "temperature": 0.1,
" \    "request_timeout": 20,
" \    "enable_auth": 0,
" \    "selection_boundary": "#####",
" \  },
" \  "ui": {
" \    "paste_mode": 1,

" \  },
" \}

" ---------------
" coc
" https://github.com/neoclide/coc.nvim?tab=readme-ov-file
" ---------------

let g:coc_global_extensions = ['coc-html', 'coc-css', 'coc-json', 'coc-webview', 'coc-yank', 'coc-snippets', 'coc-flutter']
" other options:
" let g:coc_global_extensions = ['coc-html', 'coc-pyright', 'coc-css', 'coc-json', 'coc-emmet', 'coc-tsserver',  'coc-flutter', 'coc-solargraph']

" let g:node_client_debug = 1

" Always show the signcolumn, otherwise it would shift the text each time
" diagnostics appear/become resolved.
set signcolumn=yes

" Update time for linting
set updatetime=300

" nmap <F5> :CocCommand markdown-preview-enhanced.openPreview<CR>
nnoremap <F5> :MarkdownPreview<CR>

" mapping to move to next/prev autocompletion option in dropdown
inoremap <silent><expr> <C-j> coc#pum#visible() ? coc#pum#next(1) : "\<C-j>"
inoremap <silent><expr> <C-k> coc#pum#visible() ? coc#pum#prev(1) : "\<C-k>"

" if autocompletion dropdown visible, use <tab> to accept highlighted completion
" otherwise use <tab> as a normal tab.
inoremap <silent><expr> <tab> pumvisible() ? coc#pum#confirm() : "\<C-g>u\<tab>"

" coc-snippets ------------------
" Use <C-l> for trigger snippet expand.
imap <c-0> <Plug>(coc-snippets-expand)

" Use <C-j> for select text for visual placeholder of snippet.
vmap <c-9> <Plug>(coc-snippets-select)

" Use <C-j> for jump to next placeholder, it's default of coc.nvim
let g:coc_snippet_next = '<c-9>'

" Use <C-k> for jump to previous placeholder, it's default of coc.nvim
let g:coc_snippet_prev = '<c-8>'

" Use <C-j> for both expand and jump (make expand higher priority.)
imap <c-9> <Plug>(coc-snippets-expand-jump)

" Use <leader>x for convert visual selected code to snippet
" xmap <leader>x  <Plug>(coc-convert-snippet)
" --------------------------------- 


" use <c-enter> to show completion dropdown
if has('nvim')
  inoremap <silent><expr> <c-s-space> coc#refresh()
else
  inoremap <silent><expr> <c-enter> coc#refresh()
  inoremap <silent><expr> <c-s-space> coc#refresh()
endif

" Use `[g` and `]g` to navigate diagnostics
" Use `:CocDiagnostics` to get all diagnostics of current buffer in location list
nmap <silent> [g <Plug>(coc-diagnostic-prev)
nmap <silent> ]g <Plug>(coc-diagnostic-next)

" GoTo code navigation
nmap <silent> gd <Plug>(coc-definition)
" nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)

" show methods; also ,t and ,T for tags from FZF
nmap <silent> gm :CocList outline methods<cr>
" show symbols in all indexed files
nmap <silent> ga :CocList symbols<cr>

" Use K to show documentation in preview window
nnoremap <silent> go :call ShowDocumentation()<CR>

function! ShowDocumentation()
  if CocAction('hasProvider', 'hover')
    call CocActionAsync('doHover')
  else
    " call feedkeys('gh', 'in')
    call feedkeys('K', 'in')
  endif
endfunction

" Highlight the symbol and its references when holding the cursor
autocmd CursorHold * silent call CocActionAsync('highlight')

" Symbol renaming
nmap <leader>rn <Plug>(coc-rename)
" Use K to show documentation in preview window
"
augroup mygroup
  autocmd!
  " Setup formatexpr specified filetype(s)
  autocmd FileType python,typescript,json setl formatexpr=CocAction('formatSelected')
  " Update signature help on jump placeholder
  autocmd User CocJumpPlaceholder call CocActionAsync('showSignatureHelp')
augroup end
"
" Applying code actions to the selected code block
" Example: `<leader>aap` for current paragraph
xmap <leader>a  <Plug>(coc-codeaction-selected)
nmap <leader>a  <Plug>(coc-codeaction-selected)

" Remap keys for applying code actions at the cursor position
nmap <leader>ac  <Plug>(coc-codeaction-cursor)
" Remap keys for apply code actions affect whole buffer
nmap <leader>as  <Plug>(coc-codeaction-source)
" Apply the most preferred quickfix action to fix diagnostic on the current line
nmap <leader>qf  <Plug>(coc-fix-current)

" Remap keys for applying refactor code actions
nmap <silent> <leader>re <Plug>(coc-codeaction-refactor)
xmap <silent> <leader>rf  <Plug>(coc-codeaction-refactor-selected)
nmap <silent> <leader>rf  <Plug>(coc-codeaction-refactor-selected)
"
" Remap keys for applying code actions at the cursor position
nmap <leader>ac <Plug>(coc-codeaction-cursor)

" Run the Code Lens action on the current line
nmap <leader>cl  <Plug>(coc-codelens-action)

" Map function and class text objects
" NOTE: Requires 'textDocument.documentSymbol' support from the language server
xmap if <Plug>(coc-funcobj-i)
omap if <Plug>(coc-funcobj-i)
xmap af <Plug>(coc-funcobj-a)
omap af <Plug>(coc-funcobj-a)
xmap ic <Plug>(coc-classobj-i)
omap ic <Plug>(coc-classobj-i)
xmap ac <Plug>(coc-classobj-a)
omap ac <Plug>(coc-classobj-a)

" Add (Neo)Vim's native statusline support
" NOTE: Please see `:h coc-status` for integrations with external plugins that
" provide custom statusline: lightline.vim, vim-airline
" set statusline+=%3{codeium#GetStatusString()}
set statusline+=%{coc#status()}%{get(b:,'coc_current_function','')}

" Mappings for CoCList
" Show all diagnostics
nnoremap <silent><nowait> <space>cd  :<C-u>CocList diagnostics<cr>
" Manage extensions
nnoremap <silent><nowait> <space>ce  :<C-u>CocList extensions<cr>
" Show commands
nnoremap <silent><nowait> <space>cc  :<C-u>CocList commands<cr>
" Find symbol of current document
nnoremap <silent><nowait> <space>co  :<C-u>CocList outline<cr>
" Search workspace symbols
nnoremap <silent><nowait> <space>cs  :<C-u>CocList -I symbols<cr>



" Issue of persistent floating windows. Press ESC twice to remove
" https://www.reddit.com/r/vim/comments/jzjbdd/coc_auto_suggestions_are_stuck_on_the_screen/
nnoremap <silent> <ESC><ESC> :nohlsearch \| match none \| 2match none \| call coc#float#close_all()<CR>
"
"-----------------------------------------
"FZF and Coc
"-----------------------------------------
"https://github.com/junegunn/fzf#search-syntax
nnoremap ,p  :call fzf#vim#files(0, {'options':'--query=' . expand('%:e') . '$\ '})<CR>
nnoremap ,f  :Files $DATA/dev/projects<cr>
nnoremap ,F  :Files $DATA/

"Rg2 allows :Rg2 <search> <dir>
" https://github.com/junegunn/fzf.vim/issues/837
command! -bang -nargs=* RgDir
  \ call fzf#vim#grep("rg --column --line-number --no-heading --color=always --smart-case ".<q-args>, 1, {'dir': system('git -C '.expand('%:p:h').' rev-parse --show-toplevel 2> /dev/null')[:-2]}, <bang>0)

"Rg3 allows :Rgf <search> <dir> with preview and allows dir completion using <tab> key
" eg Rg3 bfs $DATA<tab>
command! -bang -nargs=* -complete=file Rg3
  \ call fzf#vim#grep(
  \   'rg --column --line-number --no-heading --color=always --smart-case '.<q-args>, 1,
  \   fzf#vim#with_preview({
  \     'dir': system('git -C '.expand('%:p:h').' rev-parse --show-toplevel 2> /dev/null')[:-2]
  \   }), <bang>0)

nnoremap ,g  :Rg3 

" tags in current buffer
nnoremap ,t  :BTags<CR>
nnoremap gt  :BTags<CR>
" tags for project
nnoremap ,T  :Tags
nnoremap gT  :Tags
nnoremap ,b  :Buffers<CR>
nnoremap ,w  :CocList words<CR>

" command history; similar to :<c-f> but uses FZF
nnoremap ,c :History:<CR> 

" file open history: two ways?
nnoremap ,m  :FZFMru<CR>
" files history from v:oldfiles - above seems to better but haven't 
" thoroughly checked
" nnoremap <leader>m :History<CR>

" history of searches via FZF
nnoremap ,/ :History/<CR>

" ---------------
" YankRing
" ---------------
nnoremap <leader>y  :<C-u>CocList --normal yank<cr>
nnoremap ,y  :<C-u>CocList --normal yank<cr>


" ---------------
" rainbow
" ---------------
" Use brighter colours
let g:rainbow_conf = {
\	'guifgs': ['yellow', 'lightmagenta', 'lightgreen', 'lightyellow'],
\	'ctermfgs': ['yellow', 'lightmagenta', 'lightgreen', 'lightyellow'],
\	}
"
" ---------------
" online thesaurus
" ---------------
"
if exists("g:loaded_thesaurus_query")
  let g:tq_map_keys = 0
  " "silent!" stops the "Press ENTER or type command to continue" prompt. Can also add an extra <CR>
  " nnoremap <unique> <space>K :silent! OnlineThesaurusCurrentWord<CR>
  " nnoremap <leader>K :OnlineThesaurusCurrentWord<CR><CR>
  nnoremap <Leader>K :ThesaurusQueryReplaceCurrentWord<CR>
  let g:tq_use_vim_autocompletefunc=1
endif

" ---------------
" JS, JSX, etc
" ---------------
" do JSX syntax highlighting in .JS and .JSX files.
let g:jsx_ext_required = 0
" Disable bracket highlighting
let g:loaded_matchparen=1
" Standard JS - automatic formatting on save
" autocmd bufwritepost *.js silent !standard --fix %
" set autoread
"

" ---------------
" Misc functions
" ---------------
"
" To run, type:
"   :call TestLanguages
function! TestLanguages()
  :lua print("lua good")
  :python3 print("Python3 good")
  :perl print("Perl good")
  :ruby print("Ruby good")
  " :python print("Python2 good")
endfunction

"-----------------------

" lets you send output of ex commands to new buffer (see http://vim.wikia.com/wiki/Capture_ex_command_output). For example:
"    :BufferMessage set all      "show set variables
"    :BufferMessage let g:       "show global variables
"    :BufferMessage mess         "show messages
"For more env vars, see https://vim.fandom.com/wiki/Displaying_the_current_Vim_environment
"
function! BufferMessage(cmd)
  redir => message
  silent execute a:cmd
  redir END
  enew
  silent put=message
  set nomodified
endfunction
command! -nargs=+ -complete=command BufferMessage call BufferMessage(<q-args>)
command! -nargs=+ -complete=command B call BufferMessage(<q-args>)
"-----------------------
function! ToggleVerbose()
  if !&verbose
    set verbosefile=$PK_VIMFILES/vim.log
    set verbose=15
  else
    set verbose=0
    set verbosefile=
  endif
endfunction
command! -nargs=+ -complete=command ToggleVerbose call ToggleVerbose()
"-----------------------
if !exists('*StripTrailingWhitespace')
    function! StripTrailingWhitespace()
        if !&binary && &filetype != 'diff'
            let b:win_view = winsaveview()
            silent! keepjumps keeppatterns %s/\s\+$//e
            call winrestview(b:win_view)
        endif
    endfunction
endif
command! Cls call StripTrailingWhitespace()
cnoreabbrev cls Cls
cnoreabbrev StripTrailingSpace Cls
" nnoremap <Leader>s :call StripTrailingWhitespace()
"
"
" Search for a string then type :CopyMatches [reg] to copy to clipboard or reg (if 
" specified
" https://vim.fandom.com/wiki/Copy_search_matches
function! CopyMatches(reg)
  let hits = []
  %s//\=len(add(hits, submatch(0))) ? submatch(0) : ''/gne
  let reg = empty(a:reg) ? '+' : a:reg
  execute 'let @'.reg.' = join(hits, "\n") . "\n"'
endfunction
command! -register CopyMatches call CopyMatches(<q-reg>)

" number selected lines 1, 2, ...
command! -range NumberLines <line1>,<line2>s/^/\=printf('%d. ', line('.') - <line1> + 1)

" select text; run this to make into markdown code block
xnoremap <leader>cb :<C-U>call WrapSelectionInCodeBlock()<CR>
command! -range CodeBlock call WrapSelectionInCodeBlock()
function! WrapSelectionInCodeBlock()
    " Get start and end of visual selection
    let l:start = line("'<")
    let l:end = line("'>")
    " Insert closing backticks after the selection
    call append(l:end, '```')
    " Insert opening backticks before the selection
    call append(l:start - 1, '```')
endfunction

" old
" function! RestartGVim()
"
  " " Save all modified buffers
  " wall

  " if !has('gui_running')
    " echo "This function is for GVim only."
    " return
  " endif

  " " Session file in $TMP
  " if has('win32') || has('win64')
    " let tmpdir = $TEMP
  " else
    " let tmpdir = $TMP
  " endif
  " let session_file = tmpdir . '/vim_restart_session.vim'

  " " Save GVim window position and size
  " let win_x = getwinposx()
  " let win_y = getwinposy()
  " let win_lines = &lines
  " let win_columns = &columns

  " " Save session with all tabs, splits, folds, cursor positions, buffers
  " execute 'mksession! ' . fnameescape(session_file)

  " " Launch new GVim asynchronously with a short delay (1 sec) to let old gvim close, which   
  " " avoids swap file being open when new gvim starts.
  " if has('win32') || has('win64')
    " " Windows: delay 1s using timeout, launch asynchronously with start
    " let cmd = 'start "" cmd /c "timeout /t 1 >nul && gvim -geometry '.win_columns.'x'.win_lines.'+'.win_x.'+'.win_y.' -S ' . fnameescape(session_file) . '"'
    " call system(cmd)
  " else
    " " Unix: launch asynchronously
    " let cmd = 'bash -c "sleep 1 && gvim -geometry '.win_columns.'x'.win_lines.'+'.win_x.'+'.win_y.' -S ' . fnameescape(session_file) . ' && sleep 10 && rm -f ' . fnameescape(session_file) . '" &'
    " call system(cmd)
  " endif

  " " Quit current GVim
  " quitall!
" endfunction

function! RestartVim()
    " Save all modified buffers
    " wall
    "
    if has('nvim') && exists(':restart') == 2
      restart
      return
    endif

    " Check for unsaved buffers
    if !empty(filter(getbufinfo({'bufloaded': 1}), 'v:val.changed'))
        echoerr 'Save modified buffers before restarting'
        return
    endif

    " Persistent session file
    let l:session = expand($PK_VIMFILES . '/restart-session.vim')
    let l:x = getwinposx()
    let l:y = getwinposy()
    let l:cols = &columns
    let l:lines = &lines

    if has('win32')
        call SaveGvimGeometry()
    endif

    " don't save key mappings since they're not restored properly (save old setting then restore after)
    let l:save_sessionoptions = &sessionoptions
    set sessionoptions-=options
    execute 'mksession!' fnameescape(l:session)
    let &sessionoptions = l:save_sessionoptions

    if !filereadable(l:session)
        echoerr 'Failed to create session: ' . l:session
        return
    endif

    " Wait for original process to exit, then restart
    let l:pid = getpid()
    let l:geometry = printf('%dx%d+%d+%d', l:cols, l:lines, l:x, l:y)

    let l:pid = getpid()
    if has('win32')
        let l:ps = printf(
            \ 'Wait-Process -Id %d -ErrorAction SilentlyContinue; ' .
            \ 'Start-Process -FilePath "gvim.exe" -ArgumentList @("-S", ''%s'')',
            \ l:pid, substitute(l:session, "'", "''", 'g'))

        let l:job = job_start(
            \ ['powershell.exe', '-NoProfile', '-Command', l:ps],
            \ {'stoponexit': '', 'out_io': 'null', 'err_io': 'null'})

    else
        let l:cmd = 'while kill -0 ' . l:pid . ' 2>/dev/null; do sleep 0.1; done; ' .
            \ 'exec gvim -geometry ' . shellescape(l:geometry) .
            \ ' -S ' . shellescape(l:session)

        call job_start(['setsid', 'sh', '-c', l:cmd], {
            \ 'stoponexit': '',
            \ 'out_io': 'null',
            \ 'err_io': 'null'
            \ })
    endif

    if job_status(l:job) ==# 'fail'
        echoerr 'Failed to start restart helper'
        return
    endif

    qa!
endfunction
nnoremap <silent> <leader>rv :call RestartVim()<CR>


function! SaveGvimGeometry()
    if !has('gui_running')
        return
    endif

    let l:geometry = [
        \ &columns,
        \ &lines,
        \ getwinposx(),
        \ getwinposy()
        \ ]

    call writefile([string(l:geometry)], expand($PK_VIMFILES . '/gvim-geometry'))
endfunction

augroup GvimGeometry
    autocmd!
    autocmd VimLeavePre * call SaveGvimGeometry()
    " autocmd VimEnter * call timer_start(300, {-> RestoreGvimGeometry()})
    autocmd VimEnter * call timer_start(
            \ has('win32') ? 700 : 300,
            \ {-> RestoreGvimGeometry()})
augroup END

function! RestoreGvimGeometry()
    if !has('gui_running') || has('nvim')
        return
    endif

    let l:file = expand($PK_VIMFILES . '/gvim-geometry')

    if !has('gui_running') || !filereadable(l:file)
        return
    endif

    let [l:cols, l:rows, l:x, l:y] = eval(readfile(l:file)[0])

    execute 'set columns=' . l:cols
    execute 'set lines=' . l:rows

    execute 'winpos' l:x l:y
endfunction

augroup GvimGeometry
    " autocmd VimEnter * call RestoreGvimGeometry()
    autocmd SessionLoadPost * call RestoreGvimGeometry()
augroup END

function! ChangeFontSize(delta) abort
    let font = &guifont

    if font =~# ':h\d\+'
        let size = str2nr(matchstr(font, ':h\zs\d\+'))
        let &guifont = substitute(font, ':h\d\+',
                    \ ':h' . max([1, size + a:delta]), '')
    elseif font =~# ' \d\+$'
        let size = str2nr(matchstr(font, '\d\+$'))
        let &guifont = substitute(font, '\d\+$',
                    \ max([1, size + a:delta]), '')
    else
        echom 'Unrecognised guifont: ' . font
    endif
endfunction

" reset to default font
nnoremap <C-0> :let &guifont = g:default_guifont<CR>

nnoremap <C-S-+> :call ChangeFontSize(1)<CR>
nnoremap <C-_> :call ChangeFontSize(-1)<CR>
" End of vimrc =====================================================================
