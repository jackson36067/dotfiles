if status is-interactive
    # Commands to run in interactive sessions can go here
end
if status is-interactive
    # 1. 别名设置 (Alias)
    alias ls='lsd'
    alias l='ls -l'
    alias la='ls -a'
    alias lla='ls -la'
    alias lt='ls --tree'

    pokemon-colorscripts --no-title -s -r | fastfetch -c $HOME/.config/fastfetch/config-pokemon.jsonc --logo-type file-raw --logo-height 8 --logo-width 5 --logo -

    # 3. 初始化 FZF (如果安装了的话)
    if test -f ~/.fzf.fish
        source ~/.fzf.fish
    end
end
# Homebrew Path
eval (/home/linuxbrew/.linuxbrew/bin/brew shellenv)

set -x http_proxy http://127.0.0.1:7897
set -x https_proxy http://127.0.0.1:7897
alias vim nvim
# 设置 Fcitx5 输入法环境变量
export IM_MODULE=fcitx
export GTK_IM_MODULE=fcitx
export QT_IM_MODULE=fcitx
export XMODIFIERS=@im=fcitx
# bun
set -gx PATH $GOROOT/bin $GOPATH/bin $PATH
set -Ux BUN_INSTALL_PROXY http://127.0..1:7897
# go
# 将 Go 的二进制目录加入 PATH
set -Ua fish_user_paths /usr/local/go/bin
# 设置 Go 的工作目录（GOPATH，通常放你的代码和下载的第三方包）
set -gx GOPATH $HOME/go
set -Ua fish_user_paths $GOPATH/bin
# starship
starship init fish | source
#fzf
set -gx PATH $HOME/.fzf/bin $PATH
set -U fish_user_paths $HOME/.cargo/bin $fish_user_paths
#java
set -gx JAVA_HOME /usr/lib/jvm/java-17-openjdk-amd64
#mvn
set -gx M2_HOME /opt/maven
set -gx PATH $M2_HOME/bin $PATH
alias mc='mvn clean compile'
alias mi='mvn clean install'
alias mp='mvn clean package'
alias mt='mvn test'
export GTK_THEME=Nordic
#deepseek api key
set -Ux DEEPSEEK_API_KEY sk-0e194847676e46c084ad00019d0e2145
set -Ux GEMINI_API_KEY AIzaSyBdgWTyaBGU3cvWYzdAQRifze67oWsmuEw
set -Ux VIVIAI_API_KEY sk-7Ca74SCPly0ri9OsnpvD83F80SSrUB0cpPefEIArYmsbJklC
# tmux
alias tm='tmux ls > /dev/null 2>&1 && tmux attach -t $(tmux ls | fzf | cut -d: -f1) || tmux'

# opencode
fish_add_path /home/jackson/.opencode/bin

alias oo='cd ~/Code'
