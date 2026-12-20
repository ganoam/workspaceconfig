#!/usr/bin/env bash
# Agent-generated; human reviewed.
# checkhealth.sh [-f|--full]: verify the workspace config is correctly set up.
# Sources sourceme.sh, then checks env vars, binaries, and versions.
# -f expects a full desktop install: missing wayland tools fail instead of warn.
# Exit code: number of failed checks (0 = healthy).

cd -- "$(dirname -- "${BASH_SOURCE[0]}")" || exit 1
source sourceme/sourceme.sh

# -f/--full: check a full desktop install; wayland tools count as failures.
FULL=0
for arg in "$@"; do case "$arg" in -f|--full) FULL=1 ;; esac; done

PASS=0; FAIL=0; WARN=0
ok()   { echo "  ok    $1"; ((++PASS)); }
fail() { echo "  FAIL  $1"; ((++FAIL)); }
warn() { echo "  warn  $1"; ((++WARN)); }

echo "== environment =="
for var in CONFIGROOT XDG_CONFIG_HOME XDG_DATA_HOME EDITOR; do
    [ -n "${!var:-}" ] && ok "$var=${!var}" || fail "$var not set"
done

echo "== git submodules =="
while read -r status path _; do
    [ -z "$status" ] && continue
    case "$status" in
        -*) fail "submodule not initialized: $path" ;;
        +*) warn "submodule on different commit: $path" ;;
        *)  ok "submodule $path" ;;
    esac
done < <(git submodule status 2>/dev/null)

echo "== binaries on PATH =="
for b in nvim rg tmux nvr fusesoc verilator_bin gtkwave inkscape qutebrowser sioyek bear; do
    command -v "$b" >/dev/null && ok "$b -> $(command -v $b)" || fail "$b not on PATH"
done

if [ "$FULL" -eq 1 ]; then echo "== wayland tools =="; else echo "== wayland tools (full install only) =="; fi
for b in dwl waybar mako swaybg wmenu foot wlock; do
    if command -v "$b" >/dev/null; then
        ok "$b -> $(command -v $b)"
    elif [ "$FULL" -eq 1 ]; then
        fail "$b not on PATH"
    else
        warn "$b not on PATH"
    fi
done

echo "== versions (runtime check) =="
check_version() { # name, command
    local out rc; out=$("$@" 2>&1); rc=$?
    out=$(head -1 <<<"$out")
    [ $rc -eq 0 ] && [ -n "$out" ] && ok "$out" || fail "$1 failed: $out"
}
check_version nvim --version
check_version rg --version
check_version tmux -V
check_version verilator_bin --version
check_version fusesoc --version
check_version gtkwave --version
check_version qutebrowser --version
# inkscape AppImage needs FUSE to run — presence on PATH above is the check

echo "== nvim config =="
if nvim --headless "+qa!" >/dev/null 2>&1; then
    ok "nvim starts without errors"
else
    warn "nvim startup reported errors (check :checkhealth)"
fi

echo ""
echo "== summary: $PASS ok, $WARN warnings, $FAIL failed =="
exit "$FAIL"
