FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Install Open5GS from the official PPA + networking tools
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        software-properties-common gnupg ca-certificates \
        iproute2 iptables iputils-ping net-tools && \
    add-apt-repository -y ppa:open5gs/latest && \
    apt-get update && \
    apt-get install -y --no-install-recommends open5gs && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /etc/open5gs
CMD ["bash"]
