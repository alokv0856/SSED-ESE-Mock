resource "docker_network" "taskflow_net" {
  name   = "taskflow-tf-net"
  driver = "bridge"

  labels {
    label = "project"
    value = "taskflow"
  }

  labels {
    label = "managed_by"
    value = "terraform"
  }
}

resource "docker_container" "postgres" {
  name    = "taskflow-tf-postgres"
  image   = "postgres:16-alpine"
  restart = "unless-stopped"

  env = [
    "POSTGRES_DB=${var.db_name}",
    "POSTGRES_USER=${var.db_user}",
    "POSTGRES_PASSWORD=${var.db_password}",
  ]

  networks_advanced {
    name    = docker_network.taskflow_net.name
    aliases = ["postgres"]
  }

  labels {
    label = "project"
    value = "taskflow"
  }

  labels {
    label = "environment"
    value = var.environment
  }
}

resource "docker_container" "redis" {
  name    = "taskflow-tf-redis"
  image   = "redis:7-alpine"
  restart = "unless-stopped"

  networks_advanced {
    name    = docker_network.taskflow_net.name
    aliases = ["redis"]
  }

  labels {
    label = "project"
    value = "taskflow"
  }

  labels {
    label = "environment"
    value = var.environment
  }
}

resource "docker_container" "backend" {
  name    = "taskflow-tf-backend"
  image   = var.backend_image
  restart = "unless-stopped"

  env = [
    "PORT=3000",
    "DATABASE_URL=postgresql://${var.db_user}:${var.db_password}@postgres:5432/${var.db_name}",
    "REDIS_URL=redis://redis:6379",
    "JWT_SECRET=${var.jwt_secret}",
  ]

  networks_advanced {
    name    = docker_network.taskflow_net.name
    aliases = ["backend"]
  }

  depends_on = [
    docker_container.postgres,
    docker_container.redis,
  ]

  labels {
    label = "project"
    value = "taskflow"
  }

  labels {
    label = "environment"
    value = var.environment
  }
}

resource "docker_container" "frontend" {
  name    = "taskflow-tf-frontend"
  image   = var.frontend_image
  restart = "unless-stopped"

  ports {
    internal = 80
    external = var.frontend_host_port
  }

  networks_advanced {
    name    = docker_network.taskflow_net.name
    aliases = ["frontend"]
  }

  depends_on = [docker_container.backend]

  labels {
    label = "project"
    value = "taskflow"
  }

  labels {
    label = "environment"
    value = var.environment
  }
}
