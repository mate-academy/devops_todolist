# Instruction

## Docker Hub

Link to my personal Docker Hub repository win an app image: 
https://hub.docker.com/r/vladsur/todoapp

## Requirements

Install Docker:
https://www.docker.com/get-started/

## Option 1 : Build and run localy

1. Open a terminal in the project root (the folder with `Dockerfile`)

2. Build the image:

```bash
docker build -t todoapp:1.0.0 .
```

3. Run the container: 
```bash
docker run -d -p 8080:8080 --name todoapp todoapp:1.0.0
```

## Oprion 2 : Run the image from the Docker Hub

```bash
docker run -d -p 8080:8080 --name todoapp vladsur/todoapp:1.0.0
```

## Access the application

Open in browser: http://localhost:8080

## Stop and remove container

```bash
docker stop todoapp
docker rm todoapp
```
 
