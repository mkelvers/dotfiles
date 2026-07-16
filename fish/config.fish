set -g fish_greeting

fish_add_path $HOME/.cargo/bin
mise activate fish | source

if status is-interactive
    if command -q eza
        alias ls 'eza --icons=always --group-directories-first --long --almost-all'
    end

    bind \ck clear-screen
    zoxide init fish | source

    if command -q starship
        starship init fish | source
    end

    if not set -q TMUX; and test "$TERM" != dumb; and command -q tmux
        set -l tmux_config "$HOME/.config/tmux.conf"
        tmux -f $tmux_config has-session 2>/dev/null; and exec tmux -f $tmux_config attach-session; or exec tmux -f $tmux_config new-session -s main
    end
end
