# Docker build:
`docker build -t ansible-controller .`

# Docker run:
`docker run -it -d --name ansible  -v /var/run/docker.sock:/var/run/docker.sock ansible-controller`