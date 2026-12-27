#!/usr/bin/env zsh

# Check for fd, eza, and app-alias, and import
if [ -e /usr/bin/eza ]; then
    if [ -e /usr/bin/fd ]; then
        export EXSHELL_TEMP_APP_ALIAS=true
    fi
fi
    
if [ -e ~/.nix-profile/bin/eza ]; then
    if [ -e ~/.nix-profile/bin/fd ]; then
        export EXSHELL_TEMP_APP_ALIAS=true

    fi
fi

if [ "$EXSHELL_TEMP_APP_ALIAS" = true ]; then
    if [ -e ~/.config/zsh/src/alias/app-alias.zsh ]; then
        source ~/.config/zsh/src/alias/app-alias.zsh
    else
        echo "Ex-Shell Aliases Not Found!"
    fi
else
    echo "Ex-Shell Alias Dependencies Not Found!"
fi