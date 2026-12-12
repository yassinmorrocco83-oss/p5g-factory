FROM ubuntu:24.04

RUN DEBIAN_FRONTEND=noninteractive apt-get update && apt-get install -y --no-install-recommends software-properties-common && rm -rf /var/lib/apt/lists/*

RUN add-apt-repository -y ppa:open5gs/latest
RUN apt-get update && apt-get install -y open5gs iproute2 iptables iputils-ping curl tcpdump procps && rm -rf /var/lib/apt/lists/*

COPY upf-entrypoint.sh /usr/local/bin/upf-entrypoint.sh
