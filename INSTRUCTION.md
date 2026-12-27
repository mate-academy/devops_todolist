# ToDo App — Docker Instructions

## Docker Hub

Docker image is available on Docker Hub:

[https://hub.docker.com/r/anastasiiabudko/todoapp](https://hub.docker.com/r/anastasiiabudko/todoapp)

**Image:** `anastasiiabudko/todoapp`

**Tag:** `1.0.0`

## Prerequisites

Make sure you have installed:

- Docker
- Git

## Clone the repository

```bash
git clone https://github.com/anastasiiabudko/devops_todolist.git
cd devops_todolist
```

## Build the Docker image

Build the image locally:

```bash
docker build -t todoapp:1.0.0 .
```

## Run the application

You can run the application using either the locally built image or the image published on Docker Hub.

### Option 1: Run the locally built image

```bash
docker run -d -p 8080:8080 --name todoapp-container todoapp:1.0.0
```

### Option 2: Run the image from Docker Hub

Pull the image:

```bash
docker pull anastasiiabudko/todoapp:1.0.0
```

Run the container:

```bash
docker run -d -p 8080:8080 --name todoapp-container anastasiiabudko/todoapp:1.0.0
```

**Note:** These are alternative ways to run the application. Execute only one option at a time. If you have already started the container using the other option, stop and remove it before running this one.

## Access the application

Open your browser and navigate to:

http://localhost:8080

## Useful Docker commands

Stop the container:

```bash
docker stop todoapp-container
```

Remove the container:

```bash
docker rm todoapp-container
```

View running containers:

```bash
docker ps
```

View container logs:

```bash
docker logs todoapp-container
```