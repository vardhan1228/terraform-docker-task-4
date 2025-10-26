

# Create a Docker Image (pull from Docker Hub)
resource "docker_image" "nginx_image" {
  name         = "nginx:latest"
  keep_locally = false
}

# Create a Docker Container
resource "docker_container" "nginx_container" {
  name  = "terraform-nginx"
  image = docker_image.nginx_image.name
  ports {
    internal = 80
    external = 8080
  }
}
