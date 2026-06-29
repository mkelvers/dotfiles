# reload fish configuration in the current shell.

for file in $__fish_config_dir/conf.d/*.fish
    source $file
end

source $__fish_config_dir/config.fish
