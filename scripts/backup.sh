#!/bin/bash
# Copia de seguridad de Nextcloud: mantenimiento on, BD, datos, config, mantenimiento off
sudo -u www-data php /var/www/nextcloud/occ maintenance:mode --on
mkdir -p /backup
mysqldump --single-transaction nextcloud > /backup/nextcloud-db-$(date +%F).sql
tar -czf /backup/nextcloud-data-$(date +%F).tar.gz -C /var nextcloud-data
tar -czf /backup/nextcloud-config-$(date +%F).tar.gz -C /var/www/nextcloud config
sudo -u www-data php /var/www/nextcloud/occ maintenance:mode --off
