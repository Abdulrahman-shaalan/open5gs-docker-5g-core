# CENG 452 - Project 1.c - Screenshots index (2026-12-19)

## main/ (results - use in report)
01 Open5GS image build (v2.8.0, arm64)
02 UERANSIM image build (multi-stage)
03 docker ps: 13 containers Up (UPF "Up About a minute" = after restart test)
04 gNB log: SCTP -> NG Setup -> RRC Setup -> Initial NAS -> Initial Context Setup -> PDU session (~465 ms)
05 UE log: PDU Session establishment successful, uesimtun0 10.45.0.2, HTTP 200 via 5G
06 nr-cli status: CM-CONNECTED, RM-REGISTERED, PLMN 999/70, GUTI (region 2, set 1)
07 uesimtun0 = 10.45.0.2, ping 8.8.8.8 0% loss
08 tcpdump on UPF eth0 udp/2152: GTP-U N3 packets gNB<->UPF (length 100 = 84 + 8 UDP + 8 GTP); UPF stopped -> 100% loss (CUPS: UE still registered)
09 UPF restarted -> ping recovered automatically (PFCP re-association)
10 Core logs text: NFs registered at NRF, AMF init done, SMF<->UPF PFCP associated

## troubleshooting/ (challenges section)
T1-T4 Multipass daemon failed (old 'openstack' VM image lock) -> switched to OrbStack
T5 OrbStack Docker working on Apple Silicon (linux/arm64)
T6 macOS keychain prompt during docker build

## tools/
V1-V4 VS Code project, git commit, publish to GitHub
11 Clean shutdown: docker compose down (RAN 2 + Core 11 + network removed)
