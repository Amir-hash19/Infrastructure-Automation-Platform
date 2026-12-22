terraform {
  required_version = ">= 1.5.0"

  required_providers {
    docker = {
      source  = "registry.opentofu.org/kreuzwerker/docker"
      version = "4.7.0"
    }
  }
}






resource "docker_network" "project_network" {
  for_each = var.environments

  name   = "${var.project_name}-${each.key}-network"
  driver = var.network_driver

  labels {
    label = "project"
    value = var.project_name
  }

  labels {
    label = "environment"
    value = each.key
  }

  labels {
    label = "managed_by"
    value = "terraform"
  }
}



resource "docker_volume" "project_volume" {
  for_each = var.environments

  name = "${var.project_name}-${each.key}-volume"

  labels {
    label = "project"
    value = var.project_name
  }

  labels {
    label = "environment"
    value = each.key
  }

  labels {
    label = "managed_by"
    value = "terraform"
  }
}