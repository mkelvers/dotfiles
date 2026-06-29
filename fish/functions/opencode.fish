function opencode --description 'run opencode without automatic config dependency installs'
    set -l config_dir "$HOME/.config/opencode"

    if not test -d "$config_dir"
        mkdir -p "$config_dir"; or return 1
    end

    set -l config_mode (stat -f '%Lp' "$config_dir"); or return 1
    chmod a-w "$config_dir"; or return 1

    # Keep built-in provider authentication available even in shells that
    # inherited the old disable flag before this guard was installed.
    set -lx OPENCODE_DISABLE_DEFAULT_PLUGINS 0

    command opencode $argv
    set -l opencode_status $status

    chmod "$config_mode" "$config_dir"
    or begin
        printf 'warning: could not restore permissions on %s\n' "$config_dir" >&2
        return 1
    end

    return $opencode_status
end
