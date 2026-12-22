
output "network_names" {
  description = "Created Docker network names"

  value = {
    for environment, network in docker_network.project_network :
    environment => network.name
  }
}

output "network_ids" {
  description = "Created Docker network IDs"

  value = {
    for environment, network in docker_network.project_network :
    environment => network.id
  }
}



output "volume_names" {
  description = "Created Docker volumes"
  value = {
    for environment, volume in docker_volume.project_volume :
    environment => volume.name
  }
}

output "volume_mountpoints" {
  description = "Docker volume mountpoints"
  value = {
    for environment, volume in docker_volume.project_volume :
    environment => volume.mountpoint
  }
}