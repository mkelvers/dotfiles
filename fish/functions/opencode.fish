function opencode --description 'run opencode with built-in provider auth plugins enabled'
    # Keep built-in provider authentication available even in shells that
    # inherited the old disable flag before this guard was installed.
    set -lx OPENCODE_DISABLE_DEFAULT_PLUGINS 0

    command opencode $argv
end
