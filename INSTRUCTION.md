# ToDo App in Docker

Docker Hub: https://hub.docker.com/r/khardykainen/todoapp

## Build the image

    docker build -t todoapp .

## Run the container

    docker run -d --name todoapp -p 8080:8080 todoapp

Or run the image from Docker Hub:

    docker run -d --name todoapp -p 8080:8080 khardykainen/todoapp:1.0.0

## Open the app in a browser

- App: http://localhost:8080
- API: http://localhost:8080/api/

## Stop and remove the container

    docker rm -f todoapp
