# Django ToDo App - Docker Instructions

## Docker Hub Repository
Link to the Docker Hub image: https://hub.docker.com/r/sobeugene/todoapp

## Build the Image
To build the Docker image locally, run:
```bash
docker build -t todoapp:1.0.0 .
```

## Run the Container
To run the container in detached mode:
```bash
docker run -d -p 8080:8080 --name todoapp sobeugene/todoapp:1.0.0
```

## Access the Application
Once the container is running, open your browser and go to:
- Main page: http://localhost:8080/
- API: http://localhost:8080/api/