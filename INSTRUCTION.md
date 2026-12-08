# ToDo App — Docker Instructions

# Docker Hub Repository
- Repository URL: https://hub.docker.com/repository/docker/albina2005/todoapp/tags 
- Image tag: `albina2005/todoapp:1.0.0`

# Build and Run
```bash
docker build -t todoapp .
docker run --rm -p 8080:8080 --name todoapp todoapp

# Open http://localhost:8080 in your browser.


