# DEVLOG

Agent-maintained; human reviewed.
Entries before 2026-11-18 were seeded retrospectively from `git log` (era-level summaries, not per-commit); entries from that date on are recorded as they happen.

## 2023-01 - 2023-12: inception, dotfiles era

- Repo starts as a dbt "Module" system plus initial dotfiles.
- nvim plugin set built up: gitgutter, floaterm, mundo/undotree, telescope, surround, ALE.
- tmux replaces GNU screen; tmux-powerline made portable; tpm becomes a dependency.
- Bash config moves from `.bashrc` into `sourceme.sh`, callable from anywhere.
- `.config/` renamed to `config/`, foreshadowing the XDG-layout repo.

## 2024: maintenance era

- Periodic installs and plugin upkeep: pylint via ALE, treesitter-textobjects in (gutentags out), svlangserver removed as too noisy, lualine status bar.
- treesitter SV highlighting attempted and abandoned (still broken).

## 2025-11 - 2025-12: Wayland pivot + lazy.nvim migration

- Window manager direction changes: dwm dependency added then pointed at personal fork; st terminal for tmux; qutebrowser config and keybindings added.
- Plugin manager migrated packer -> lazy.nvim; plugins get per-file specs.
- verilator added to deps; filetype.nvim dropped (merged into core).

## 2026-05 - 2026-09: Wayland desktop assembles

- dwl + dwl-patches added; dwl points at personal fork, wlroots moved to system packages.
- `XDG_CONFIG_HOME` made explicit so `config/` becomes the live config dir.
- Waybar configs, dmenu -> wmenu switch, wlock.
- nvim: telescope replaced by snacks, vim-mundo back, nvim-treesitter plugin spec, mason + nvim-lint (fusesoc_verilator sarif -> quickfix).

## 2026-10-20 - 2026-10-22: nvim polish sprint

- Per-filetype colorschemes via window highlight namespaces, plus muted unfocused variant, background dimming, zen-mode, snacks pickers.
- render-markdown configured to non-default values only; blink.cmp autocomplete; lazyverilog LSP (non-mason); quickfix vs loclist toggles; core keymaps consolidated into `keymaps.lua`.

## 2026-10-23 - 2026-11-09: bootstrap architecture

- `bootstrap.sh` created and iterated hard: fetch delegated to `deps/scripts`, `-t` standalone / `-f` full desktop modes, made self-sufficient.
- Repo restructured: `DEPS/` -> `deps/`, dbt MODULE removed, apt deps move to `*-deps.yml` manifests, tarballs to `tarballs.yaml`.
- Wayland desktop completed: mako, swaybg, wmenu, foot, waybar, wlock, dwl.desktop into wayland-sessions.
  Tools: verilator, fusesoc, edalize, gtkwave, inkscape, qutebrowser-as-terminal-tool.
- `checkhealth.sh` added.
- Committed `bin/*.sh` wrappers replaced by generated shims in `envs/bin` so repo commands never shadow system commands before install.
- Fresh-install hardening: curl failures caught early, stale meson builddirs removed, tmux `st-256color` -> `tmux-256color` (present in ncurses-base), `koalemo` -> `ganoam` renames, `branch = dev` submodule fix, dwl.desktop path templating for arbitrary clone locations.

## 2026-11-17 - 2026-11-18: docs, README overhaul, agent conventions

- README restructured for public consumption: tagline, target audience, roadmap factored out, standalone-vs-full install framing, DWL survival notes, distro note (Ubuntu 26.04 target).
- `tricks/` committed as the home for lightweight how-tos (moved to `deps/workflows` a day later); em-dashes removed repo-wide.
- `desc` strings added across keymap configs so binds document themselves (which-key popups, generated README tables); nerdy.nvim bind fixed; fugitive/vinegar buffer-local maps redeclared with descs.
- Universal treesitter highlighting via `pcall(vim.treesitter.start)`; embedded-language tint via `paint_injections()` `line_hl` extmarks over injected regions (heredocs, fences).
- `update-docs.sh` added: regenerates fenced `keymaps:NAME` README tables from an `nvim --clean` baseline diff plus tmux parsing.
- `AGENTS.md` and this file established.

## 2026-11-19: agent workflow + git privacy setup

- Adopted the shared agent workflow (`deps/workflows` submodule): agent rules, recipes, and tricks get one pinned source shared across repos; the Devin plugin symlinks this checkout, so injected skills and pinned docs can't drift.
- Moved repo tricks into `deps/workflows/tricks/` (single shared home).
- Set up public/private publishing so private files never reach the public remote: `private` superset branch + private mirror, `.gitprivate` declares private paths, pre-commit/pre-push guards live in `deps/scripts/git-hooks` activated via `core.hooksPath`.
- Restructured `AGENTS.md` onto the shared template (pointer preamble, repo-specific deltas only).
- `recipes/devlog.md` added to the workflows repo: this file's entry format became the shared house format; the log reworked onto it.
- New shared style rule adopted via `deps/workflows`: one sentence per line in prose docs, no fixed-column rewrapping.
  Sweeps of this repo's and the workflows repo's docs queued in both roadmaps, timing is the owner's call.
- snippet: `README.md` gained a planned-tools section.

## 2026-11-20: fresh-install test rerun + first local recipe

- Re-ran the bwrap fresh-install test on `ubuntu-base-26.04.1` (was 24.04): 36 ok / 7 warn (wayland tools, expected in `-t`) / 1 fail; second bootstrap run fully idempotent.
- New sandbox findings vs the notes doc: `apparmor_restrict_unprivileged_userns` strips `CAP_DAC_OVERRIDE`, so real `sudo` can't unpack (mode-000 `.dpkg-new` reopen fails EACCES) and is dropped from the container apt list in favor of the shim; `chown` to unmapped uids EINVALs, so the `dbus` postinst cascade into "N not fully installed" is noise, not signal.
- Real repo gap surfaced: `qutebrowser-deps.yml` carries build deps only; QtWebEngine needs `libnspr4 libnss3 libasound2t64 libxkbfile1 libxcb-cursor0 libxkbcommon-x11-0` at runtime (queued in `BACKLOG.md`).
- `recipes/fresh-install-testing.md` added: first project-local recipe, distilled from `~/code/notes/fresh-install-testing.md` plus this run's findings; `AGENTS.md` recipe list updated.
- `deps/workflows`: `MdStyle.md` added as a third binding doc in the AGENTS preamble and given a path in `rules.md` after a prose style miss; DEVLOG prompting rule changed to direct edit prompts in `rules.md` + `workflow.md`.
  Owner commits + pin bump pending.
- `BACKLOG.md` added for noticed-not-fixed items.

## 2026-11-22: doc upkeep + update-docs.sh attribution

- `AGENTS.md` preamble re-synced verbatim to `deps/workflows/agents/template.md` (the three-doc pointer including `MdStyle.md`); the copy had drifted to the older two-doc wording.
- `BACKLOG.md` maintenance: canonical header adopted; the workflows gitlink bump moved to `## In flight` (checkout at `b971a90`, parent commit pending); decided items recorded: an `update-docs.sh` CI gate (Actions job: regen + `git diff --exit-code` on push) and a bootstrap fresh-install CI job porting `recipes/fresh-install-testing.md` (bwrap) onto the runner.
- `update-docs.sh` restyled to the `deps/workflows/hooks` comment convention (`== Intent/Method/Caveats/Usage ==` header, `# ---` separators); comments only, still a shell script; verified idempotent against the checked-out README.
- `update-docs.sh` is agent-authored (Devin session, 2026-11): output verified, deliberately not line-reviewed by the owner.
  Authorship recorded here and in the script header since this repo is portfolio material.
- snippet: `README.md` gained the generated keymap tables (first committed `update-docs.sh` run), a known-issues section, and a refreshed contents listing.
- snippet: `sourceme/sourceme.sh` adds `deps/scripts/git-util` to PATH.
- snippet: private branch gained its `.gitprivate` declaration and first private-only docs.

## 2026-11-22: bump scripts 498f6288...5648d6ae (9 commits)
## 2026-11-22: bump scripts 5d1c2933...4d663e70 (1 commit)
## 2026-11-22: bump workflows 2c5127e7...9a5a2460 (30 commits)
## 2026-11-23: bump scripts 4d663e70...e9d58ae3 (4 commits)

## 2026-11-22: readme-docs gate (--check, hook dispatch, CI)

- `update-docs.sh --check`: regenerates into a temp copy and diffs against README.md instead of writing in place; nonzero exit plus the drift diff on stale tables, missing nvim is a hard error (otherwise the gate passes on unverified tables).
- `deps/scripts/git-hooks` split into run-parts multiplexers: `pre-commit`/`pre-push` now run every executable in `<hook>.d/` (shared) then `<repo>/git-hooks/<hook>.d/` (consumer-local); the privacy guards moved to `10-git-private` files unchanged.
  `tests/test-git-privacy.sh` gained dispatch cases; 20/20 pass.
- `git-hooks/pre-push.d/readme-docs`: repo-local gate running the same `--check`; verified live (an origin push was blocked by the privacy guard, a mirror push ran the docs check).
- `.github/workflows/fresh-install.yml`: the bwrap fresh-install flow from `recipes/fresh-install-testing.md` ported to Actions (ubuntu-base 26.04 rootfs, userns sysctl, git@->https rewrite); `update-docs.sh --check` is its last step, running on the nvim the bootstrap just installed, so the docs gate uses the bootstrap result as a true precondition.
  Path-gated on bootstrap+doc inputs plus a nightly cron.
- `bootstrap.sh` runs `git-util/setup-git-hooks.sh` after fetch-repos (needs the dep checkout present; the remote-fetch fallback can't resolve `../git-hooks`).

## 2026-11-23: bump dwl (1 commit)

## 2026-11-23: bump scripts e9d58ae3...2894d87d (2 commits)
## 2026-11-23: bump workflows 9a5a2460...414afbd1 (3 commits)

## 2026-11-23: MdStyle sweep

- One-sentence-per-line and no-em-dash rules applied across the repo's own docs (`AGENTS.md`, `DEVLOG.md`, `README.md`, `ROADMAP.md`, `notes/debug-suspend-hanging.md`): wrapped sentences joined, second sentences moved onto lines indented under their item, em/en-dashes replaced.
- `questions.md`, `notes/todo.md`, `recipes/fresh-install-testing.md` already compliant; tables and `keymaps:` generated fences exempt, untouched.
- Dep checkouts (`deps/workflows`, `deps/scripts`) deliberately out of scope; their docs still carry wrap violations for a later sweep there.
## 2026-11-23: bump workflows 414afbd1...62669ea2 (1 commit)

## 2026-11-23: provenance-mark sweep

- `Agent-maintained` head marks on `README.md`, `DEVLOG.md`, `BACKLOG.md`, `ROADMAP.md` (living docs the agent keeps updated; same convention as the dep-repo sweeps); `Agent-generated` on `recipes/fresh-install-testing.md`, `checkhealth.sh` (owner-confirmed agent-authored), `bootstrap.sh` (mixed authorship; mark records agent involvement in provenance).
- `update-docs.sh`, `git-hooks/pre-push.d/readme-docs`, `.github/workflows/fresh-install.yml` already carried marks; dep checkouts were swept separately.
- Marks are bare: review suffixes (`; human reviewed`, `; output verified`) are owner-stated, not self-applied.

## 2026-11-23: bump workflows 62669ea2...f95b9003 (1 commit)
## 2026-11-23: bump scripts 87ea8bd2...4ffc5754 (1 commit)

## 2026-11-23: tricks entries land + pts bind dropped

- `deps/workflows/tricks/linux-tricks.md` (general `/dev/pts` + `/dev/shm`) and `bwrap-tricks.md` sections written in the dep checkout; dep commit and pin bump pending.
- Verified on bwrap 0.11.1: `--dev` mounts a private devpts, so `--dev-bind-try /dev/pts /dev/pts` under `--unshare-user` shadows it with the host instance and breaks `/dev/ptmx` (`EACCES`, `out of pty devices`).
- Flag removed from `recipes/fresh-install-testing.md` and `.github/workflows/fresh-install.yml`; `--tmpfs /dev/shm` stays.
- BACKLOG `## Tricks entry` items moved to `## In flight` (uncommitted); answers the `/dev/pts` question in `questions.md`.
## 2026-11-23: bump scripts 4ffc5754...f4c1869c (1 commit)

## 2026-11-23: scripts restructure consumer updates

- snippet: `sourceme` PATH and README updated for the `deps/scripts` rename (`shortcut-menus` -> `menus`); the `shell/` -> `desktop/` references live in the bumped `deps/dwl` pin.
## 2026-11-24: bump workflows 720c0a39...cc8c0c06 (2 commits)

## 2026-11-24: agent-setup upkeep

- README gained the canonical agent-workflow onboarding entry (checkout chain + `--local` plugin install); rest of the `agent-setup.md` checklist verified current: AGENTS.md preamble identical to `agents/template.md`, hooks and privacy split active, plugin already `--local`.
- `.devin/skills/fresh-install-testing/SKILL.md` generated for the repo-local recipe (agent-setup step 5); `.devin/`: local agent workflow data -> private mirror.

## 2026-11-24: bump workflows cc8c0c06...2a941679 (8 commits)
## 2026-11-24: bump workflows 2a941679...5de22a4b (4 commits)
## 2026-11-24: bump scripts f4c1869c...5407dd69 (2 commits)

## 2026-11-24: gitsigns for visual-selection staging

- `plugins.lua`: `lewis6991/gitsigns.nvim` added alongside vim-gitgutter as the hunk-staging engine (its `signcolumn` off, symbols stay gitgutter's); `<leader>ghs` in visual mode stages the selected line range (`stage_hunk` on the `line('.')`/`line('v')` span).
  Loads on `BufReadPre` so gitsigns' own attach autocmd is in place before the buffer's read finishes (first attempt on `BufReadPost` raced the attach and staged nothing).
  Verified in a scratch repo: one selected line of a two-line hunk staged, the rest stayed unstaged.
- `update-docs.sh`: keyspec classification now tries the sibling visual modes ('v'/'x'/'s') before the `keymaps` fallback; nvim reports one map under several visual-mode enumerations, and a spec-mode-'x' bind otherwise split its rows across groups (first live hit: `<leader>hl` landed in `keymaps` AND the unfenced `gitsigns.nvim` group).
- `README.md`: `gitsigns.nvim` section + fence added next to vim-gitgutter's; generated rows land there (`v` and `x` enumerations), `--check` green.

## 2026-11-24: update-docs mode-merge: one row per declared bind

- `update-docs.sh`: nvim lists one map under every enumeration it is effective in (an `x`-map also shows in `v`), so single-mode visual specs rendered duplicated `v`/`x` rows. Rows now resolve the map's real mode via `maparg()` and merge entries sharing group+lhs+action into one line with mode letters joined (`nv`, `nt`): the `<leader>hl` bind renders a single `x` row, `{'n','v'}` specs a single `nv` row, and the longstanding v/x duplicates across `keymaps`/`snacks`/`nvim-surround` collapse.
- `README.md`: all keymap tables regenerated; `--check` green.

## 2026-11-24: bump workflows 5de22a4b...3d9cef00 (1 commit)
## 2026-11-24: bump scripts 5407dd69...0297b399 (3 commits)

## 2026-11-26: bump workflows 3d9cef00...c5759814 (1 commit)

## 2026-11-26: `lg` git-log alias + skills regeneration sweep

- `sourceme.sh`: `lg` alias = `git log --graph` with `%h %ad %d %s`; `%C(auto)` keeps the oneline colors, `--date=format:'%Y-%m-%d %H:%M'` adds author date+time.
  Shell alias rather than git config (repo rule: never edit git config); lives in interactive shells that source `sourceme.sh`.
- `README.md` Aliases table gained the `lg` row.
- `generate-skills` `allowed-tools` change (`deps/workflows` `4fc8828`) swept across repos: all existing generated skills already on the new template; missing `.devin/skills/` wrappers created for `hw-commons`' two local recipes; hw-commons' stale in-clone `skills/` resolves via its pending gitlink bump.
- snippet: `config/devin/config.json` session config set to ask for approval on edit and write.

## 2026-11-26: fresh-install CI gains a `-f` leg

- `checkhealth.sh -f/--full`: wayland tools promote warn -> fail; without it a `-f` install missing all 7 binaries still exited 0.
- `fresh-install.yml`: `mode: [tools, full]` matrix, MODE passed via bwrap `--setenv`; `g++` added to the harness apt list (waybar is C++); readme-docs gate stays on the tools leg; timeout 150 -> 240 for the extra builds.
- Scope: proves the `-f` path builds and lands (PATH presence, fake-root sudo steps), not a running compositor; expect first-run findings on foot's subprojects and 26.04 package names.
## 2026-12-02: bump workflows c5759814...7e8f84df (1 commit)

## 2026-12-08: devin config json fix

- `config/devin/config.json`: the `permisions` object was closed with a stray `{` instead of `}`; fixed and published to `main` (`488c56b`).

## 2026-12-18: sioyek PDF viewer, tracking upstream `development`

- `deps/sioyek` submodule added on upstream `development` (latest tagged release v2.0.0 is 2022; apt's 2.0.0+dfsg rejected for the same reason). `bootstrap.sh` runs upstream `build_linux.sh` unchanged (vendored mupdf with system harfbuzz, then qmake/Qt6); `envs/bin/sioyek` shims `deps/sioyek/build/sioyek`, which reads prefs/keys/shaders via applicationDirPath, so the build dir must stay next to the binary.
- `sioyek-deps.yml`: Qt6 module devs (base/svg/declarative/speech + qmake6) and the mupdf build deps; `checkhealth.sh` PATH list gained `sioyek`.
- `config/sioyek/`: `prefs_user.config` (nvr synctex inverse search, window per file, dark mode at startup) + `keys_user.config` (`<C-b>` statusbar toggle); the dev build reads `$XDG_CONFIG_HOME/sioyek/` via `QStandardPaths::AppConfigLocation`. Whitelisted in `.gitignore`; runtime DBs land ignored under `config/share/sioyek/`.
- `update-docs.sh` stage 4 parses both sioyek key files into `@@sioyek` (upstream `keys.config`) and `@@sioyek-user` tables in the new README section; missing sources warn in write mode and fail `--check`, same contract as the nvim stage.
- Owner steps pending: `git submodule add -b development https://github.com/ahrm/sioyek.git deps/sioyek`, then `./bootstrap.sh` (Qt6/mupdf build) and `./update-docs.sh` to fill the README tables.
- Runtime finding: on wayland the app builds but Qt6's `QOpenGLWidget` can't create an EGL context (`QEGLPlatformContext` 3009); `xcb` through dwl's lazy XWayland works.
  `WORKAROUNDS.md` created for the convention; `sioyek-xcb-shim` is its first entry: `config/sioyek/sioyek.sh` defaults `DISPLAY` to `:0` (dwl sets it only for children spawned after xwayland-ready) and execs the binary with `-platform xcb`; `envs/bin/sioyek` shims the launcher.
## 2026-12-18: bump dwl 5d45830d...fd0b8e5f (1 commit)
## 2026-12-18: bump workflows 7e8f84df...0faf5bd2 (3 commits)
## 2026-12-18: bump dwl fd0b8e5f...6b43b7db (1 commit)
## 2026-12-19: bump scripts 0297b399...da1c405e (2 commits)

## 2026-12-19: session-wide DISPLAY for X clients

- `sourceme` exports `DISPLAY="${DISPLAY:-:0}"` and `dwl-startup.sh` pushes it into the dbus/systemd activation env (deps/scripts bump pending): X clients launched from any layer reach XWayland. Generalizes the `sioyek-xcb-shim` pattern; BACKLOG's nautilus/X-handler item closed, `image/*` -> `mpv` mime repoint kept as belt and braces.

## 2026-12-20: nvim: vim-gitgutter -> gitsigns

- `GitGutterPreviewHunk` crashed intermittently on `invalid window id` (stale cached `s:winid` reused without a validity check; two more `winbufnr` sites with the same bug). airblade/vim-gitgutter is dormant; migrated instead of patching upstream.
- gitsigns spec now owns the signcolumn plus gitgutter's map family: `<leader>hp` preview, `hs` stage, `hu` unstage, `hr` revert (`reset_hunk`), `]c`/`[c` nav, `ic`/`ac` text objects (ac = inner only, gitsigns has no context-including object). Visual `hs`/`hu`/`hr` act on selected lines. `hs`/`hu` are directional via a `get_hunks()` guard, since `stage_hunk()` itself toggles. All stage/unstage/reset maps run inside `refresh()`: gitsigns' hunk caches only update on attach/save and its own stage calls, so changes (un)staged outside the session need a manual pull of index state. `<leader>hl` visual stage unchanged. fugitive and the Snacks `<leader>gp` gh_pr map untouched.
- The 3-line stale-winid patch in the lazy checkout is moot; the plugin dir disappears on next `:Lazy clean`.

## 2026-12-20: nvim: plugins.lua -> per-plugin spec files

- `lua/plugins/plugins.lua` emptied to a stub (`return {}`): every spec now lives in its own `plugins/<name>.lua` (fugitive, ripgrep, vinegar, surround, nerdy, markdown-preview, gitsigns). Two duplicate specs merged into their files: vim-mundo gains `lazy = false`, nvim-treesitter's stale `opts.ensure_installed` spec dropped in favor of the existing `install{}` list, which gains `cpp`/`verilog` (the old `"c++"` was never a valid parser name).
- README fence names track the group attribution: function-callback maps group by spec-file stem (`gitsigns`, `vim-fugitive`), string-rhs keys by plugin.name (`nerdy.nvim`). `plugins.lua` left for manual `rm` (repo rules reserve deletion for the owner).

## 2026-12-20: nvim: clangd + bear for C/C++ go-to-definition

- `C-]` on dwl.c fell back to ctags (E433): no clangd in mason `ensure_installed`, no LSP -> no `tagfunc`. Added `clangd`; `gd`/`gr`/`K`/`C-]` now resolve via LSP on C/C++ buffers.
- `config/autocmds.lua`: FileType autocmd runs `bear -- make -B` async when a C/C++ buffer sits in a git repo with a Makefile but no `compile_commands.json`, then `LspRestart clangd`. Once per repo (JSON existence is the skip), `-B` forces a rebuild so bear captures every compile.
- `bear` bootstrapped: `bear-deps.yml` + `ensure_tool` in bootstrap.sh (standalone section), `checkhealth.sh` PATH check, README tool table row.
- Follow-ups after first live run: a partial JSON self-persisted when `make` died on a root-owned `deps/dwl` generated file (clangd inferred wrong flags everywhere); on_exit now deletes it and warns. Every autocmd path notifies once per root per session (traced/skipped/not-installed). `snyk_ls` excluded from mason `automatic_enable` (auth nag on file open); `verilog` dropped from the treesitter install list (unsupported name, `systemverilog` covers it).
## 2026-12-20: dwl: dwl.h extraction, standalone-parsable config.h

- `deps/dwl` `a365926f`: `config.h`/`config.def.h` were only valid mid-`dwl.c` (they bind types + `static` handlers defined there), so clangd's standalone parse flooded with fake errors and `gd` dead-ended; the fix that keeps diagnostics real is making the file self-contained. New `dwl.h` holds the config-facing interface: `Arg`/`Button`/`Key`/`Layout`/`MonitorRule`/`Rule` typedefs, `Monitor` forward decl, the cursor enum, and extern decls for every handler reachable from `keys[]`/`buttons[]`/`layouts[]` (~25); `static` dropped from those defs so the header's references and `dwl.c`'s definitions merge into one index symbol (`gd` on `tile` inside `config.h` lands `dwl.c`). `config.def.h` and the `cp` rule are gone: `config.h` is now the tracked canonical file (un-gitignored), `dwl.o` dep line + `dist` list updated.
- Verified headless: `clangd --check=config.h` 0 diagnostics standalone, `dwl.c` unchanged clean, LSP `textDocument/definition` resolves into `dwl.c`. Behavior of the binary is identical; the only codegen delta is ~25 exported symbols.

## 2026-12-20: waybar: working bar toggle + pinned temperature sensor

- `MOD+b` was dead: dwl `togglebar` broadcasts `toggle_visibility` over dwl-ipc-v2, but waybar's dwl module stubs that handler out (`src/modules/dwl/{tags,window}.cpp`, intentionally empty). Rebound in `deps/dwl/config.h` to `spawn SHCMD("killall -SIGUSR1 waybar")`, waybar's own visibility toggle (`Bar::toggle()`, `on-sigusr1` default mode `toggle`; confirmed in vendored `src/main.cpp`). Tagged `WORKAROUND: waybar-togglebar-sigusr1`, entry in WORKAROUNDS.md; revert if the bar ever implements the event.
- `temperature` module showed a frozen 20C: auto-detection latched onto `thermal_zone0` ("INT3400 Thermal", a dummy zone stuck at 20000mC). Pinned `hwmon-name: "coretemp"` + `input-filename: "temp1_input"` in `config/waybar/config.jsonc`: name-based lookup, stable across hwmon/thermal-zone index shifts (real sensor currently `x86_pkg_temp` ~42C).
- Pick up live: re-login for the rebuilt `deps/dwl/dwl`; `killall -SIGUSR2 waybar` reloads the temperature config.

## 2026-12-19: bump scripts da1c405e...b2db0a55 (1 commit)
## 2026-12-20: bump dwl 6b43b7db...a365926f (1 commit)
## 2026-12-20: bump dwl a365926f...66d704bb (1 commit)
## 2026-12-20: bump scripts b2db0a55...75a6819a (1 commit)

## 2026-12-21: sioyek: paper download backend repointed to OpenAlex

- `download_paper_under_cursor`/`download_overview_paper`/`download_paper_with_name` hung on "searching" then showed an empty pick menu: the default `paper_search_url` (`search.fatcat.wiki`, an ES `_search` endpoint) times out at connection level while `scholar.archive.org`, its successor, exposes no raw ES API. Not a permissions issue: `ensure_internet_permission` is Android-only.
- `config/sioyek/prefs_user.config`: repointed at `api.openalex.org/works?search=` with `paper_download_{url,title,contrib}_path` = `results[].best_oa_location.pdf_url` / `results[].title` / `results[].doi`. The contrib path must stay 1:1 with works (results are zipped positionally), so DOI, not `authorships[]`. Tagged `WORKAROUND: sioyek-paper-search-openalex`, entry added.
- WORKAROUNDS.md `sioyek-visual-mark-snap` entry corrected: it still claimed the local `smooth_visual_mark_scroll` patch existed; superseded by upstream `ruler_stick_to_bottom`.