target "default" {
  name = "python27-alpine${replace(alpine_version, ".", "-")}"
  dockerfile = "./Dockerfile"
  context = "."
  matrix = {
    alpine_version = ["3.22", "3.23", "3.24"]
  }
  args = {
    ALPINE_VERSION = alpine_version
  }
  tags = [
    "docker.io/4teamwork/python:2.7-alpine${alpine_version}",
    equal(alpine_version, "3.24") ? "docker.io/4teamwork/python:latest" : "",
  ]
  platforms = [
    "linux/amd64",
    "linux/arm64"
  ]
}
