# TodoApp — Docker Instructions

## Docker Hub Repository
The pre-built Docker image is available on Docker Hub:
https://hub.docker.com/repository/docker/ammoniy/todoapp/

## Building the Image
To build the Docker image locally from the `Dockerfile`, run the following command in the root directory of the project:

```bash
docker build -t todoapp:1.0.0 .
```

## Running the Container
To run the container from the locally built image:

```bash
docker run -d --name todoapp-container -p 8080:8080 todoapp:1.0.0
```

Or pull and run directly from Docker Hub:

```bash
docker run -d --name todoapp-container -p 8080:8080 ammoniy/todoapp:1.0.0
```

## Accessing the Application
Once the container is running, open your web browser and navigate to:
http://localhost:8080