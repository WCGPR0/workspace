## alpine

Alpine is a nice, low-bloat, base image and especially since I'm using a M1 chip Macbook (which is arm64), by default, the image will be an [arm64v8 image](https://hub.docker.com/r/arm64v8/alpine/).

However, I ran issues with nodenv as it will [pull node builds with glibc instead of musl](https://github.com/nodejs/build/issues/1140), the node binaries do not work. See a hacky workaround in this commit [e800a07](https://github.com/WCGPR0/workspace/commit/e800a073ed17c24917a884d558dc756458ed4b8f).

While I could [force Docker to build for x86_64](https://github.com/WCGPR0/workspace/commit/e800a073ed17c24917a884d558dc756458ed4b8f) or [install glib but I would rather keep Alpine pristine and install node binaries buitl for musl-libc](https://stackoverflow.com/questions/45973481/alpine-linux-in-docker-container-env-cant-execute-node-no-such-file-or). As such, I have lost interest in using this base image for my development, because of how necessary they are in my current workspace.

I removed nodenv (and to be consistent, rbenv and pyenv), and would use this environment more for microservices development or when I don't have to swap between versions of ruby, python, or node.

My current preferred base OS for development is [Arch](../../tree/arch).


### Features
* ~~rbenv, nodenv, rbenv _-(removed in [e381e0f](https://github.com/WCGPR0/workspace/commit/e381e0f77920283a6aebc98a934cea1fa008dbbf))_~~
* nvim (lazy.nvim, Carbonfox)

### Neovim (lazy.nvim) and shell layout

* `nvim/` — the lazy.nvim config (mirrors the live Mac `~/.config/nvim`),
  23 plugins pinned in `nvim/lazy-lock.json`: Carbonfox, Telescope
  (+fzf-native, live-grep-args), treesitter (main branch, 15 parsers),
  nvim-tree, fugitive + vim-rhubarb, gh.nvim, blink.cmp (pure-Lua fuzzy
  matcher — no Rust binary needed on musl), native LSP via lspconfig
  (gopls, lua_ls, rust-analyzer with clippy-on-save, pyright, bashls,
  ruby_lsp; each only enabled when its binary is installed),
  rainbow_csv, dadbod-ui, nvim-notify, vim-better-whitespace, vim-ruby.
  Deliberately omitted in the container: Codeium (glibc binary + auth),
  rustaceanvim (covered by rust-analyzer above), markdown-preview
  (needs a yarn build), hardtime (disabled on the Mac too).
* Same editor defaults/keymaps as the Mac: Space leader,
  `<leader>ff/fg/fb/fh/fw`, `<C-n>` file tree, `relativenumber`,
  `80,120` ruler, 2-space indent, persistent undo, `<leader>e` / `[d` /
  `]d` diagnostics. The old vim-plug `.vimrc` is gone; the Dockerfile
  runs `Lazy! sync` and installs treesitter parsers sequentially
  (parallel `tree-sitter build` runs exceed the CLI's build lock).
* Shell split: `.profile` holds universal POSIX env (`TERM`,
  `COLORTERM`, `EDITOR`, FZF, Go) and is sourced by `.zshenv` (every
  zsh invocation, incl. non-interactive SSH one-shots) and by the
  `.bash_profile` shim; `.zprofile` is login-only zsh (version
  managers, macOS-guarded Keychain tokens); `.zshrc` is interactive-only
  (oh-my-zsh/spaceship, `gcom`, direnv hook, tty-guarded `GPG_TTY`);
  `.aliases` holds the shared kubectl aliases.

## Windows 11 + Windows Terminal over SSH (Carbonfox)

This env and my live Mac setup both use **Carbonfox**: Neovim uses
`EdenEast/nightfox.nvim` with `colorscheme carbonfox` (live:
`~/.config/nvim/lua/plugins/nightfox.lua`; here: the `nvim/` config in
this repo, via lazy.nvim)
and iTerm2's Default profile (Dark) is byte-for-byte Nightfox's upstream
`carbonfox.itermcolors` (bg `#161616`, fg `#f2f4f8`).

### Why SSH colours look wrong from Windows

SSH sends ANSI escape codes; your *local* terminal emulator renders them.
ANSI colours 0–15 (shell prompt, `ls --color`, git, most CLI tools) are
mapped through the local palette — Windows Terminal's default *Campbell*
scheme, hence the garish colours. Truecolour (24-bit) escape sequences
from a `termguicolors` Neovim bypass the palette. So mirroring the Mac
UX from Windows 11 needs both layers to be Carbonfox:

1. **Windows Terminal palette** (below) — for ANSI 0–15, bg/fg, cursor,
   selection.
2. **Neovim colourscheme on the remote Linux box** — this repo's `nvim/`
   config already sets `carbonfox` (with the live styles: italic
   comments, bold keywords/variables); on another remote, copy the
   `nightfox.lua` plugin spec so syntax highlighting matches. A terminal
   scheme alone cannot fix a remote default theme.

### 1. Add the Carbonfox scheme to Windows Terminal

Open `settings.json` with `Ctrl+Shift+,` in Windows Terminal
(`%LOCALAPPDATA%\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json`),
add this object to the top-level `"schemes"` array (this is Nightfox's
own `extra/carbonfox/windows_terminal.json`, verified against the live
iTerm2 profile), then apply it via `"profiles"` → `"defaults"` so it
covers the PowerShell/cmd profile you `ssh` from:

```json
{
    "name": "carbonfox",
    "background": "#161616",
    "foreground": "#f2f4f8",
    "cursorColor": "#f2f4f8",
    "selectionBackground": "#2a2a2a",
    "black": "#282828",
    "blue": "#78a9ff",
    "cyan": "#33b1ff",
    "green": "#25be6a",
    "purple": "#be95ff",
    "red": "#ee5396",
    "white": "#dfdfe0",
    "yellow": "#08bdba",
    "brightBlack": "#484848",
    "brightBlue": "#8cb6ff",
    "brightCyan": "#52bdff",
    "brightGreen": "#46c880",
    "brightPurple": "#c8a5ff",
    "brightRed": "#f16da6",
    "brightWhite": "#e4e4e5",
    "brightYellow": "#2dc7c4"
}
```

```json
"profiles": {
    "defaults": {
        "colorScheme": "carbonfox",
        "font": { "face": "Cascadia Mono", "size": 13 }
    }
}
```

Notes: `yellow` really is teal (`#08bdba`) and `cyan` is blue (`#33b1ff`)
in Carbonfox — intentional, keep it or it won't match Neovim with
`terminal_colors = true`. iTerm2 uses MesloLGS NF 13; install it on
Windows for an exact font match, otherwise Cascadia Mono (bundled) is
the fallback. Keep opacity at 100% — iTerm2 has transparency 0 / no blur.

### 2. Make sure the remote session negotiates truecolour

Windows OpenSSH (built into Windows 11) forwards `$TERM` to the server;
Windows shells don't set it reliably, so set it before connecting:

```powershell
$env:TERM = "xterm-256color"
ssh host
```

```bat
set TERM=xterm-256color
ssh host
```

On the Linux side (shell rc, e.g. `~/.zshrc`) add
`export COLORTERM=truecolor` if missing — this workspace's `.profile`
(loaded via `.zshenv` for every zsh invocation, incl. SSH one-shots)
exports both `TERM=xterm-256color` and `COLORTERM=truecolor`. If you run
tmux on the remote, also set `default-terminal "tmux-256color"` with a
truecolour (`Tc`) override so tmux doesn't strip the colours.

Verify after connecting: `echo $TERM $COLORTERM` should print
`xterm-256color truecolor`, and `nvim` should come up in Carbonfox
(comments italic, keywords bold) with `ls --color`/`git status` in the
palette above.

## Ubuntu (GNOME Terminal) + Byobu

The Carbonfox palette only needs to be set on the **outermost terminal
that draws the pixels**. Neovim's Carbonfox syntax colours are mostly
truecolour escapes, so they'll look right even on a stock palette —
the palette governs ANSI 0–15 (shell prompt, `ls`/`git`, tmux/Byobu
status bar, `:terminal` buffers) plus bg/fg/cursor/selection.

ANSI order, normal then bright:
`#282828 #ee5396 #25be6a #08bdba #78a9ff #be95ff #33b1ff #dfdfe0`
`#484848 #f16da6 #46c880 #2dc7c4 #8cb6ff #c8a5ff #52bdff #e4e4e5`,
bg `#161616`, fg `#f2f4f8`. (The teal "yellow" / blue "cyan" quirk is
intentional Carbonfox — keep it or colours won't match Mac/Windows.)

### GNOME Terminal (Ubuntu desktop, incl. `docker run -it` on the host)

GUI: Preferences → profile → Colors → turn off "Use system theme
colours", set bg/fg above, and paste the 16 colours as the custom
palette. Scripted (run inside the Ubuntu desktop session; applies to
the default profile — create a dedicated profile first if you don't
want to overwrite it):

```bash
PROFILE=$(dconf read /org/gnome/terminal/legacy/profiles:/default | tr -d "'")
BASE=/org/gnome/terminal/legacy/profiles:/:$PROFILE
dconf write $BASE/use-theme-colors "false"
dconf write $BASE/background-color "'rgb(22,22,22)'"
dconf write $BASE/foreground-color "'rgb(242,244,248)'"
dconf write $BASE/palette "['rgb(40,40,40)','rgb(238,83,150)','rgb(37,190,106)','rgb(8,189,186)','rgb(120,169,255)','rgb(190,149,255)','rgb(51,177,255)','rgb(223,223,224)','rgb(72,72,72)','rgb(241,109,166)','rgb(70,200,128)','rgb(45,199,196)','rgb(140,182,255)','rgb(200,165,255)','rgb(82,189,255)','rgb(228,228,229)']"
```

### Byobu

Byobu has no palette of its own: with the tmux backend it passes ANSI
colours through to the outer terminal (GNOME Terminal locally, or
Windows Terminal when SSH'd in — GNOME settings on a headless server
are irrelevant in that case). What Byobu breaks by default is
*truecolour passthrough*: it sets the inner `TERM` to
`screen-256color` without advertising RGB, so Carbonfox quantizes to
the nearest 256 colours. Fix with `byobu/.tmux.conf` in this repo:

```bash
cp byobu/.tmux.conf ~/.byobu/.tmux.conf   # newer XDG Byobu: ~/.config/byobu/.tmux.conf
```

It sets `default-terminal "tmux-256color"`, appends the
`xterm-256color:RGB` terminal override, and restyles the tmux status
bar to Carbonfox. Use the **tmux backend, not GNU Screen** (screen
cannot do truecolour): run `byobu-select-backend`, pick tmux, and
relaunch Byobu. The Alpine container needs no extra config — it
inherits this chain (outer palette → Byobu/tmux RGB → container
`nvim`), and its `.profile` already exports `TERM`/`COLORTERM` inside.

Verify inside Byobu: `echo $TERM` prints `tmux-256color`,
`tmux show -s default-terminal` agrees, and
`printf '\e[31mansired\e[0m\n'` vs
`printf '\e[38;2;238;83;150mtruecolor\e[0m\n'` render the same
pink-red (`#ee5396`).

