# devbox-ansible

## New machine

```
wget -qO- https://raw.githubusercontent.com/RaitP1/devbox-ansible/main/bootstrap.sh | bash
```

Paste the access token when asked.

## Usage

```
make run
make dry-run
```

## Vault setup (for starting over)

Only needed if the `devbox` vault doesn't exist. Paste each block separately.

1. Create the vault and SSH key, then add the printed public key at https://github.com/settings/ssh/new
   ```
   pass-cli login
   pass-cli vault create --name devbox
   pass-cli item create ssh-key generate --vault-name devbox --title "devbox ssh key"
   pass-cli item view --vault-name devbox --item-title "devbox ssh key" --field public_key
   ```
2. Save a GitHub token
   ```
   printf 'Create a GitHub token: https://github.com/settings/tokens/new?description=devbox&scopes=repo,read:org\n' && read -rsp "Paste the token here and press Enter (input is hidden): " T && echo && if [ -n "$T" ]; then pass-cli item create login --vault-name devbox --title "github token" --password "$T"; else echo "Nothing pasted, nothing saved"; fi; unset T
   ```
3. Save a Tailscale auth key (reusable, so every rebuild can join)
   ```
   printf 'Create a reusable auth key: https://login.tailscale.com/admin/settings/keys\n' && read -rsp "Paste the key here and press Enter (input is hidden): " T && echo && if [ -n "$T" ]; then pass-cli item create login --vault-name devbox --title "tailscale auth key" --password "$T"; else echo "Nothing pasted, nothing saved"; fi; unset T
   ```
4. Create the access token (saved automatically to your Personal vault as "devbox access token")
   ```
   PAT=$(pass-cli personal-access-token create --name devbox --expiration 1y --output json | grep -o 'pst_[^"]*') && \
   pass-cli personal-access-token access grant --personal-access-token-name devbox --vault-name devbox && \
   pass-cli item create login --vault-name Personal --title "devbox access token" --password "$PAT" && \
   pass-cli logout; unset PAT
   ```
5. Follow "New machine" above

## Connect from the Mac

1. Install Tailscale on the Mac and log in to the same tailnet.
2. In the Tailscale admin console, disable key expiry for the devbox.
3. On the devbox, run `t3 pair` and open the link in the T3 Code desktop app.
