set -g fish_greeting


fish_add_path $HOME/.cargo/bin
mise activate fish | source

if status is-interactive
    bind \ck clear-screen
    zoxide init fish | source

    if command -q starship
        starship init fish | source
    end

end

fish_add_path $HOME/.local/bin

# opencode
fish_add_path /Users/mkelvers/.opencode/bin
