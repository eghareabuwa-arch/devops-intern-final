# DevOps Intern Final Assessment
[![DevOps Intern CI](https://github.com/eghareabuwa-arch/devops-intern-final/actions/workflows/ci.yml/badge.svg)](https://github.com/eghareabuwa-arch/devops-intern-final/actions/workflows/ci.yml)

Name: Abuwa Ofeghareno Aloysius

Date: 13 August 2026

## Project Description

This project demonstrates a basic DevOps workflow using Linux, Git, GitHub, Docker, CI/CD, Nomad, and Grafana Loki.

## Hello Application

The Python application prints:

Hello, DevOps!

Run it with:

python3 hello.py

## Docker

The Python application is containerized using Docker.

### Build the Docker Image

```bash
docker build -t devops-intern-final .

## Nomad Deployment

The Dockerized application is deployed using HashiCorp Nomad.

The Nomad job file is located at:

```text
nomad/hello.nomad

## Monitoring with Grafana Loki

This project uses Grafana Loki for centralized log storage and Grafana Alloy for collecting Docker container logs.

### Start Loki

```bash
docker network create monitoring

docker run -d \
  --name loki \
  --network monitoring \
  -p 3100:3100 \
  grafana/loki:3.7.0 \
  -config.file=/etc/loki/local-config.yaml
