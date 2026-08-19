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

end
