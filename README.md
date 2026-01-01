# Script for backing up photos on Android phones

Prerequisites:

* Install Termux or similar app on your Android phone.
* Remote storage (e.g. NAS) where the photos are copied to.
* Copy backup-ph.sh script to NAS (later you will copy it from NAS to your phone).

## Phone config

Open Termux.

Add these lines in .ssh/config

```config
Host nas
  Hostname <IP_ADDR of NAS>
  User <USERNAME of NAS>
```

Type `ssh-copy-id nas` to copy public key to NAS.

Copy backup-ph.sh script to here (phone) from NAS. `scp nas:backup-ph.sh .`

## Script config

Adjust the following variables in the script accordingly:
OWNER: Name of the phone owner. This allows multiple users to backup their contents to the same server.
SERVER: ssh alias of the backup server
DIR: Path to the backup folder
PORT: ssh port

## To backup the photos

The script is designed to be run once a month.

1. Open Termux.
2. Type `./backup-ph.sh` to start the backup.
