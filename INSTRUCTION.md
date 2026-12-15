# ToDo app in Docker

## Docker Hub

Image: https://hub.docker.com/r/vumanskiy066/todoapp

## Run the image from Docker Hub

```bash
docker pull vumanskiy066/todoapp:1.0.0
docker run -p 8080:8080 vumanskiy066/todoapp:1.0.0
```

## Build and run the image locally

From the root of the repository:

```bash
docker build -t todoapp .
docker run -p 8080:8080 todoapp
```

To build with another Python version:

```bash
docker build --build-arg PYTHON_VERSION=3.10 -t todoapp .
```

## Access the application

After the container starts, open in a browser:

- App: http://localhost:8080
- API: http://localhost:8080/api/
