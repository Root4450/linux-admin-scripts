# Linux Admin Scripts

Small Bash tools for everyday server administration.

- `backup.sh SOURCE DEST [KEEP]`: compressed, verified backup; keeps the newest KEEP archives (default 7).
- `monitor.sh [DISK%] [RAM%]`: logs disk, RAM and load; exits with code 2 above a limit.

## Schedule with cron

    0 2 * * *    /path/to/backup.sh /home/user/docs /mnt/backups
    */15 * * * * /path/to/monitor.sh >> $HOME/monitor.log

Requires Linux with Bash, GNU tar and procps.
