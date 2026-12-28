_key="$HOME/.ssh/id_ed25519_personal"
[ -f "$_key" ] || { unset _key; return; }

# No agent from the desktop session: share one agent across shells via a
# fixed socket, starting it only if nothing is listening there yet
if [ -z "$SSH_AUTH_SOCK" ]; then
    export SSH_AUTH_SOCK="${XDG_RUNTIME_DIR:-$HOME/.ssh}/ssh-agent.socket"
    ssh-add -l > /dev/null 2>&1
    if [ $? -eq 2 ]; then
        rm -f "$SSH_AUTH_SOCK"
        ssh-agent -a "$SSH_AUTH_SOCK" > /dev/null
    fi
fi
ssh-add "$_key" > /dev/null 2>&1

unset _key
