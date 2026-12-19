# Open5GS 5G Core in Docker (CENG 452 - Project 1.c)

## Build the image (once)
    docker build -t open5gs:local .

## Start the 5G Core
    docker compose up -d
    docker compose ps

## Logs of one Network Function
    docker compose logs -f amf

## Stop
    docker compose down

## IP plan (network 10.10.0.0/24)
| Component | IP |
|---|---|
| MongoDB | 10.10.0.2 |
| NRF | 10.10.0.10 |
| AMF (NGAP/SCTP 38412) | 10.10.0.11 |
| SMF | 10.10.0.12 |
| UPF (GTP-U 2152) | 10.10.0.13 |
| AUSF | 10.10.0.14 |
| UDM | 10.10.0.15 |
| UDR | 10.10.0.16 |
| PCF | 10.10.0.17 |
| NSSF | 10.10.0.18 |
| BSF | 10.10.0.19 |

PLMN: MCC 999 / MNC 70, TAC 1, Slice SST 1. UE IP pool: 10.45.0.0/16.

## RAN simulation (UERANSIM)
    docker build -f Dockerfile.ueransim -t ueransim:local .
    docker compose -f docker-compose.ran.yml up -d
    docker exec ue ip addr show uesimtun0
    docker exec ue ping -I uesimtun0 -c 4 8.8.8.8

| Component | IP |
|---|---|
| gNB | 10.10.0.20 |
| UE | 10.10.0.21 (gets 10.45.0.x on uesimtun0) |
