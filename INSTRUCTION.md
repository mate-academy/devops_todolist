# Docker Image

Docker Hub Repository:
https://hub.docker.com/repository/docker/andriikagaml/todoapp/general

## Build

docker build -t todoapp:1.0.0 .

## Run

docker run -d -p 8080:8080 --name todoapp andriikagaml/todoapp:1.0.0

## Application

http://localhost:8080/