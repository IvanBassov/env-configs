# WSL-friendly Bash customizations shared across machines.

# Common navigation and safety aliases.
alias ll="ls -l"
alias la="ls -a"
alias lla="ls -la"
alias llt="ls -lart"
alias rm="rm -i"
alias cp="cp -i"
alias mv="mv -i"

# Bare repo alias for tracking scattered config files without cluttering $HOME.
alias hgit="git --work-tree=$HOME --git-dir=$HOME/.hgit"

# Diff with Visual Studio Code (always launches a fresh window).
alias vsdiff="code -n --wait --diff"

# Wrapper that skips git when diffing two plain files, otherwise falls back to git or hgit.
unalias vsdiff
vsdiff() {
  if [ $# -eq 2 ] && [ -f "$1" ] && [ -f "$2" ]; then
    code -n --wait --diff "$@"
  else
    git vsdiff "$@" || hgit vsdiff "$@"
  fi
}

# Alias `vscode` as a convenience synonym for `code`.
alias vscode="code"

# Default grep to recursive, text-only searches when reading from a TTY.
# Prefix with a backslash (e.g., \grep) to bypass this wrapper.
unalias grep 2>/dev/null
grep() {
  if [ -t 0 ]; then
    command grep -r -I "$@"
  else
    command grep "$@"
  fi
}

# Launch Chrome when commands rely on $BROWSER.
export BROWSER=/mnt/c/Program\ Files/Google/Chrome/Application/chrome.exe

# Create this symlink for apps that invoke the x-www-browser helper:
#sudo ln -s /mnt/c/Program\ Files/Google/Chrome/Application/chrome.exe /usr/bin/x-www-browser

# Leave file contents on screen when less exits.
export LESS="-MIRFX"

# Use vi-style line editing in Bash.
set -o vi

# Remove Windows Terminal shared-directory highlighting.
export LS_COLORS="$LS_COLORS:ow=0:tw=0:"

# Show user, distro, last three path segments, and current branch in the prompt.
PWD3='${PWD#${PWD%/*/*/*}/}'

parse_git_branch() {
  git branch 2> /dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/ (\1)/'
}

GIT_PROMPT="\
\[\033[34m\]\u\
\[\033[00m\]@\
\[\033[31m\]$WSL_DISTRO_NAME \
\[\033[32m\]$PWD3\
\[\033[33m\]\$(parse_git_branch) \
\[\033[00m\]$ "

PROMPT_COMMAND=
PS1=$GIT_PROMPT

# Avoid duplicate entries when recording shell history.
HISTCONTROL=ignoreboth:erasedups

# Increase the in-memory history list and the on-disk history file.
HISTSIZE=10000
HISTFILESIZE=20000

# Append to the history file instead of overwriting it at shell exit.
shopt -s histappend
