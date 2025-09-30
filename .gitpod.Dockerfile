FROM ubuntu:22.04

# Asenna riippuvuudet
RUN apt-get update && apt-get install -y \
    build-essential git cmake libboost-all-dev libssl-dev libzmq3-dev libevent-dev pkg-config curl nano

# Luo työskentelyhakemisto
WORKDIR /workspace/kaira
