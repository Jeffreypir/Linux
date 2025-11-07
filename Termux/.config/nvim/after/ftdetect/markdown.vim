"Load template in *tex
au BufNewFile,BufRead *md :set filetype=markdown
au BufNewFile,BufRead *.md normal gg=G 
au BufNewFile *.md :r $HOME/.config/nvim/after/template/template.Rmd
au BufNewFile *.md normal ggdd


