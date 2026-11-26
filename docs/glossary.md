# Glossary

UE: a device that connects to the 5G network, such as a phone, tablet, sensor, or robot modem. Lab: the ue-tablet, ue-sensors, and ue-robot containers.
gNB: the 5G base station, the radio side that connects UEs to the core. Lab: the gnb container.
AMF: registers UEs and manages access and mobility. It ends the N1 and N2 interfaces. Lab: the amf container.
SMF: creates and manages PDU sessions, assigns UE addresses, and controls the UPFs over N4. Lab: the smf container.
UPF: forwards user packets through GTP-U tunnels and applies QoS rules. Lab: the upf-edge and upf-central containers.
