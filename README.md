# scpwifi

Interactive Wi-Fi menu for a Linux machine that uses NetworkManager. It can connect to a network, switch between station and access-point mode, and show host network information.

## Run

From this project directory:

```bash
./src/scpwifi
```

The menu needs an interactive terminal. Up/Down moves the highlight. Enter confirms.

## Dependencies

- bash 4 or newer
- NetworkManager (`nmcli`)
- `iw`
- iproute2 (`ip`)
- `sudo` when the current user cannot change NetworkManager settings

## Check

```bash
bash -n src/scpwifi
```

Do not test a Wi-Fi switch over an SSH session that is using Wi-Fi. That session drops.

## Release

A release can start in either of two ways. Pushing a `v*` tag builds `scpwifi_<version>_all.deb` and uploads it to Cloudsmith. The Actions page can also run Publish by hand: choose the branch or commit, enter a version such as `1.0.0`, and choose `upload` or `build-only`. A push to `main` does not publish. The first release is `1.0.0`. Each later release needs a new version, because Cloudsmith rejects a repeated package version.

The package name is `scpwifi`. It installs the command to `/usr/bin/scpwifi`. After the Cloudsmith repository exists, copy the apt setup from that repository's install instructions. Set `YOUR_ORG` and `YOUR_REPO` in `.github/workflows/publish.yml` before the first upload. Add one repository Actions secret, `CLOUDSMITH_API_KEY`.
