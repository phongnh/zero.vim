if has('nvim') || exists('g:loaded_zero_vim')
    finish
endif

let g:loaded_zero_vim = 1

" Save cpoptions
let s:save_cpo = &cpoptions
set cpoptions&vim

if get(g:, 'zero_path_user_commands', 0)
    command! -bang CopyPath            call zero#path#CopyPath(<bang>0)
    command! -bang CopyFullPath        call zero#path#CopyFullPath(<bang>0)
    command! -bang CopyAbsolutePath    call zero#path#CopyAbsolutePath(<bang>0)
    command!       CopyDirPath         call zero#path#CopyDirPath()
    command!       CopyFullDirPath     call zero#path#CopyFullDirPath()
    command!       CopyAbsoluteDirPath call zero#path#CopyAbsoluteDirPath()
endif

if get(g:, 'zero_path_mappings', 1)
    nnoremap <silent> yc :<C-U>call zero#path#CopyPath(0)<CR>
    nnoremap <silent> yC :<C-U>call zero#path#CopyPath(1)<CR>
    nnoremap <silent> yp :<C-U>call zero#path#CopyFullPath(0)<CR>
    nnoremap <silent> yP :<C-U>call zero#path#CopyFullPath(1)<CR>
    nnoremap <silent> yu :<C-U>call zero#path#CopyAbsolutePath(0)<CR>
    nnoremap <silent> yU :<C-U>call zero#path#CopyAbsolutePath(1)<CR>
    nnoremap <silent> y. :<C-U>call zero#path#CopyDirPath()<CR>
    nnoremap <silent> yd :<C-U>call zero#path#CopyFullDirPath()<CR>
    nnoremap <silent> yD :<C-U>call zero#path#CopyAbsoluteDirPath()<CR>
endif

augroup ZeroVimToggleSetup
    autocmd!
    if get(v:, 'vim_did_init', 0) || !has('vim_starting')
        call zero#toggle#Setup()
    else
        autocmd VimEnter * call zero#toggle#Setup()
    endif
augroup END

if get(g:, 'zero_grep_auto_open_quickfix', 0)
    augroup ZeroVimGrepAutoOpenQuickfix
        autocmd!
        autocmd QuickFixCmdPost grep,grepadd call zero#grep#OpenQuickfix()
        autocmd QuickFixCmdPost lgrep,lgrepadd call zero#grep#OpenLocationList()
    augroup END
endif

if get(g:, 'zero_grep_user_commands', 1)
    command! -nargs=* -complete=file_in_path Grep           call zero#grep#Grep(<q-args>)
    command! -nargs=* -complete=file_in_path LGrep          call zero#grep#LGrep(<q-args>)
    command! -nargs=*                        BGrep          call zero#grep#BGrep(<q-args>)
    command! -nargs=*                        GrepProject    call zero#grep#GrepProject(<q-args>)
    command! -nargs=*                        LGrepProject   call zero#grep#LGrepProject(<q-args>)
    command! -nargs=*                        GrepBufferDir  call zero#grep#GrepBufferDir(<q-args>)
    command! -nargs=*                        LGrepBufferDir call zero#grep#LGrepBufferDir(<q-args>)
endif

" Restore cpoptions
let &cpoptions = s:save_cpo
unlet s:save_cpo
