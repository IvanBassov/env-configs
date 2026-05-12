" Disable the Red Hat auto 'return to last cursor' feature
" (Oracle Linux, RHEL, CentOS).
" Clear the redhat BufReadPost autocmd group if it exists.
if exists('#redhat#BufReadPost')
  :au! redhat BufReadPost
endif

" Prevent the screen from clearing after exiting Vim.
set t_ti= t_te=

" Disable search highlighting; comment this line to re-enable it.
"set nohlsearch

" Keep paste mode on so pasted blocks keep their formatting.
" This prevents Vim from adding comment leaders line by line.
set paste
