<h1 align="center">
  <img src="docs/media/banner.jpg" alt="repo-launcher" width="920" />
</h1>

<p align="center">Find a repository and get straight to work.</p>

<p align="center"><a href="https://github.com/Neokil/repo-launcher/issues">Report an issue</a></p>

repo-launcher adds **Repositories** to Spotlight on macOS and the application menu on Wayland Linux. Search your local checkouts and GitHub repositories in one picker, clone a missing checkout, or create a repository and open it in your editor. Linux also supports OneDev.

![Animated walkthrough of launching Repositories from Spotlight, opening a local checkout, cloning from GitHub, and creating a private repository](docs/media/workflow.gif)

*Illustrated walkthrough of the macOS workflow.*

## Installation

Clone this project and run the installer as your user.

```sh
git clone https://github.com/Neokil/repo-launcher.git
cd repo-launcher
```

### macOS

Install Git, `choose-gui`, and Visual Studio Code. Install `gh` and sign in to enable GitHub browsing and creation. [choose-gui on Homebrew](https://formulae.brew.sh/formula/choose-gui.html)

```sh
brew install git choose-gui gh
brew install --cask visual-studio-code
gh auth login
./install.sh
```

Press **⌘ Space**, type **Repositories**, and press **Return**. The installer puts the app in `~/Applications`. GitHub clones use HTTPS with GitHub CLI credentials.

### Linux

Use a Wayland session with fuzzel 1.11 or later, Bash 4+, Git, and `flock` and `setsid` from util-linux. Install Visual Studio Code with `code` on your session’s `PATH`, or use the `ide` command with `foot`. `notify-send` enables desktop notifications. [fuzzel manual](https://manpages.debian.org/unstable/fuzzel/fuzzel.1.en.html)

```sh
./install.sh
```

Search your application menu for **Repositories**. The installer puts the desktop entry in `$XDG_DATA_HOME/applications`, which defaults to `~/.local/share/applications`. If you use fuzzel to start applications, launch it in its normal application mode to find the entry.

- **GitHub.** Install `gh` and run `gh auth login`. The launcher uses the Git protocol configured in `gh`.
- **OneDev.** Install `curl`, `jq`, and a compatible `tod` CLI. Run `tod config set` with your server URL and access token, and set up SSH access to the server. The launcher uses the configured hostname for local checkouts. [OneDev CLI setup](https://docs.onedev.io/tutorials/ai/working-with-tod-and-skills)

Both platforms install the executable at `~/.local/bin/repo-launcher`. Run that path directly to open the picker from a terminal. Re-run `./install.sh` after pulling updates. It replaces the existing launcher and desktop entry at those paths.

## Features

- **Find and open.** `●` marks a local checkout and `○` marks a repository that will be cloned when selected. Local checkouts work without signing in.
- **Jump to a repository.** Enter `owner/repo`, a GitHub URL, or a GitHub SSH clone address. On Linux, you can also enter a configured OneDev project as `host/group/project` or paste its URL.
- **Create a repository.** With a remote configured, select **Create new repository**. GitHub prompts for an owner, name, and visibility. OneDev prompts for a name and optional parent project.
- **Return to recent work.** Linux sorts local checkouts by when you last opened them or Git last used them. On macOS, a floating panel shows fetch, clone, and open progress.

## Configuration

| Environment variable | Default | Effect |
| --- | --- | --- |
| `REPOS_DIR` | `~/repos` | Looks for and clones GitHub repositories at `owner/repo` under this directory. OneDev checkouts on Linux use `host/project/path`. |
| `REPO_LAUNCHER_EDITOR` (Linux) | `ide` if both `ide` and `foot` are available, otherwise `code` | Runs the chosen executable with the checkout path. `ide` runs in a new foot window. |

Set these variables in the graphical session’s environment for desktop launches. For a terminal launch, set them when running the executable.

Repository lists and clone errors are stored in `~/Library/Caches/repo-launcher` on macOS and `${XDG_CACHE_HOME:-$HOME/.cache}/repo-launcher` on Linux.

## Development

The platforms have separate launchers so each can use its native picker and desktop integration. The installer builds the Spotlight app from [its source](macos/Repositories.js) or writes the Linux desktop entry.

```sh
zsh -n macos/repo-launcher
bash -n linux/repo-launcher
bash -n install.sh
```
