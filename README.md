### Overview

A Go tool for rsync-ing local Mac directories to a remote server, run hourly via macOS launchd. Backup sources are configured in `server-sync.conf` using `source_path | dest_subdir` format. Changed files are preserved in `.rsync-history/<date>/` on the remote before being overwritten. Notifications are sent via ntfy.sh on success or failure.

### Setup

1. SSH into your remote server and create the sync destination directory with the correct ownership:
   ```bash
   ssh admin@192.168.1.216 "sudo mkdir -p /data/server-sync && sudo chown admin:admin /data/server-sync"
   ```
2. On your Mac, navigate to System Settings → Privacy & Security → Full Disk Access. Click +, then press Cmd+Shift+G and add each of these: the path from `which rsync`, `/bin/bash`, and `/bin/sh`.
3. Edit `server-sync.conf` to add source and destination pairs.
4. Run `cp .env.example .env` and set `NTFY_TOPIC` to a random UUID. Download the ntfy app and subscribe to that UUID.
5. Run `make publish`.

### Development
- `make build`: build the binary without deploying to launchd
- `make run`: build and run the binary without deploying to launchd 
- `make publish` - build the binary and publish to launchd 

### Notes
- Logs are written to `~/Library/Logs/server-sync.out.log` and `~/Library/Logs/server-sync.err.log`
- The code assumes the repo is cloned to `$HOME/Projects/` on your Mac
- There are probably other assumptions made in this code that are specific to my setup that will break if you try to run these, YMMV
