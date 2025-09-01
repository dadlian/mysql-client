FROM ubuntu:24.04

RUN apt update -y
RUN apt install -y mysql-client
RUN apt-get clean
RUN rm -rf /var/lib/apt/lists/*

RUN touch log.txt
ENTRYPOINT ["tail", "-f", "log.txt"]
