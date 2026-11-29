target "docker-metadata-action" {}

variable "VERSION_POSTGRES" {
  // renovate: datasource=repology depName=alpine_3_24/postgresql18-client versioning=loose
  default = "18.7-r0"
}

variable "VERSION_MONGO" {
  // renovate: datasource=repology depName=alpine_3_24/mongodb-tools versioning=loose
  default = "100.14.1-r5"
}

variable "VERSION_AGE" {
  // renovate: datasource=repology depName=alpine_3_24/age versioning=loose
  default = "1.3.2-r1"
}

group "default" {
  targets = ["image-local"]
}

target "image" {
  inherits = ["docker-metadata-action"]
  args = {
    VERSION_POSTGRES = "${VERSION_POSTGRES}"
    VERSION_MONGO = "${VERSION_MONGO}"
    VERSION_AGE = "${VERSION_AGE}"
  }
  labels = {
    "org.opencontainers.image.source" = "https://github.com/first-it-consulting/containers"
  }
}

target "image-local" {
  inherits = ["image"]
  output = ["type=docker"]
}

target "image-all" {
  inherits = ["image"]
  platforms = [
    "linux/amd64",
    "linux/arm64"
  ]
}
