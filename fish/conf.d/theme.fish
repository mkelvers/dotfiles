# Inherit the ANSI palette from Ghostty (VGA colors).
if status is-interactive
    set -g fish_color_normal normal
    set -g fish_color_command brgreen
    set -g fish_color_param normal
    set -g fish_color_quote green
    set -g fish_color_redirection cyan
    set -g fish_color_end magenta
    set -g fish_color_error red
    set -g fish_color_comment brblack
    set -g fish_color_autosuggestion brblack
    set -g fish_color_operator yellow
    set -g fish_color_escape yellow
    set -g fish_color_search_match --background=brblack
    set -g fish_color_selection --background=brblack
    set -g fish_pager_color_prefix blue
    set -g fish_pager_color_completion normal
    set -g fish_pager_color_description brblack
    set -g fish_pager_color_progress cyan
end
