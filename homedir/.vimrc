" Save a buffer that is writable only with elevated privileges.
function! SudoWrite()
    if empty(expand('%'))
        echoerr 'Cannot sudo-write an unnamed buffer'
        return
    endif

    " Authenticate in an interactive shell; :write ! sends the buffer on stdin.
    execute '!sudo -v'
    if v:shell_error != 0
        return
    endif

    " Let Vim serialize the buffer, and quote paths with spaces or shell characters.
    execute 'write !sudo -n tee ' . shellescape(expand('%:p')) . ' > /dev/null'
    if v:shell_error == 0
        setlocal nomodified
    endif
endfunction

command! SudoWrite call SudoWrite()
cnoreabbrev w!! SudoWrite
