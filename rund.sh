docker run --gpus all -it --rm \
    -v /etc/passwd:/etc/passwd:ro \
    -v /etc/group:/etc/group:ro \
    -v /home/andy/w/:/root/w/ andy-cv:latest