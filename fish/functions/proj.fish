function proj --description 'Fuzzy-select a project and open Neovim'
    set -l git_dirs (fd --hidden --follow --type d \
        --exclude node_modules --exclude .turbo \
        '^\.git$' "$HOME/repos" 2>/dev/null)
    set -l projects
    for git_dir in $git_dirs
        set -a projects (string replace --regex '/\.git$' "" "$git_dir")
    end
    for project in (fd --hidden --type d --max-depth 1 \
        --exclude .git --exclude node_modules . "$HOME/repos" 2>/dev/null)
        if test -f "$project/package.json" \
            -o -f "$project/Cargo.toml" \
            -o -f "$project/go.mod" \
            -o -f "$project/pyproject.toml" \
            -o -f "$project/mix.exs" \
            -o -f "$project/Gemfile" \
            -o -f "$project/Makefile"
            set -a projects "$project"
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
