# Import aliases
if [ -e ~/.config/zsh/src/alias/alias.zsh ]; then
    source ~/.config/zsh/src/alias/alias.zsh
else
    echo "Ex-Shell Aliases Not Found!"
fi

if [ -e ~/.config/zsh/src/alias/bindings.zsh ]; then
    source ~/.config/zsh/src/alias/bindings.zsh
else
    echo "Ex-Shell Bindings Not Found!"
fi

# Import distro alias
if [ -e ~/.config/zsh/src/scripts/check_distro_alias.zsh ]; then
    source ~/.config/zsh/src/scripts/check_distro_alias.zsh
else
    echo "Ex-Shell Distro Aliases Not Found!"
fi

# Import app alias
if [ -e ~/.config/zsh/src/scripts/check_app_alias.zsh ]; then
    source ~/.config/zsh/src/scripts/check_app_alias.zsh
else
    echo "Ex-Shell App Aliases Not Found!"
fi

# Nix
if [ -e ~/.nix-profile/etc/profile.d/nix.sh ]; then 
    . ~/.nix-profile/etc/profile.d/nix.sh;
    export EXSHELL_NIX=true
fi

# zsh-completions
if [ -e ~/.config/zsh/src/plugins/completions/src ]; then 
    fpath=(~/.config/zsh/src/plugins/completions/src $fpath);
else
    echo "zsh-completions Not Found!"
fi

# KDE Builder
if [ -e ~/.local/share/kde-builder/data/completions/zsh ]; then fpath=(~/.local/share/kde-builder/data/completions/zsh $fpath); fi

# Check fzf /usr/bin then nix
if [ -e /usr/bin/fzf ]; then
    . <(/usr/bin/fzf --zsh)
    autoload -U compinit; compinit
    . ~/.config/zsh/src/plugins/fzf/fzf-tab.plugin.zsh
elif [ -e ~/.nix-profile/bin/fzf ]; then
    . <(~/.nix-profile/bin/fzf --zsh)
    autoload -U compinit; compinit
    . ~/.config/zsh/src/plugins/fzf/fzf-tab.plugin.zsh
fi

# Fast Syntax Highlighting
if [ -e ~/.config/zsh/src/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh ]; then source ~/.config/zsh/src/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh; fi

# brew
if [[ -d /home/linuxbrew/.linuxbrew && $- == *i* ]] ; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv | grep -Ev '\bPATH=')"
  HOMEBREW_PREFIX="${HOMEBREW_PREFIX:-/home/linuxbrew/.linuxbrew}"
  export PATH="${PATH}:${HOMEBREW_PREFIX}/bin:${HOMEBREW_PREFIX}/sbin"
  export EXSHELL_BREW=true
fi

# Import agkozak theme
if [ -e ~/.config/zsh/src/themes/theme.zsh ]; then
    source ~/.config/zsh/src/themes/theme.zsh
else
    echo "Ex-Shell Agkozak Not found! Falling back to default zsh theme"
fi

if [ -e /usr/local/xenon ]; then
    export DEVKITXENON="/usr/local/xenon"
else
    if [ -e $HOME/.local/share/xenon ]; then
        export DEVKITXENON="$HOME/.local/share/xenon"
    fi
fi

export PATH="$HOME/.local/bin:$PATH"
export PATH="$DEVKITXENON/bin:$PATH"