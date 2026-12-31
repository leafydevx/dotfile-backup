# dotfile-backup

Archives a short list of dotfiles into a timestamped `.tar.gz`. Edit the `files` array in `backup.sh` to match your setup.

```bash
./backup.sh            # writes to ~/dotfile-backups
./backup.sh /some/dir  # or pick a directory
```
