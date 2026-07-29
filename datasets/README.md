## DVD Rental
### Источник
https://neon.com/postgresql/getting-started/load-postgresql-sample-database 

## Импорт базы данных в PostgreSQL
```bash
docker exec -i postgresql-practice  pg_restore -U analyst -d dvdrental < /path/to/dvdrental.tar'
```
postgresql-practice  - наименование контейнера
analyst - имя пользователя 
dvdrental - названеи БД
/path/to/dvdrental.tar - путь к архиву с резервной копией базы данных на вашем компьютере. Замените на фактический путь к файлу.