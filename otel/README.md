# OTEL stack

Otel Collector (4317/4318 port) receives data and forwards it to:

- Tempo
- Loki
- Prometheus

The Grafana instance (3000 port) is preconfigured to visualize data from these sources.

## Usage

### Run everything

```bash
run.sh
```

### See Logs

```bash
docker compose logs -f
docker compose logs -f --tail=100 otelcol # only specific logs
```

### Stop everything

```bash
docker compose down
docker compose down -v # also removes volumes (full reset)
```

### Notes

Make sure to keep \*/data/ dirs 777 permissioned to avoid permission issues.
