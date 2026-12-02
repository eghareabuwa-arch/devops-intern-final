# DevOps Intern Final Assessment

[![DevOps Intern CI](https://github.com/eghareabuwa-arch/devops-intern-final/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/eghareabuwa-arch/devops-intern-final/actions/workflows/ci.yml)
**Name:** Ofeghareno Aloysius Abuwa  
**Organization:** Springer Capital  
**Department:** DevOps  
**Assessment Update:** 2 December 2026
**Status:** Technical implementation tested; final release pending

## Project Overview

This project demonstrates practical DevOps skills using Git,
GitHub, Linux, Docker, NGINX, GitHub Actions, HashiCorp Nomad,
and monitoring tools.

The original project was developed in August 2026.
This updated assessment extends the project with an NGINX
application, container security, automated health checks,
build identification, and deployment verification.

## 1. NGINX Web Application

The application is a static HTML webpage served by NGINX.

It displays:

- Intern name and organization
- Assessment date
- Git commit-based Build ID

The application listens on port 8080 and provides a
health-check endpoint at `/healthz`.

### Application Files

- `app/index.html` — Webpage content
- `app/nginx.conf` — NGINX configuration
- `app/Dockerfile` — Container build instructions

## 2. Docker Containerisation

The application uses a version-specific NGINX Alpine image.

Security and deployment features include:

- Non-root execution using the nginx user
- Port 8080
- HTTP health-check endpoint
- Git commit identifier inserted during the build
- Lightweight Docker image

### Build the Image

```bash
docker build -f app/Dockerfile \
  --build-arg BUILD_SHA="$(git rev-parse --short HEAD)" \
  -t nginx-assessment:dev .
```

### Run the Container

```bash
docker run -d \
  --name nginx-assessment-test \
  -p 8080:8080 \
  nginx-assessment:dev
```

If the test container already exists, stop and remove it
before creating another container with the same name.

### Test the Application

Open:

http://localhost:8080

Verify the health endpoint:

```bash
curl -i http://localhost:8080/healthz
```

Expected response:

```text
HTTP/1.1 200 OK

ok
```

### Verify the Non-Root User

```bash
docker exec nginx-assessment-test id
```

Observed result:

```text
uid=101(nginx) gid=101(nginx) groups=101(nginx)
```

Verify the configured container user:

```bash
docker inspect --format '{{.Config.User}}' nginx-assessment-test
```

Observed result:

```text
nginx
```

## 3. Local Docker Test Results

The following results were verified on 1 December 2026.

| Test              | Observed Result        | Status |
| ----------------- | ---------------------- | ------ |
| Docker build      | Completed successfully | Passed |
| Docker image size | 29.2 MB                | Passed |
| Image size limit  | Below 60 MB            | Passed |
| Container status  | Healthy                | Passed |
| Health endpoint   | HTTP 200 OK            | Passed |
| Application port  | 8080                   | Passed |
| Container user    | nginx (UID 101)        | Passed |
| Build identifier  | e6091fe                | Passed |

The Build ID identifies the Git commit supplied when the
NGINX Docker image was built.

## 4. Verification Screenshots

### Docker Image Size

![Docker Image Size](docs/screenshots/01-docker-image-size.png)

### Healthy Container

![Healthy NGINX Container](docs/screenshots/02-container-healthy.png)

### Health Endpoint

![NGINX Health Check](docs/screenshots/03-healthz-200.png)

### NGINX Webpage and Build ID

![NGINX Application](docs/screenshots/04-nginx-webpage-build-id.png)

### Non-Root User Verification

![Non-Root Container](docs/screenshots/05-nginx-nonroot.png)

## 5. Assessment Progress and Release Status

The December 2026 assessment extends the original
August 2026 DevOps project.

### Completed and Verified

- Linux system information and HTTP health-check scripts
- ShellCheck validation and executable Git permissions
- Non-root NGINX Docker container with health checks
- Docker image size below 60 MB
- GitHub Actions lint, build and test jobs
- Nomad job validation and successful local deployment
- Consul service registration and passing HTTP health checks
- Loki, Promtail and Grafana monitoring
- Successful retrieval of NGINX HTTP 404 logs in Grafana
- Screenshot evidence and technical documentation

### Pending Final Release

- Final README review and CI status badge
- Pull request self-review and merge into main
- GitHub Actions image publishing to GHCR
- Nomad deployment using the published GHCR image
- Verification of the main-branch CI pipeline
- Creation and verification of the v1.0.0 Git tag

### Current Verification

The latest tested feature-branch commit is 0dc925f.

GitHub Actions lint, build and test jobs passed
on the pull request. Image publishing was skipped
because the workflow publishes on pushes to main.

The local Nomad deployment was successful with
one healthy NGINX allocation. Consul reported a
passing health check.

The Grafana monitoring test successfully displayed
two HTTP 404 log entries from the NGINX application.

The final GHCR deployment and release have not
yet been completed.

Older project files remain available to preserve
the original implementation and Git history.

## 6. Repository

GitHub repository:

https://github.com/eghareabuwa-arch/devops-intern-final

Development branch:

`feature/nginx-assessment-2026`

## 7. Project History

The original assessment was developed in August 2026.

The December 2026 work builds upon the existing project
while maintaining its Git commit history.

New implementation changes and verification evidence are
recorded through additional commits.

## 8. Linux Scripting and Verification

Two shell scripts were developed and tested on
1 December 2026.

### System Information Script

File: `scripts/sysinfo.sh`

The script reports the current user, effective UID,
hostname, kernel release, date, disk usage, memory
usage, and Docker daemon status.

Run:

```bash
bash scripts/sysinfo.sh
```

Sample verified output:

```text
Current user: abuwa_ofeghareno
Effective User ID: 1000
Hostname: Abuwa
Kernel: 6.6.87.2-microsoft-standard-WSL2
Disk usage: 2%
Memory total: 7.6 GiB
Docker daemon is running
```

ShellCheck validation:

```bash
shellcheck scripts/sysinfo.sh
echo $?
```

Result: Exit code 0 (Passed).

![Linux System Information](docs/screenshots/06-linux-sysinfo.png)

### HTTP Health Check Script

File: `scripts/healthcheck.sh`

This script checks the application's `/healthz`
endpoint and verifies that HTTP 200 is returned.

Successful test:

```bash
bash scripts/healthcheck.sh
echo $?
```

Observed output:

```text
Checking application health at: http://localhost:8080/healthz
SUCCESS: Application returned HTTP 200
Exit code: 0
```

![Successful Health Check](docs/screenshots/07-healthcheck-success.png)

### Negative Health Check Test

The script was also tested against an unavailable
local port.

```bash
bash scripts/healthcheck.sh http://127.0.0.1:65534
echo $?
```

Observed result:

```text
ERROR: Unable to connect to http://127.0.0.1:65534/healthz
Exit code: 1
```

The non-zero exit code confirms that the script
correctly detects an unavailable application.

![Failed Health Check Test](docs/screenshots/08-healthcheck-failure.png)

### ShellCheck and Git Permissions

Both scripts passed ShellCheck with exit code 0.

Both scripts have executable permissions recorded
in Git as file mode 100755.

### Linux Scripting Test Summary

| Test                              | Result |
| --------------------------------- | ------ |
| System information reporting      | Passed |
| Successful HTTP health check      | Passed |
| Unavailable application detection | Passed |
| ShellCheck validation             | Passed |
| Git executable permissions        | Passed |

## Task 5: Nomad Orchestration

**Test date:** 1 December 2026

The NGINX application was deployed locally using HashiCorp
Nomad 2.0.5 and Consul 1.21.5.

### Deployment configuration

- Job type: service
- Docker driver: enabled
- Task instances: 1
- CPU allocation: 100 MHz
- Memory allocation: 64 MB
- Container port: 8080
- Health endpoint: /healthz
- Consul health-check interval: 10 seconds
- Rolling deployment: max_parallel = 1
- Automatic rollback: enabled
- Restart and reschedule policies: configured

### Verification results

`nomad job validate nomad/nginx-app.nomad.hcl`
Result: Job validation successful.

`nomad job plan nomad/nginx-app.nomad.hcl`
Result: All tasks successfully allocated.

Local test image: nginx-assessment:dev

`nomad job status nginx-app`
Result: Running, 1/1 healthy, 0 failed.

`consul catalog services`
Result: nginx-app registered.

Consul health check:
Result: nginx-http-health = passing.

`curl -i http://127.0.0.1:20870/healthz`
Result: HTTP/1.1 200 OK, body "ok".

The application webpage also opened successfully
through Nomad's dynamically allocated port.

### Evidence

![Nomad healthy deployment](docs/screenshots/10-nomad-healthy.png)

![Consul passing health check](docs/screenshots/11-consul-health.png)

![NGINX webpage through Nomad](docs/screenshots/12-nomad-nginx-webpage.png)

### Final GHCR Deployment Verification

The application was successfully deployed using the image published
to GitHub Container Registry.

- Nomad deployment: successful
- Running allocation: d18451c2
- Healthy allocations: 1/1
- Container port: 8080
- Dynamic host port: 22464
- HTTP health check: 200 OK
- Consul health check: passing
- Container restarts: 0

![Successful GHCR Nomad deployment](docs/screenshots/14-nomad-ghcr-deployment.png)

### Limitation

This deployment test used the locally built Docker image.
The final deployment using the GHCR-published image remains
pending until the GitHub Actions publish workflow completes.

## Task 6: Loki Monitoring

**Test date:** 2 December 2026

A local log-monitoring stack was deployed using Docker
Compose, Loki 3.7.0, Promtail 3.6.11 and Grafana 12.2.0.

### Monitoring Architecture

NGINX → Docker Logs → Promtail → Loki → Grafana

### Starting the Monitoring Stack

From the repository root:

```bash
docker compose -f monitoring/docker-compose.yaml up -d
docker compose -f monitoring/docker-compose.yaml ps
```

### Verification Results

- Loki readiness: HTTP 200, `ready`
- Grafana data source: Successfully connected
- Docker log collection: Working
- Service label: `nginx-app`
- Test request: HTTP 404
- Grafana Explore: Two matching NGINX error logs
- Nomad allocation ID: Available as a log label

### LogQL Query

```logql
{service="nginx-app"} |= "grafana-monitoring-test"
```

### Evidence

![NGINX monitoring logs](docs/screenshots/13-grafana-explore-logs.png)

### Documentation

See [Loki Monitoring Setup](monitoring/loki_setup.md)
for configuration, testing, troubleshooting and limitations.

**Note:** Promtail is end-of-life and is included to meet
the assessment requirements. Grafana Alloy is recommended
for future production implementations.

## Task 4: GitHub Actions CI/CD Pipeline

The project uses GitHub Actions to automate linting,
building, testing and publishing the NGINX Docker image.

Workflow file:

`.github/workflows/ci.yml`

### Pipeline Stages

1. **Lint:** Checks the Bash scripts using ShellCheck
   and the NGINX Dockerfile using Hadolint.

2. **Build:** Builds the NGINX Docker image and passes
   the Git commit SHA as the build identifier.

3. **Test:** Starts the NGINX container and runs the
   automated HTTP health-check script.

4. **Publish:** On a push to `main`, publishes the image
   to GitHub Container Registry (GHCR), using the Git
   commit SHA and `latest` as image tags.

### Pull Request Verification

On 2 December 2026, GitHub Actions successfully
completed the lint, build and test jobs for commit
`0dc925f`.

The publish job was skipped because the workflow
publishes only on pushes to `main`.

### Container Registry

The intended GHCR image is:

`ghcr.io/eghareabuwa-arch/devops-intern-final`

Publishing and deployment of this registry image
will be verified after merging the pull request.

### CI Evidence

![GitHub Actions CI checks](docs/screenshots/09-github-actions-pr.png)

## System Architecture

The project follows a DevOps workflow from source control
through automated testing, container publishing, deployment
and application monitoring.

```text
Developer
    |
    v
GitHub Repository
    |
    v
GitHub Actions CI/CD
    |
    +--> ShellCheck and Hadolint
    |
    +--> Docker Build
    |
    +--> NGINX Health Test
    |
    v
GitHub Container Registry (GHCR)
    |
    v
HashiCorp Nomad
    |
    v
NGINX Docker Container
    |
    +----> Consul Service Registration
    |          |
    |          v
    |     HTTP /healthz
    |
    v
Docker Application Logs
    |
    v
Promtail
    |
    v
Grafana Loki
    |
    v
Grafana Explore
```

GHCR publishing occurs after a successful push to main.

The initial Nomad deployment was verified using a locally
built Docker image. Deployment using the GHCR image remains
part of the final release verification.

## Quick Start

### Prerequisites

- Git
- Docker Engine and Docker Compose
- Bash

Nomad and Consul are additionally required for the
orchestration demonstration.

The following commands are intended for a fresh local
environment. The Nomad deployment procedure is documented
separately in Task 5.

### Local Setup

From a terminal:

```bash
# 1. Clone the repository
git clone https://github.com/eghareabuwa-arch/devops-intern-final.git

# 2. Enter the project
cd devops-intern-final

# 3. Build the NGINX image
docker build --build-arg BUILD_SHA="$(git rev-parse --short HEAD)" -t nginx-assessment:dev -f app/Dockerfile .

# 4. Start the NGINX container
docker run -d --name nginx-assessment-test -p 8080:8080 nginx-assessment:dev

# 5. Test the health endpoint
./scripts/healthcheck.sh

# 6. Start the monitoring services
docker compose -f monitoring/docker-compose.yaml up -d

# 7. Check the monitoring containers
docker compose -f monitoring/docker-compose.yaml ps

# 8. Verify Grafana
curl -s http://127.0.0.1:3001/api/health

# 9. Generate an HTTP 404 log
curl -s -o /dev/null -w "%{http_code}\n" http://127.0.0.1:8080/grafana-monitoring-test
```

### Local Access

- NGINX application: http://127.0.0.1:8080
- NGINX health endpoint: http://127.0.0.1:8080/healthz
- Grafana: http://127.0.0.1:3001

Grafana's Loki data source uses the internal address
`http://loki:3100`.

The monitoring stack is intended for local testing.

## Troubleshooting

The following issues were encountered during the assessment.

### 1. Git Detected Windows Line Endings

**Problem:** Git reported trailing whitespace and `^M`
characters in files created using VS Code on Windows.

**Cause:** Some configuration files used Windows CRLF
line endings instead of Unix LF line endings.

**Resolution:** Converted the affected files to LF:

```bash
sed -i 's/\r$//' nomad/nginx-app.nomad.hcl
```

The corrected files were staged again and verified
with `git diff --cached --check`.

### 2. Consul Was Not Initially Available

**Problem:** The `consul` command was not found, and
the original HashiCorp package-signing key was outdated.

**Resolution:** Downloaded and verified the new HashiCorp
signing key, updated the Ubuntu package repository and
installed Consul 1.21.5.

The local Consul agent was started and verified with:

```bash
consul members
consul catalog services
```

Consul successfully registered the Nomad services and
the NGINX application.

### 3. Unexpected Loki Host-Port Response

**Problem:** Accessing `http://127.0.0.1:3100/ready`
returned an HTTP 302 redirect to a Grafana login page.

**Investigation:** The host endpoint `/api/health`
identified Grafana 13.2.0 rather than Loki.

**Workaround:** Used Docker's internal network address:

```text
http://loki:3100
```

Loki subsequently returned HTTP 200 and `ready`
from inside the Docker network.

The precise cause of the host-port routing conflict
remains unresolved.

### 4. Loki Initially Returned HTTP 503

**Problem:** Loki initially returned HTTP 503 to its
internal readiness check.

**Resolution:** Examined Loki's startup logs and
retested the readiness endpoint.

The subsequent response was HTTP 200 with `ready`.
No container or volume deletion was required.

## Known Limitations

- Nomad and Consul were tested using local development
  agents rather than a production cluster.
- The initial successful Nomad deployment used the
  locally built image `nginx-assessment:dev`.
- GHCR image publishing and deployment require final
  verification after merging the pull request.
- Loki authentication is disabled for local testing.
- Promtail requires access to the Docker socket, which
  carries significant security privileges.
- Promtail is end-of-life and is used to satisfy the
  assessment requirements. Grafana Alloy is recommended
  for future production deployments.
- The monitoring stack does not provide production
  high availability.
- Nomad assigns dynamic application ports, so the
  host port may change after redeployment.
