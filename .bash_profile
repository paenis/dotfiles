#
# ~/.bash_profile
#

[[ -f ~/.bashrc ]] && . ~/.bashrc

# niri-session imports its environment from `bash -l`, a *non-interactive* login shell,
# and .bashrc returns early in that case, so its PATH exports never run. Repeat them
# here (no-op in interactive login shells, where .bashrc already added them).
for d in "$HOME/.cargo/bin" "$HOME/.local/bin" "$HOME/.local/share/pnpm"; do
	case ":$PATH:" in *":$d:"*) ;; *) PATH="$d:$PATH" ;; esac
done
unset d
export PATH

# Added by Toolbox App
export PATH="$PATH:/home/cark/.local/share/JetBrains/Toolbox/scripts"


source /home/cark/.config/broot/launcher/bash/br
export PATH=$PATH:/home/cark/.spicetify


# BEGIN opam configuration
# This is useful if you're using opam as it adds:
#   - the correct directories to the PATH
#   - auto-completion for the opam binary
# This section can be safely removed at any time if needed.
test -r '/home/cark/.opam/opam-init/init.sh' && . '/home/cark/.opam/opam-init/init.sh' > /dev/null 2> /dev/null || true
# END opam configuration
