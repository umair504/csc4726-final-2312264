# CSC 4726 – System and Network Administration
## Final Project: Mini Office Server

### Student Information
- Name: Umair Ahtesham
- Registration Number: 2312264
- Section: C
- N: 264

## Project Overview
This project creates a Mini Office Server using Ubuntu. It provides separate shared folders for the Sales and HR teams, manages user permissions, creates compressed backups, and schedules automatic nightly backups using cron.

## 1. Setup Script – setup.sh
The setup script creates the Sales and HR groups, their users, and the shared team folders. It also configures folder ownership and permissions so that only the appropriate team members can access their shared folder.

Run the script:
sudo ./setup.sh 264

## 2. Backup Script – backup.sh
The backup script creates a compressed .tar.gz archive of the selected team's folder and saves it in /srv/backups.

Create a Sales backup:
sudo ./backup.sh sales264

Create an HR backup:
sudo ./backup.sh hr264

The backup filename includes the team name and current date.

## 3. Automatic Backups – Cron
The following cron jobs run every night at 2:30 AM:

30 2 * * * /home/umair/csc4726-final-2312264/backup.sh sales264
30 2 * * * /home/umair/csc4726-final-2312264/backup.sh hr264

The first job backs up the Sales folder, and the second job backs up the HR folder. Both jobs run daily at 2:30 AM.

## 4. Backup Strategy – 3-2-1 Rule
The 3-2-1 backup rule recommends keeping three copies of important data: the original and two backups. These copies should be stored on two different types of storage media, with at least one copy kept off-site. This helps protect data against hardware failure, accidental deletion, and other disasters.

## Project Structure
- setup.sh – Creates users, groups, and shared folders.
- backup.sh – Creates compressed team backups.
- crontab.txt – Contains the scheduled cron jobs.
- proof/ – Contains evidence of setup, access permissions, backup, cron configuration, and restoration.
