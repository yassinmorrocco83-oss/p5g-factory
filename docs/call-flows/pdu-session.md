# PDU session call flow (Phase 1)

## What this shows
This document describes how the tablet gets an internet connection.
The steps come from the capture p1-pdu-session.pcap.

## Who talks to who
- The AMF passes the tablet's request to the SMF over the SBI network.
- The SMF talks to the UPF over the N4 interface (PFCP over UDP 8805).
- The SMF asks the PCF for the session rules.
- The tunnel itself runs over N3 (GTP-U), and the gNB is one end.

## Steps
1. The tablet asks for a PDU session (DNN internet, slice SST 1).
2. The AMF sends the request to the SMF.
3. The SMF asks the PCF for the policy rules for this session.
4. The SMF sends a PFCP Session Establishment Request to the central UPF.
   This message carries the rules: PDR (which packets), FAR (where to send them) and QER (the speed limit).
5. The UPF answers with a PFCP Session Establishment Response.
6. The SMF sends a PFCP Session Modification Request with the gNB's tunnel ID (TEID).
7. The UPF confirms with a Session Modification Response.
8. The tunnel is up, and the tablet gets its address, 10.45.0.x.

## Why the rules matter
The UPF cannot forward packets until the SMF gives it the rules.
The SMF builds the rules, and the UPF follows them.

## Where to see it
In the capture, the Session Establishment Request is frame 11, and the Modification Request is frame 13.

## Spec reference
TS 23.502, section 4.3.2.

