# ToDo app: Docker instructions

Docker Hub repository with the app image:
https://hub.docker.com/r/mykolams9/todoapp

Image tag: `mykolams9/todoapp:1.0.0`

## Build the image

From the repository root (where `Dockerfile` is):

```bash
docker build -t todoapp:1.0.0 .
```

## Run the container

```bash
docker run --rm -p 8080:8080 todoapp:1.0.0
```

Or run the image straight from Docker Hub:

```bash
docker run --rm -p 8080:8080 mykolams9/todoapp:1.0.0
```

The container runs the Django development server on port `8080`.
`-p 8080:8080` publishes it on the same port of your machine.

## Open the app in a browser

Go to http://localhost:8080

Stop the container with `Ctrl+C` in the terminal where it runs.

## Push the image to Docker Hub (for maintainers)

```bash
docker login
docker tag todoapp:1.0.0 mykolams9/todoapp:1.0.0
docker push mykolams9/todoapp:1.0.0
```
