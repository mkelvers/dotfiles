function proj --description 'Fuzzy-select a project and open Neovim'
    set -l projects
    for entry in (fd --hidden --type d --max-depth 1 \
        --exclude .git --exclude node_modules --exclude .turbo \
        . "$HOME/repos" 2>/dev/null)
        if test -f "$entry/package.json" \
            -o -f "$entry/Cargo.toml" \
            -o -f "$entry/go.mod" \
            -o -f "$entry/pyproject.toml" \
            -o -f "$entry/mix.exs" \
            -o -f "$entry/Gemfile" \
            -o -f "$entry/Makefile" \
            -o -d "$entry/.git"
            set -a projects "$entry"
        else
            for child in (fd --hidden --type d --max-depth 1 \
                --exclude .git --exclude node_modules --exclude .turbo \
                . "$entry" 2>/dev/null)
                set -a projects "$child"
            end
        end
    end
    set -l names
    for project in $projects
        set -a names (string replace "$HOME/repos/" "" "$project")
    end

    set -l name (printf '%s\n' $names | sort -u | fzf --prompt='project > ' --height=40% --layout=reverse --border=rounded)

    if test -n "$name"
        set -l project "$HOME/repos/$name"
        set -l root (git -C "$project" rev-parse --show-toplevel 2>/dev/null)
        set -l target "$project"
        if test -n "$root"
            set target (string trim "$root")
        end
        cd "$target"
        nvim
    end
end
