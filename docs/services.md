# Local development services

`compose.yaml` also defines the backing services from the tech stack, for local development. Start only what you need, by service or by group:

```
scripts/dev-compose up postgres redis   # individual services
scripts/dev-compose up db               # a group
scripts/dev-compose ps                  # what is running
scripts/dev-compose logs kafka          # follow a service's logs
scripts/dev-compose down                # stop everything, keep the data
scripts/dev-compose reset               # stop everything and delete the data
```

| Service | Group | Address (localhost only) | Dev login |
|---|---|---|---|
| PostgreSQL 17 | `db` | `localhost:5432` | `postgres` / `postgres` |
| Redis 8 | `db` | `localhost:6379` | none |
| MongoDB 8 | `db` | `localhost:27017` | `mongo` / `mongo` |
| ClickHouse | `db` | HTTP `localhost:8123`, native `localhost:9000` | `default` / `clickhouse` |
| Elasticsearch 9 | `search` | `http://localhost:9200` | none (security off) |
| Kibana 9 | `search` | `http://localhost:5601` | none |
| RabbitMQ 4 | `messaging` | AMQP `localhost:5672`, UI `http://localhost:15672` | `guest` / `guest` |
| Kafka (KRaft, single node) | `messaging` | `localhost:9092` | none |
| Keycloak | `auth` | `http://localhost:8080` | `admin` / `admin` |
| OpenTelemetry Collector | `observability` | OTLP gRPC `localhost:4317`, HTTP `localhost:4318` | none |
| Prometheus | `observability` | `http://localhost:9090` | none |

`all` starts every service. Ports are bound to 127.0.0.1, so the services and their dev passwords are not reachable from the network. They do not start on boot; run `up` again when you need them.
