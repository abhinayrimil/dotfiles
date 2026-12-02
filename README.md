# dotfiles

My zsh configuration for macOS (Apple Silicon), built on [Oh My Zsh](https://ohmyz.sh) with the [Powerlevel10k](https://github.com/romkatv/powerlevel10k) theme.

| File | Purpose |
| --- | --- |
| `.zshrc` | Interactive shell: theme, plugins, completion, history, aliases |
| `.zprofile` | Login shell: `PATH`, Homebrew, MacPorts, pyenv, editor, locale |

## Requirements

Install [Homebrew](https://brew.sh) and [Oh My Zsh](https://ohmyz.sh/#install), then:

```sh
brew install fzf autojump pyenv neovim neofetch

custom="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
git clone --depth=1 https://github.com/romkatv/powerlevel10k "$custom/themes/powerlevel10k"
git clone https://github.com/djui/alias-tips "$custom/plugins/alias-tips"
git clone https://github.com/jonmosco/kube-ps1 "$custom/plugins/kube-ps1"
for p in zsh-autosuggestions zsh-completions zsh-history-substring-search zsh-syntax-highlighting; do
  git clone "https://github.com/zsh-users/$p" "$custom/plugins/$p"
done
```

## Install

Back up your existing files first; the copy overwrites them.

```sh
git clone https://github.com/abhinayrimil/dotfiles.git
cd dotfiles
for f in .zshrc .zprofile; do
  [ -f ~/"$f" ] && cp ~/"$f" ~/"$f.backup"
  cp "$f" ~/"$f"
done
exec zsh -l
```

## Notes

- `.zshrc` sources `~/.local/bin/env` without checking that it exists. Remove that line if you don't have the file.
- The Docker, VS Code, MacPorts and Google Cloud SDK lines are optional. Remove or adjust any you don't use.
- The Powerlevel10k config (`~/.p10k.zsh`) is not included. Run `p10k configure` to create one.
- No secrets belong here. Keep them in an untracked file.
