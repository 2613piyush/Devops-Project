terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

variable "web_port" {
  description = "Host port for the website"
  type        = number
  default     = 8090
}

variable "nagios_port" {
  description = "Host port for the Nagios web interface"
  type        = number
  default     = 8082
}

resource "docker_network" "devops_net" {
  name = "devops-net"
}

resource "docker_image" "nginx" {
  name = "nginx:latest"
}

resource "docker_image" "nagios" {
  name = "jasonrivers/nagios:latest"
}

resource "docker_container" "website" {
  restart = "unless-stopped"
  name    = "website"
  image   = docker_image.nginx.image_id
  ports {
    internal = 80
    external = var.web_port
  }
  networks_advanced {
    name = docker_network.devops_net.name
  }
}

resource "docker_container" "nagios" {
  name  = "nagios"
  image = docker_image.nagios.image_id
  ports {
    internal = 80
    external = var.nagios_port
  }
  networks_advanced {
    name = docker_network.devops_net.name
  }
  depends_on = [docker_container.website]
}

output "website_url" {
  value = "http://localhost:${var.web_port}"
}

output "nagios_url" {
  value = "http://localhost:${var.nagios_port}/nagios"
}
