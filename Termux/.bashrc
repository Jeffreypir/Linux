# Prompt bonito e funcional (com data, hora, usuário, host e diretório)
PS1='\[\e[1m\]┌─ \[\e[36m\](\d \t) \[\e[34m\][\[\e[31m\]\u@\h \w\[\e[34m\]]\n\[\e[0m\]└──> \$ \[\e[0m\]'

# Editor padrão
export EDITOR=nvim

# Inicialização do Starship prompt (caso esteja instalado)
command -v starship >/dev/null && eval "$(starship init bash)"

# Aliases de atualização
alias updateall="pkg update && pkg upgrade -y "
alias updateallpy="pip-review --auto --user"

# Aliases de execução e mídia
alias mg="mega-cmd"
alias mpv-droid='./mpv-droid.sh'
alias mpv='mpv '

# Aliases de listagem com cor
alias ls='ls --color=auto'
alias dir='dir --color=auto'
alias vdir='vdir --color=auto'
alias ll='ls -l'
alias la='ls -A'
alias lc='ls -1'

# Aliases de busca com cor
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

# Wi-Fi (requer permissão do Termux)
alias wifion='termux-wifi-enable true'
alias wifioff='termux-wifi-enable false'

# Cartao de Memoria
SDCARD='/storage/0123-4567'

# Atalhos de diretórios
alias cartao="cd $SDCARD"

# Adiciona ~/.local/bin ao PATH
export PATH="$HOME/.local/bin:$PATH"

alias musica="mpd && ncmpcpp"
alias erefem="cd /storage/2E49-AEAB/Documents/EREFEMMONSENHOR/ && mega-get /2025/"
alias doutorado="cd /storage/2E49-AEAB/Documents/DoutoradoEstatística/ && mega-get /MeuProjetoDoutorado/"


alias mpvlist='mpv --playlist=lista.txt'
alias criarListaMp3='ls *mp3 > lista.txt'


