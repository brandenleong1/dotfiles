# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Source the snippets listed in ~/.bashrc.d/enabled, in order
# One file name per line; '#' starts a comment, so '# foo.bash' turns foo off

_bashrc_d="$HOME/.bashrc.d"
if [ -r "$_bashrc_d/enabled" ]; then
    # Read the whole list first, so sourced snippets don't inherit it as stdin

    _bashrc_d_files=()

    while IFS= read -r _line || [ -n "$_line" ]; do
        _line="${_line%$'\r'}"
        _line="${_line%%#*}"
        _line="${_line#"${_line%%[![:space:]]*}"}"
        _line="${_line%"${_line##*[![:space:]]}"}"
        [ -n "$_line" ] && _bashrc_d_files+=("$_line")
    done <"$_bashrc_d/enabled"

    for _f in "${_bashrc_d_files[@]}"; do
        if [ -r "$_bashrc_d/$_f" ]; then
            source "$_bashrc_d/$_f"
        else
            echo "bashrc.d: '$_f' is enabled but missing" >&2
        fi
    done
    unset _line _f _bashrc_d_files
fi
unset _bashrc_d
