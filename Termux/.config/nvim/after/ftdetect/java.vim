"Load template in *c
au BufNewFile,BufRead *.java :set filetype=java
"au BufNewFile *.java :r $HOME/.config/nvim/after/template/template.c
au BufNewFile *.java :normal ggdd


