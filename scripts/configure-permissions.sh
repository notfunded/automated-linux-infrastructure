
#!/bin/bash 
set -euo pipefail 
echo "Configuring engineering directory..." 
sudo mkdir -p /srv/engineering 
sudo chown root:engineering /srv/engineering
sudo chmod 2770 /srv/engineering

echo "Configuration complete."

ls -ld /srv/engineering
