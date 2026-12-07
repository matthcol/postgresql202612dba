# PostgreSQL Administration

## Installation

## Services
- Windows
```sh
Get-Service -Name 'postgresql*'
Restart-Service -Name 'postgresql-x64-19'
```

- Linux
```sh
systemctl status|start|stop|restart|reload postgresql@18-main.service
```

- spécifique famille debian
```sh
pg_lsclusters
pg_ctlcluster start|stop|restart|reload 18-main
```

- docker
```sh
docker run --name dbpg -e POSTGRES_PASSWORD=mysecretpassword -p 5434:5432 -d postgres:17 
docker ps
```

## Réseau
```sh
# windows
netstat -aon | Select-String -Pattern 5432

# linux
netstat -plantu | grep LISTEN 
```

## CLI psql
```sh
psql  # user DB = user OS, host = localhost, port = 5432, dbname = user
psql -U postgres # host = localhost, port = 5432, dbname = user
psql -U postgres -d postgres -h localhost -p 5432
    \l   -- list of databases
    \d   -- list of tables-views-sequences
    \q
```
