FROM ubuntu:24.04 AS builder

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        make gcc g++ cmake libsctp-dev lsb-release git ca-certificates && \
    rm -rf /var/lib/apt/lists/*

RUN git clone --branch v3.3.0 --depth 1 https://github.com/aligungr/UERANSIM.git /src/UERANSIM && \
    cd /src/UERANSIM && \
    make

FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        libsctp1 iproute2 iputils-ping curl mosquitto-clients netcat-openbsd python3 && \
    rm -rf /var/lib/apt/lists/*

COPY --from=builder /src/UERANSIM/build/nr-gnb /usr/local/bin/
COPY --from=builder /src/UERANSIM/build/nr-ue /usr/local/bin/
COPY --from=builder /src/UERANSIM/build/nr-cli /usr/local/bin/
COPY --from=builder /src/UERANSIM/build/nr-binder /usr/local/bin/
COPY --from=builder /src/UERANSIM/build/libdevbnd.so /usr/local/lib/libdevbnd.so

RUN ldconfig

