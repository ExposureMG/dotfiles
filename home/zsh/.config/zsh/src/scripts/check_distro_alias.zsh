#!/usr/bin/env zsh

get_distro() {
  if [[ -r /etc/os-release ]]; then
    # Source in a subshell to keep global variables clean
    (
      source /etc/os-release
      # Lowercase the ID using Zsh parameter expansion
      print -r -- "${(L)ID}"
    )
  else
    # Fallback for macOS, BSD, or older Linux systems
    print -r -- "${(L)$(uname -s)}"
  fi
}

if [ "$EXSHELL_ALIAS_DEBIAN" = true ]; then
    source ~/.config/zsh/src/alias/platforms/debian.zsh
elif [ "$EXSHELL_ALIAS_ARCH" = true ]; then
    source ~/.config/zsh/src/alias/platforms/arch.zsh
elif [ "$EXSHELL_ALIAS_FEDORA" = true ]; then
    source ~/.config/zsh/src/alias/platforms/fedora.zsh
else
    DISTRO=$(get_distro)
    case "$DISTRO" in
        ubuntu|debian)
            source ~/.config/zsh/src/alias/platforms/debian.zsh
            export EXSHELL_ALIAS_DEBIAN=true
            ;;
        fedora|rhel|centos|rocky|almalinux)
            source ~/.config/zsh/src/alias/platforms/fedora.zsh
            export EXSHELL_ALIAS_FEDORA=true
            ;;
        arch|manjaro)
            source ~/.config/zsh/src/alias/platforms/arch.zsh
            export EXSHELL_ALIAS_ARCH=true
            ;;
#       darwin)
#           source ~/.config/zsh/src/alias/platforms/darwin.zsh
#           export EXSHELL_ALIAS_DARWIN=true
#           ;;
        *)
            echo "Unsupported OS/Distro: $DISTRO"
            ;;
    esac
fi
