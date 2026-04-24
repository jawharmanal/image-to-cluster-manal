packer {
  required_plugins {
    docker = {
      source  = "github.com/hashicorp/docker"
      version = ">= 1.0.0"
    }
  }
}

source "docker" "nginx" {
  image  = "nginx:alpine"
  commit = true
}

build {
  sources = ["source.docker.nginx"]

  provisioner "file" {
    source      = "www/index.html"
    destination = "/usr/share/nginx/html/index.html"
  }

  provisioner "shell" {
    inline = [
      "echo 'Build OK - Maison SVG' > /tmp/build.txt"
    ]
  }

  post-processor "docker-tag" {
    repository = "mon-nginx-maison"
    tags       = ["latest"]
  }
}