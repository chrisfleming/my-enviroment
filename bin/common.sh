DIRCOLOURS=~/src/dircolors-solarized/dircolors.ansi-dark
if [ -f "$DIRCOLOURS" ]; then
	eval `dircolors $DIRCOLOURS`
fi

########################
# SSH agent fallback (bash and zsh)
########################
# Use the agent already in SSH_AUTH_SOCK (gcr-ssh-agent from the desktop session,
# a forwarded agent, or systemd's ssh-agent.socket) if it answers. Otherwise start
# one, so servers without a GUI still get an agent. start_agent is in aliases.sh.
SSH_ENV="$HOME/.ssh/environment"

# ssh-add -l: 0 = has keys, 1 = no keys, 2 = can't connect.
_ssh_agent_usable() {
  [[ -S ${SSH_AUTH_SOCK:-} ]] || return 1
  local rc
  if command -v timeout >/dev/null; then
    timeout 3 ssh-add -l >/dev/null 2>&1
  else
    ssh-add -l >/dev/null 2>&1
  fi
  rc=$?
  (( rc == 0 || rc == 1 ))
}

if command -v ssh-add >/dev/null && ! _ssh_agent_usable; then
  if command -v keychain >/dev/null; then
    _ssh_keys=()
    for _k in id_rsa id_ed25519 id_sftp; do
      [[ -f $HOME/.ssh/$_k ]] && _ssh_keys+=("$_k")
    done
    eval "$(keychain --quiet --eval --inherit any "${_ssh_keys[@]}" 2>/dev/null)"
    unset _ssh_keys _k
  elif [[ -f $SSH_ENV ]] && . "$SSH_ENV" >/dev/null && kill -0 "$SSH_AGENT_PID" 2>/dev/null; then
    : # re-using the agent saved from an earlier shell
  else
    start_agent
  fi
fi
unset -f _ssh_agent_usable


