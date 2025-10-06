# Cardano Stack - Helm

Deploy cardano (prepod) with Mithril fast bootstrap, cardano-db-sync, an optional relay with HPA, and an optional in-cluster PostgreSQL for development.

## What gets installed

- `cardano-postgres`: PostgreSQL 15 StatefulSet + Secret with demo creds
- `cardano-dbstack`: one Pod with two containers
  - `cardano-node`: runs on the `preprod` network, fast-bootstraps via Mithril on first run
  - `cardano-db-sync`: reads the node via local UNIX socket and writes to PostgreSQL
- `cardano-relay`: separate node you can scale independenty
- `cardano-relay-hpa`: HorizontalPodAutoscaler targeting CPU for the relay

## Prequisites

- Kubernetes 1.23+
- `kubectl` and `helm` installed
- A default StorageClass for PVCs
- `metrics-server` installed in Kubernetes cluster for HPA

## Quick start

```bash
helm install cardano cardano-stack \
  -n cardano --create-namespace \
  -f override_values.yaml
```

Verify deployment

```bash
# Watch node fast bootstrap / sync

kubectl -n cardano logs sts/cardano-dbstack -c cardano-node -f

# Watch db-sync migrations and ingest

kubectl -n cardano logs sts/cardano-dbstack -c cardano-db-sync -f

# PostgreSQL (if enabled)

kubectl -n cardano port-forward svc/cardano-postgres 5432:5432
PGPASSWORD=change-me-please psql -h 127.0.0.1 -U cexplorer -d cexplorer -c "select now();"
```
