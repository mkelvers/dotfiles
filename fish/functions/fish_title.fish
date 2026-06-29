function fish_title
    string replace --regex '^'"$HOME" '~' (pwd)
end
