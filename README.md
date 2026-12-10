# FRER MLO — IEEE 802.1CB Frame Replication and Elimination for Reliability over Wi-Fi 7 Multi-Link Operation

An OMNeT++/INET simulation model of **IEEE 802.1CB Frame Replication and Elimination for Reliability (FRER)** over
**IEEE 802.11be (Wi-Fi 7) multi-link operation (MLO)**. A multi-link device replicates the frames of a stream, sends
one copy on each of its links, and the receiver keeps the first copy that arrives and eliminates the others. The links
of an MLD thereby act as the disjoint paths of 802.1CB, so a stream survives the failure or degradation of a link
without retransmissions.

The project builds on the [MLO framework](https://github.com/tkn-tub/wifi-mlo-omnet) and uses INET's 802.1CB layer
unchanged; only the modules around it are adapted to MLO.

## Overview

```
   Application
        ↕
   Ieee8021rLayer      stream identification, replication, elimination (INET)
        ↕
   Ieee8021CbUMac      one link per member stream
     ↕         ↕
  lmac[0]   lmac[1]    (MLO framework)
  2.4 GHz    5 GHz
```

A sender splits each FRER stream into one member stream per link. The access point eliminates the duplicates, relays
the stream, and splits it again for the downlink; the receiver eliminates the duplicates of the downlink.

## Modules

| Module | Purpose |
|---|---|
| `node/Ieee8021CbStation`, `node/Ieee8021CbAccessPoint` | MLO station and access point with the 802.1CB layer. |
| `umac/Ieee8021CbUMac` | Sends every member stream on its own link and passes untagged frames through the 802.1CB layer. |
| `relay/Ieee8021CbRelay` | Keeps the stream and sequence tags of relayed frames and forwards unicast frames as MLO does. |
| `lmac/portal/Ieee8021CbPortal` | Carries the redundancy tag (R-TAG) and the priority of a frame between Wi-Fi and Ethernet framing. |

## Simulation Scenarios

`simulations/omnetpp.ini`: two MLO stations and an MLO access point with a 2.4 and a 5 GHz link.

| Config | Description |
|---|---|
| `SLO` | Single-link operation on the 2.4 GHz link. |
| `LinkAggregation` | MLO without redundancy: a random link per frame. |
| `FRER` | MLO with FRER: every frame on both links. |
| `Failure` | `FRER` with the 5 GHz link of the access point failing during the run. |
| `Congestion` | `FRER` next to background traffic of additional stations. |
| `Mobility` | `FRER` with moving nodes. |

## Getting Started

Requires [OMNeT++ 6.4](https://omnetpp.org/), [INET 4.7.0](https://inet.omnetpp.org/), and the
[MLO framework](https://github.com/tkn-tub/wifi-mlo-omnet), side by side in one workspace as `inet-4.7.0`, `mlo`, and
`mlo-frer`. In the OMNeT++ IDE, import the three projects and build them; or from the command line:

```sh
make -f makemakefiles
make MODE=release
simulations/run -u Cmdenv -c FRER omnetpp.ini
```

## Design Choices

- INET's 802.1CB layer is used unchanged; the U-MAC, relay and portal adapt MLO to it.
- The FRER streams are configured per node in the ini file, as INET's stream configurator relies on VLAN tags.
- The receiver identifies the member streams by the link they arrive on.

## Citation

```bibtex
@article{ergenc2026redundancy,
  author = {Ergen{\c{c}}, Do{\u{g}}analp and Reisinger, Tobias and Dressler, Falko},
  doi = {10.1016/j.comcom.2025.108373},
  title = {{Redundancy in WiFi 7: Combining Multi-link Operation with IEEE 802.1CB FRER}},
  journal = {Elsevier Computer Communications},
  issn = {0140-3664},
  publisher = {Elsevier},
  month = {2},
  volume = {247},
  year = {2026},
}
```

## License

GNU Lesser General Public License v3.0 (LGPL-3.0).
