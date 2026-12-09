# ToDo app in Docker

## Docker Hub

Image: https://hub.docker.com/r/arturchiknt/todoapp

## Build the image

```
docker build -t todoapp .
```

## Run the container

```
docker run -p 8080:8080 todoapp
```

Or run the ready image from Docker Hub:

```
docker pull arturchiknt/todoapp:1.0.0
docker run -p 8080:8080 arturchiknt/todoapp:1.0.0
```

## Access the application

Open http://localhost:8080 in your browser.
The API is available at http://localhost:8080/api/.
