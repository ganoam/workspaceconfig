#!/usr/bin/env bash
# sioyek recursive fuzzy file picker, driven by the `new_command`/`execute`
# extension surface (no C++ patch):
#
#   prefs_user.config: new_command _find_files ~/workspaceconfig/config/sioyek/fuzzy_find.sh %{file_path} %{sioyek_path} docs
#                      new_command _find_md    ~/workspaceconfig/config/sioyek/fuzzy_find.sh %{file_path} %{sioyek_path} md
#   keys_user.config:  _find_files ,ff   (pdf+docs)   _find_md ,fo   (markdown)
#
# Mode 1 (outer, invoked by sioyek's `execute`): resolve the picker root as
#   the enclosing git repo of the current document's directory, or the
#   directory itself when not inside a repo; then open `foot` running mode 2.
#   sioyek's QProcess has no tty, so the interactive picker must live inside
#   a real terminal.
# Mode 2 (--pick, inside foot): rg --files emits repo-relative paths (fd
#   substitute, honors .gitignore), fzf filters them (match positions
#   highlighted in the path natively), the pick opens in the running
#   sioyek instance.

set -u

DOC_EXTS_GLOB='*.{pdf,epub,djvu,cbz,cbr,mobi,fb2,xps,chm}'
MD_GLOB='*.md'

if [ "${1:-}" = "--pick" ]; then
    root=$2
    sioyek_bin=${3:-sioyek}
    mode=${4:-docs}
    glob=$DOC_EXTS_GLOB
    [ "$mode" = "md" ] && glob=$MD_GLOB
    cd -- "$root" || exit 1
    pick=$(rg --files --iglob "$glob" | fzf --scheme=path)
    [ -n "$pick" ] && "$sioyek_bin" "$root/$pick"
    exit 0
fi

file_path=${1:-}
sioyek_bin=${2:-sioyek}
mode=${3:-docs}
call_dir=$(dirname -- "$file_path")

root=$(git -C "$call_dir" rev-parse --show-toplevel 2>/dev/null) || root=$call_dir

for tool in rg fzf foot; do
    command -v "$tool" >/dev/null || {
        notify-send -u critical "sioyek find_files: $tool not installed"
        exit 1
    }
done

exec foot -e "$0" --pick "$root" "$sioyek_bin" "$mode"
