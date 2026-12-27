# ToDo App — Docker Instructions

## Docker Hub Repository

Docker Hub image: https://hub.docker.com/r/anastasiiabudko/todoapp

Image name: `anastasiiabudko/todoapp`

Image tag: `1.0.0`

## Prerequisites

- Docker installed on your machine.
- Docker Desktop running.

## 1. Clone the Repository

```bash
git clone https://github.com/YOUR_GITHUB_USERNAME/devops_todolist.git
cd devops_todolist
```

## 2. Build the Docker Image

```bash
docker build -t todoapp:1.0.0 .
```

## 3. Run the Container

```bash
docker run -d -p 8080:8080 --name todoapp-container todoapp:1.0.0
```

## 4. Access the Application

Open your web browser and navigate to:

http://localhost:8080

The ToDo application will be available on port `8080`.

## 5. Pull the Image from Docker Hub

```bash
docker pull anastasiiabudko/todoapp:1.0.0
```

## 6. Run the Image from Docker Hub

```bash
docker run -d -p 8080:8080 --name todoapp-container anastasiiabudko/todoapp:1.0.0
```

## 7. Stop the Container

```bash
docker stop todoapp-container
```

## 8. Remove the Container

```bash
docker rm todoapp-container
```

## 9. View Container Logs

```bash
docker logs todoapp-container
```