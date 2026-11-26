if status is-interactive
# Commands to run in interactive sessions can go here
  bind delete backward-delete-char

  # SSH agent fallback, same logic as bin/common.sh (bash and zsh). Use the agent in
  # SSH_AUTH_SOCK (gcr-ssh-agent from the desktop session) if it answers; otherwise
  # start one, so servers without a GUI still get an agent.
  function __ssh_agent_usable
    test -S "$SSH_AUTH_SOCK"; or return 1
    timeout 3 ssh-add -l >/dev/null 2>&1
    set -l rc $status
    test $rc -eq 0 -o $rc -eq 1
  end

  if command -sq ssh-add; and not __ssh_agent_usable
    if command -sq keychain
      set -l keys (for k in id_rsa id_ed25519 id_sftp; test -f ~/.ssh/$k; and echo $k; end)
      keychain --eval $keys | source
    else
      # Start a plain agent and load the default keys (prompts in the terminal)
      ssh-agent -s | sed -nE 's/^([A-Z_]+)=([^;]*);.*/set -gx \1 \2/p' | source
      ssh-add
    end
  end
  functions -e __ssh_agent_usable
end

zoxide init fish | source
starship init fish | source
