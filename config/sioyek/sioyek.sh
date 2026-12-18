#!/usr/bin/env bash
# Agent-generated.
# WORKAROUND: sioyek-xcb-shim, see WORKAROUNDS.md.
# Target of the generated envs/bin/sioyek shim; not on PATH itself.
# -platform xcb routes Qt through dwl's lazy XWayland (socket appears at
# session start, server spawns on first client connect). DISPLAY defaults
# to :0 because shells spawned outside dwl's post-setenv env (tmux servers,
# older terminals) don't inherit it.
export DISPLAY="${DISPLAY:-:0}"
exec "$CONFIGROOT/../deps/sioyek/build/sioyek" -platform xcb "$@"
