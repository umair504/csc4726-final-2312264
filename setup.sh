#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: sudo ./setup.sh N"
    exit 1
fi

N="$1"

groupadd -f "sales$N"
groupadd -f "hr$N"

id "ali$N" &>/dev/null || useradd -m "ali$N"
usermod -aG "sales$N" "ali$N"

id "sara$N" &>/dev/null || useradd -m "sara$N"
usermod -aG "sales$N" "sara$N"

id "omar$N" &>/dev/null || useradd -m "omar$N"
usermod -aG "hr$N" "omar$N"

id "zara$N" &>/dev/null || useradd -m "zara$N"
usermod -aG "hr$N" "zara$N"


mkdir -p "/srv/sales$N" "/srv/hr$N"

chown root:"sales$N" "/srv/sales$N"
chmod 2770 "/srv/sales$N"

chown root:"hr$N" "/srv/hr$N"
chmod 2770 "/srv/hr$N"

mkdir -p /srv/backups
chown root:root /srv/backups
chmod 700 /srv/backups

echo "Setup completed successfully for N=$N"
