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

# Start pi in a persistent tmux session
alias pit='tmux new-session -A -s pi pi'

fish_add_path /Users/mkelvers/.spicetify
# >>> rexa-db terminal command >>>
fish_add_path $HOME/.local/bin
# <<< rexa-db terminal command <<<

# pnpm
set -gx PNPM_HOME '/Users/mkelvers/Library/pnpm'
if test "$PATH[1]" != "$PNPM_HOME/bin"
  set -gx PATH "$PNPM_HOME/bin" $PATH
end
# pnpm end
