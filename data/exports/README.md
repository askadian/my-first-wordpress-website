# data/exports

This directory stores database exports and content snapshots.

## Export a local database
```bash
docker compose -f ../website/docker-compose.yml exec db \
  mysqldump -u wordpress -pwordpress wordpress > exports/wordpress-$(date +%Y%m%d).sql
```

## Restore an export to local MySQL
```bash
docker compose -f ../website/docker-compose.yml exec -T db \
  mysql -u wordpress -pwordpress wordpress < exports/wordpress-YYYYMMDD.sql
```
