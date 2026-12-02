# Task 6: Loki Monitoring

**Assessment:** Springer Capital DevOps Final Assessment  
**Test date:** 2 December 2026

## Overview

A local monitoring stack was configured using Docker Compose
to collect and examine NGINX application logs.

The monitoring pipeline is:

NGINX → Docker logs → Promtail → Loki → Grafana

## Components

- Grafana Loki 3.7.0: log storage and querying
- Grafana Promtail 3.6.11: Docker log collection
- Grafana 12.2.0: log visualization
- Docker Compose: container orchestration for monitoring

## Configuration Files

- `docker-compose.yaml`
- `loki-config.yaml`
- `promtail-config.yaml`

The original Alloy configuration was preserved.

## Starting the Monitoring Stack

From the repository root:

```bash
docker compose -f monitoring/docker-compose.yaml up -d
```

Check the services:

```bash
docker compose -f monitoring/docker-compose.yaml ps
```

Observed result: Loki, Promtail and Grafana were running.

## Loki Readiness

The readiness endpoint was verified over Docker's
internal network:

```bash
docker compose -f monitoring/docker-compose.yaml \
  exec grafana wget -qO- http://loki:3100/ready
```

Observed result:

```text
ready
```

## Grafana Configuration

Grafana URL:

`http://127.0.0.1:3001`

The Loki data source was configured using:

`http://loki:3100`

Observed result:

`Data source successfully connected.`

## Log Collection

Promtail uses Docker service discovery to collect logs
from the assessment NGINX containers.

The configured labels include:

- `service`
- `container`
- `job`
- `nomad_alloc_id` for Nomad-managed containers

Loki confirmed that the `nginx-app` service label exists.

## HTTP Error Test

A request was sent to a nonexistent NGINX webpage:

```bash
curl -s -o /dev/null \
  -w "HTTP status: %{http_code}\n" \
  http://127.0.0.1:20870/grafana-monitoring-test
```

Observed result:

```text
HTTP status: 404
```

The host port 20870 was assigned dynamically by Nomad
and may change after redeployment.

## LogQL Verification

In Grafana Explore, the following query was executed:

```logql
{service="nginx-app"} |= "grafana-monitoring-test"
```

Observed result:

- Two matching log entries displayed
- HTTP status 404 appeared in the log lines
- NGINX Docker container label was visible
- Nomad allocation ID label was visible

This confirmed that application logs were successfully
collected, stored and queried.

## Troubleshooting

### Unexpected host-port response

Requests to `127.0.0.1:3100` returned a Grafana login
redirect instead of Loki readiness information.

The response from `/api/health` identified Grafana
13.2.0, suggesting another application was answering
on that host address.

The exact host-port routing cause was not resolved.
Docker's internal service address `http://loki:3100`
worked correctly.

### Initial Loki readiness failure

Loki initially returned HTTP 503 from its readiness
endpoint.

A subsequent internal readiness check returned HTTP
200 with the body `ready`, without rebuilding the stack.

## Known Limitations

This setup is intended for local assessment testing.

- Loki authentication is disabled.
- The Docker socket is mounted for log discovery.
- Promtail is end-of-life; Grafana Alloy is the
  recommended collector for new production deployments.
- Monitoring services are not configured for production
  high availability.

## Screenshot Evidence

![NGINX logs displayed in Grafana Explore](../docs/screenshots/13-grafana-explore-logs.png)
