# ToDo app in Docker

Docker Hub:  https://hub.docker.com/r/mpodaniev/todoapp

## Build
```
docker build -t todoapp .
```

## Run

```
docker run -p 8080:8080 todoapp
```

Or from Docker Hub:

```    
docker run -p 8080:8080 mpodaniev/todoapp:1.0.0
```

## Access

Open http://localhost:8080 in a browser. 
