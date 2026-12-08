# ToDo app — build and run

## Docker Hub

Image repository: https://hub.docker.com/r/annasuprun/todoapp

Tag: `todoapp:1.0.0` (`annasuprun/todoapp:1.0.0`)

## Build the image

From the repository root:

```bash
docker build -t todoapp:1.0.0 .
```

The image name is `todoapp`, the tag is `1.0.0`.

Optional: pass another Python version (default is `3.11`):

```bash
docker build --build-arg PYTHON_VERSION=3.11 -t todoapp:1.0.0 .
```

## Push the image

```bash
docker tag todoapp:1.0.0 annasuprun/todoapp:1.0.0
docker push annasuprun/todoapp:1.0.0
```

## Run the container

```bash
docker run --name todoapp -p 8080:8080 todoapp:1.0.0
```

To run the published image:

```bash
docker run --name todoapp -p 8080:8080 annasuprun/todoapp:1.0.0
```

Stop and remove the container:

```bash
docker stop todoapp
docker rm todoapp
```

## Open the application in a browser

The Django server listens on port `8080` inside the container. The `-p 8080:8080` flag publishes that port on the host.

- Landing page: http://localhost:8080/
- API: http://localhost:8080/api/
