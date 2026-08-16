job "hello-devops" {
  datacenters = ["dc1"]
  type        = "service"

  group "hello-group" {
    count = 1

    task "hello-task" {
      driver = "docker"

      config {
        image = "docker.io/abuwa4real/devops-intern-final:latest"

        entrypoint = ["/bin/sh", "-c"]

        args = [
          "python /app/hello.py; while true; do sleep 3600; done"
        ]
      }

      resources {
        cpu    = 100
        memory = 64
      }
    }
  }
}
