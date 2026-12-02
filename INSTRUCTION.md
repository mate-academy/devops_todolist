# ToDo App

## Docker Hub

https://hub.docker.com/r/ilnech/todoapp

## Requirements

- Docker installed and running

## Build the Docker image

```bash
docker build -t todoapp:1.0.0 .
```

## Run the container

```bash
docker run -d --name todoapp -p 8080:8080 todoapp:1.0.0
```

## Run the image from Docker Hub

```bash
docker pull ilnech/todoapp:1.0.0
docker run -d --name todoapp -p 8080:8080 ilnech/todoapp:1.0.0
```

## Access the application

Open your browser and navigate to:

- Application: http://localhost:8080/
- API: http://localhost:8080/api/

## Stop the container

```bash
docker stop todoapp
```

## Remove the container

```bash
docker rm todoapp
```