# Django ToDo List: Docker Instructions
 
## Docker Hub
 
Image repository: https://hub.docker.com/r/davydoff21/todoapp
 
Image: `davydoff21/todoapp:1.0.0`
 
## Build the image
 
```bash
docker build -t todoapp:1.0.0 .
```
 
## Run the container
 
Using the locally built image:
 
```bash
docker run -d -p 8080:8080 --name todoapp todoapp:1.0.0
```
 
Or using the image from Docker Hub:
 
```bash
docker run -d -p 8080:8080 --name todoapp davydoff21/todoapp:1.0.0
```
 
## Open the app in a browser
 
- App: http://localhost:8080/
- API: http://localhost:8080/api/
 
## Stop the container
 
```bash
docker stop todoapp
docker rm todoapp
```