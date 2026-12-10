# More restrictive umask
umask 077

### PATH
# /!\ Keep this at the top of the file because some commands below may rely on PATH including their
# bin (e.g. `go env`)
# The PATH variable is read left-to-right, so we put the directories that are most likely to
# override others at the beginning of the variable
# Homebrew
if ~/.usr/bin/_onmacos; then
    export BREW_PREFIX=/opt/homebrew
    PATH=${BREW_PREFIX}/sbin:${PATH}
    PATH=${BREW_PREFIX}/bin:${PATH}
fi
# Bun
PATH=~/.bun/bin:${PATH}
# Node
PATH=~/.cache/npm/bin:${PATH}
# Python
PATH=~/.local/bin:${PATH}
# Go
PATH=~/.cache/go/bin:${PATH}
# Rust
PATH=~/.cache/cargo/bin:${PATH}
# Nix
PATH=~/.nix-profile/bin:${PATH}
# Custom scripts and symlinks
PATH=~/.usr/bin:${PATH}
export PATH
### PATH

# Emacs as default editor
# https://unix.stackexchange.com/questions/4859/visual-vs-editor-whats-the-difference
export EDITOR='emacsclient -a "" --tty'
export VISUAL='emacsclient -a "" --tty'

# FZF
export FZF_DEFAULT_OPTS='--bind=esc:,ctrl-u:preview-half-page-up,ctrl-d:preview-half-page-down --cycle --layout=reverse --scroll-off=20'

### Pager
# Check the lesskey config file for less' keybindings.
export PAGER=less
# Set the default less options
# -i smart case search
# -M show line numbers in prompt
# -R interpret ANSI color escape sequences
# -j4 search results will be 4 lines lower than the top of the screen
# --no-edit-warn Suppress the `WARNING: This file was viewed via LESSOPEN` warning
# --no-paste Enable bracketed paste: E.g. pasting `q` shouldn't exit less.
# --use-color Eanble colored text
# For the -D options, see `man -P "$PAGER -p '-Dxcolor'" less`
export LESS='-i -M -R -j4 --no-edit-warn --no-paste --use-color -DCwk -DEr~ -DNr -DPw~ -DSw~'

# Set man pager color options
export MANPAGER='less -Dd+r -Dk+r -Dsw~ -Dug*'

# Fix broken man page colors on Linux after roff update
# https://web.archive.org/web/20250309205344/https://bbs.archlinux.org/viewtopic.php?pid=2113876#p2113876
export MANROFFOPT=-c

# Go
export GOPATH=~/.cache/go

# Nix
if ~/.usr/bin/_onmacos; then
  [[ -f /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]] \
    && . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
fi

# Npm
export NPM_PACKAGES=~/.cache/npm

# Python
export PYTHONPATH=~/.usr/lib/:${PYTHONPATH}

# Rust
export CARGO_HOME=~/.cache/cargo


# Disable the `[mosh]` prefix
export MOSH_TITLE_NOPREFIX=

# Set the locale
export LC_ALL=en_US.UTF-8
