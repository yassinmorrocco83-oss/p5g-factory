## Decision 1: Host operating system

Date: 21 November 2026
Choice: Ubuntu 26.04.1 LTS (Resolute Raccoon) as the host OS upgraded from 25.04 . This replaces the spec's decision to keep 25.04 (sections 2 and 7).
Alternatives considered: Keep Ubuntu 25.04 and apply the old-releases workaround (section 8.1), or use Ubuntu 24.04 LTS (the base image used by the containers).
Reason: Ubuntu 25.04 reached end of life on 15 January 2026 and no longer receives security updates. Ubuntu 26.04 is an LTS release supported until 2031, was already set up on the laptop (avoiding a reinstall), and keeps the lab working because Docker containers carry their own OS image while sharing the host kernel (which is why SCTP and TUN support are checked on the host).
Evidence: `uname -r` returned `7.0.0-44-generic`; `/etc/os-release` showed PRETTY_NAME="Ubuntu 26.04.1 LTS".


## Decision 2: Open5GS version

Date: 29 November 2026
Choice: Open5GS 2.8.0 from ppa:open5gs/latest, installed in the p5g/open5gs image on Ubuntu 24.04.
Alternatives considered: any version below 2.7.5, which would need the BSF container.
Reason: 2.8.0 is the latest release and is above 2.7.5, so the lab doesn't need the BSF container (the BSF handles binding information for sessions).
Evidence: `docker run --rm p5g/open5gs dpkg -s open5gs | grep Version` returned `Version: 2.8.0~noble5`.
