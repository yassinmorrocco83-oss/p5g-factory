# Registration call flow (Phase 1)

## What this shows
This document describes how the tablet (UE) joins the 5G network.
The steps come from the capture p1-registration.pcap.

## Who talks to who
- Tablet (UE) talks to the gNB over the radio link.
- gNB talks to the AMF over the N2 interface (NGAP over SCTP).
- AMF talks to the AUSF, UDM, UDR and PCF over the SBI network (HTTP/2).
- Every function finds the others through the NRF.

## Steps
1. The tablet sends a Registration Request. It arrives at the AMF in an NGAP message called InitialUEMessage.
2. The AMF asks the AUSF to start authentication. The network sends an Authentication Request.
3. The tablet answers with an Authentication Response. The network checks it.
4. The network sends a Security Mode Command. From now on, the messages are protected.
5. The AMF sets up the tablet's context at the gNB, with InitialContextSetup.
6. The AMF sends the Registration Accept. The tablet is now registered.

## Why the order matters
The network must check the tablet before it accepts it.
The security steps come before the accept, so no fake tablet can join.

## Where to see it
In the capture, the InitialUEMessage is frame 5, and the Registration Accept comes after the security steps.

## Spec reference
TS 23.502, section 4.2.2.2.
