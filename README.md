# DevOps Intern Final Assessment

**Name:** Ofeghareno Aloysius Abuwa  
**Organization:** Springer Capital  
**Department:** DevOps  
**Assessment Update:** 1 December 2026  
**Status:** In Progress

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

## 5. Remaining Assessment Work

The following components are being updated and require
further implementation or verification:

- Linux system information and health-check scripts
- GitHub Actions CI/CD pipeline
- Automated Docker image testing and publishing to GHCR
- HashiCorp Nomad deployment
- Consul service health checks
- Grafana Loki and Promtail log monitoring
- Final documentation and testing
- Pull request review and release tagging

Older project files remain available for reference.
Their presence does not indicate that they have passed
the current assessment requirements.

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
