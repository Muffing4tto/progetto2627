#!/bin/bash
export US_ROOTF="/run/media/samuele/Extreme SSD/5BIN/TPSIT/UniServerZ"
export PHP_CLI_SERVER_WORKERS=4
sudo mariadb -u root -p & \
php -S 127.0.0.1:8080  & \
xdg-open http://localhost:8080/
