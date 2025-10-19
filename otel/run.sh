#!/usr/bin/env bash
set -e

print() {
	echo -e "\033[1;34m$1\033[0m"
}

print "Initializing Loki and Tempo data directories..."
mkdir -p ./loki/data/{chunks,index,boltdb-cache,boltdb-shipper-compactor,rules,rules-temp,wal}
mkdir -p ./tempo/data/

sudo chmod -R 777 ./loki/data
sudo chmod -R 777 ./tempo/data

print "Running OTEL stack..."
print "Check logs via 'docker compose logs -f'"
docker compose up --build -d
