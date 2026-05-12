# Environment Configs, Then and Now

I’ve bounced between shells and editors since the 1990s—starting in tcsh when it dominated campus labs, sliding into bash as tcsh stagnated, cutting my teeth in Emacs and vi/vim, dabbling in Atom during its heyday, and these days living mostly in Visual Studio Code inside WSL. I hung onto tcsh and Emacs longer than most, even wiring up creative configs to mimic early bash niceties until it simply couldn’t keep pace. Some of the habits in these configs still echo that tcsh era. What you’ll find here is the shareable subset of my environment settings—the baseline I carry from machine to machine, broad enough that others might benefit too.

## Why One Repo?

All of these files travel together because they solve the same problem: keep my daily environment predictable whether I’m in WSL, Linux, or a fresh workstation. Housing them in a single repository makes it easier to track changes, document quirks, and sync everything in one go.

> If you need more sophisticated Git pieces—helper scripts, aliases, and an extended `.gitconfig`—check out the companion [**git-toolkit**](https://github.com/IvanBassov/git-toolkit) repo. It packages those components without the broader shell/editor configuration.

## File Locations

- Bash (`.bashrc`): `$HOME/.bashrc`
- Git (`.gitconfig`): `$HOME/.gitconfig`
- Visual Studio Code (`settings.json`): `%HOMEPATH%\AppData\Roaming\Code\User\settings.json`
- Vim (`.vimrc`): `$HOME/.vimrc`
- Emacs (`.emacs`): `$HOME/.emacs`

## Bash (`.bashrc`)

This profile anchors my WSL sessions: it keeps the prompt informative, the history tidy, and the common commands safe.

Highlights:

- Interactive `rm`, `cp`, and `mv` to prevent accidental overwrites.
- A smart `grep` wrapper that defaults to recursive, text-only searches when invoked from a terminal (use `\grep` to bypass it).
- Prompt showing the current distro, user, last three path segments, and Git branch.
- History options tuned for long-lived shells (`histappend`, no duplicates, generous history sizes).
- Chrome integration via `$BROWSER` plus notes on the optional `x-www-browser` symlink.
- `vsdiff`, which opens two plain files directly in VS Code and otherwise defers to Git’s difftool.
- `hgit`, a bare-repo alias for versioning config files scattered across `$HOME` without cluttering the tree.

## Git (`.gitconfig`)

This trimmed configuration keeps Git fast to use from the command line:

- Several flavors of `git lol` for graphical logs (relative dates, absolute dates, decorated refs).
- Shortcuts like `st` for `status`, `br` for branch listings sorted by last commit, and `df`/`diff-mb` helpers.
- VS Code registered as both the difftool and mergetool so CLI workflows and editor tooling stay aligned.
- The `vsdiff` alias matches the Bash wrapper, keeping diffs consistent whether I launch them through Git or directly.

### Tracking Configs with `hgit`

Keeping these files synchronized used to require ad-hoc scripts. Now I lean on a bare Git repository that treats `$HOME` as the working tree while storing Git metadata elsewhere.

1. **Create a bare remote (one-time, on Windows for me):**
   ```bash
   cd /mnt/c/Users/<windows-user>/local-repos
   mkdir wsl-home.git
   cd wsl-home.git
   git init --bare
   ```
2. **Initialize the local helper:**
   ```bash
   alias hgit='git --work-tree=$HOME --git-dir=$HOME/.hgit'
   hgit init
   hgit config --local status.showUntrackedFiles no
   hgit remote add localbare /mnt/c/Users/<windows-user>/local-repos/wsl-home.git
   hgit pull localbare master
   ```
3. **Use `hgit` like a regular Git client:**
   ```bash
   hgit add .bashrc .gitconfig .vimrc .emacs docs/readme.txt
   hgit commit -m "Update environment configs"
   hgit remote add origin git@your.git.host:account/wsl-home.git
   hgit push origin master
   ```

Because the working tree is `$HOME`, I can keep running `hgit status`, `hgit add`, and `hgit pull` without accidentally sweeping my entire home directory into version control. When I need a quick inventory I reach for:

```bash
hgit ls-tree --full-tree -r --name-only HEAD
```

And for muscle-memory continuity, I mirror that command in regular Git:

```bash
git config --global alias.ls 'ls-tree --full-tree -r --name-only HEAD'
```

It’s a clean, portable trick—much easier than juggling tarballs or ad-hoc sync scripts.

## Visual Studio Code (`settings.json`)

VS Code is my modern daily driver, especially inside WSL. The settings file lives in `%HOMEPATH%\AppData\Roaming\Code\User\settings.json` on Windows and controls most of my editing ergonomics.

Extensions and behaviors that matter most:

- **Tab Anywhere** – Lets the Tab key auto-indent the current line regardless of cursor position.
- **Remote - WSL** – Bridges Windows and WSL. Install it from the marketplace:  
  <https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-wsl>

Remote - WSL workflow:

1. Install **Remote - WSL** in VS Code on the Windows side.
2. From a WSL shell, run `code .`; VS Code installs the remote server automatically and reopens in the WSL context.

Once connected, integrated terminals, tasks, and explorers all run against the Linux filesystem. The official documentation dives deeper: <https://code.visualstudio.com/docs/remote/wsl>.

### Diff & Error Notes

- “Hide Unchanged Regions” is enabled to collapse noise in diffs. I used to rely on Meld for this; now the `vsdiff` alias keeps everything in VS Code. Toggle it off inside the diff editor when you need full context.
- To locate commands quickly, open the Command Palette via right-click → “Command Palette…”, `Ctrl+Shift+P`, or `F1`, then search for options like “Enable Error Squiggle” or “Disable Error Squiggle”.

## Vim (`.vimrc`)

Vim is still my go-to when I want a lightweight terminal editor. This configuration keeps things familiar without overcomplicating the setup.

Highlights:

- Clears the Red Hat auto “return to last cursor” autocmd so buffers always open at the top unless I opt in.
- Leaves search highlighting disabled by default (uncomment `set nohlsearch` to re-enable it).
- Keeps the terminal from resetting when exiting Vim.
- Maintains paste mode readiness to avoid unwanted comment prefixes.

## Emacs (`.emacs`)

Emacs remains invaluable for quick Lisp experiments and when I need desktop session management.

Notes:

- I run `emacs-lucid` because the GTK build on my setups launches minimized; Lucid behaves properly while still looking good.
- Font scaling shortcuts follow the defaults: `C-x C-+` increases, `C-x C--` decreases, and `C-x C-0` resets (see the [Emacs manual](https://www.gnu.org/software/emacs/manual/html_node/emacs/Text-Scale.html)).
- To skip reloading saved desktops, start with `emacs --no-desktop` (see the [session management doc](https://www.gnu.org/software/emacs/manual/html_node/emacs/Saving-Emacs-Sessions.html)).
- Quick install references I keep handy:
  - `sudo yum install emacs`
  - `sudo apt install emacs-lucid`

---

Feel free to copy snippets, open issues, or suggest improvements if you spot a cleaner way to keep these old-school habits humming in a modern toolchain.
