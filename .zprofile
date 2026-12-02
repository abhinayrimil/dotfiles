# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:$HOME/.docker/bin"
# End of Docker Desktop section.

# Set PATH, MANPATH, etc., for Homebrew.
eval "$(/opt/homebrew/bin/brew shellenv)"

##
# Your previous $HOME/.zprofile file was backed up as $HOME/.zprofile.macports-saved_2024-03-06_at_21:39:52
##

# MacPorts Installer addition on 2024-03-06_at_21:39:52: adding an appropriate PATH variable for use with MacPorts.
export PATH="/opt/local/bin:/opt/local/sbin:$PATH"
# Finished adapting your PATH environment variable for use with MacPorts.


# MacPorts Installer addition on 2024-03-06_at_21:39:52: adding an appropriate MANPATH variable for use with MacPorts.
export MANPATH="/opt/local/share/man:$MANPATH"
# Finished adapting your MANPATH environment variable for use with MacPorts.

export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/shims:$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init --path)"

# Set default editor
export EDITOR="nvim"

# Set default prompt
export PS1="%n@%m %1~ %# "

# Example: Set up colorful prompt (if you want a colored prompt in login shell)
autoload -U colors && colors
export PS1="%F{cyan}%n@%m%f:%F{green}%~%f %# "

# Set locale
export LANG="en_US.UTF-8"
export LC_ALL="en_US.UTF-8"
neofetch
