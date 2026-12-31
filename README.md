# Assignment No. 4: Docker Practice

A Docker image based on `ubuntu:latest` that serves `index.html` with NGINX.

## Files
- `index.html`: the web page
- `mysite.conf`: NGINX site configuration
- `Dockerfile`: builds the image and runs NGINX as the entrypoint

## Usage

```
docker build -t mysite .
docker run -d -p 8080:80 --name mysite-container mysite
```

Open http://localhost:8080

To stop and remove the container:

```
docker rm -f mysite-container
```
