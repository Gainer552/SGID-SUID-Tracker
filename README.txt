SUID/SGID Tracker

Overview
This is a small Bash utility that scans a filesystem for files with the
SUID (set user ID) or SGID (set group ID) permission bits set. Such files
can be security-sensitive, since they allow programs to run with elevated
privileges. The script lists each file along with:

- Whether it is SUID and/or SGID.
- The file owner.
- The package it belongs to (if detectable).
- The file path.
- A heuristic "purpose" guess based on name and description.

Usage
1. Save the script as suid-sgid_tracker.sh and make it executable: chmod +x suid-sgid_tracker.sh
2. Run it with root privileges for a full scan: sudo ./suid-sgid_tracker.sh
   You can also provide a starting directory to limit scope: sudo ./suid-sgid_tracker.sh /usr
3. Output is tab-separated and suitable for piping to other tools or
   importing into a spreadsheet.

Example Output
SUID    SGID    OWNER   PACKAGE  PATH                        PURPOSE
YES     -       root    util-linux   /bin/mount              Mount/unmount ops
YES     -       root    passwd       /usr/bin/passwd         Account/password management

Notes
- Requires standard Unix utilities: find, stat, file, dpkg-query or rpm (optional).
- Run with sudo/root to ensure full visibility across the filesystem.
- The "purpose" column is heuristic and should not be relied upon as authoritative.

Legal Disclaimer
This script is provided "as is", without warranty of any kind, express or
implied. The authors and distributors of this script assume no liability
for any damages, data loss, system instability, or security issues arising
from its use. Use of this script is at your own risk. It is intended solely
for educational, defensive security, and administrative purposes. Do not use
this script to access or modify systems without proper authorization.

Always review findings manually before making any changes to system files
or permissions.
