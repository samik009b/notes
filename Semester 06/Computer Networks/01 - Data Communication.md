---

subject: Computer Networks
Studied: false
revised: 0
Weightage:
Comments:
Links:
---

> Check [[#Related files]]

# Data Communication
## 1.1 Fundamentals of Data Communication
Data communication is the exchange of data between devices through a transmission medium. A computer network is a collection of interconnected devices that exchange information and share resources according to agreed rules. A network can transport application messages, files, audio, video and control information, but the underlying communication system ultimately transmits physical signals representing bits.

A communication system has five basic components:

| Component | Function | Example |
|---|---|---|
| Sender | Originates the data | Laptop |
| Receiver | Accepts the data | Server |
| Message | Information being exchanged | File, text, audio |
| Transmission medium | Path through which signals travel | Fiber, copper, radio |
| Protocol | Rules governing communication | TCP/IP, Ethernet |

Effective data communication requires delivery to the intended destination, accuracy, timeliness and acceptable jitter (variation in packet arrival delay). A file transfer can tolerate moderate delay but not corrupted data; an interactive voice call is particularly sensitive to delay and jitter.

### 1.1.1 Representation of data
Text is encoded using character sets such as ASCII and Unicode. UTF-8 is a variable-length Unicode encoding using one to four bytes per code point. Numbers are represented in binary; their byte order and encoding must agree between communicating systems. Images are represented as pixels or compressed representations, audio as sampled and quantized signals, and video as a sequence of compressed frames and associated audio. Application-level formats define how a byte stream is interpreted; the network does not inherently know whether the bytes constitute text or video.

Analog signals vary continuously, whereas digital signals represent discrete symbols. A physical digital communication system still uses real electrical, optical or electromagnetic waveforms. A symbol can represent one or more bits depending on the modulation scheme.

### 1.1.2 Direction of data flow
| Mode | Direction | Example |
|---|---|---|
| Simplex | One direction only | Broadcast receiver |
| Half-duplex | Both directions, but not simultaneously on the shared channel | Walkie-talkie |
| Full-duplex | Both directions simultaneously | Modern switched Ethernet link |

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart LR
    A[Sender] -->|Simplex| B[Receiver]
    C[Device A] <-->|Half-duplex: alternate| D[Device B]
    E[Device A] <-->|Full-duplex: simultaneous| F[Device B]
```

A point-to-point link connects two endpoints, whereas a multipoint link is shared by several devices. Shared media require rules for medium access. Full-duplex does not necessarily mean two physical cables; separate frequencies, pairs or signal processing can separate the directions.

### 1.1.3 Network types and performance
A PAN connects devices within personal range, a LAN connects devices within a limited area such as an office, a MAN covers a metropolitan region, and a WAN interconnects geographically separated networks. The Internet is a network of networks using IP, not simply a large LAN. An intranet is a private organizational network using Internet-style technologies; an extranet exposes selected resources to external partners.

Bandwidth in a digital networking context means nominal bit rate, while in signal theory bandwidth is the frequency range in hertz. Throughput is the actual rate of data delivery, and goodput is the rate of useful application payload delivery excluding protocol overhead and retransmissions. Reliability concerns successful operation and fault recovery; scalability concerns maintaining useful performance as the network grows.

Total nodal delay is commonly modeled as $d_{nodal}=d_{proc}+d_{queue}+d_{trans}+d_{prop}$.

- Processing delay: inspecting headers, checking errors and selecting an output.
- Queuing delay: waiting for access to a busy link; it varies with traffic.
- Transmission delay: time to put all bits onto a link, $d_{trans}=L/R$.
- Propagation delay: travel time of a signal, $d_{prop}=d/v$.

Here $L$ is packet length in bits, $R$ is link rate, $d$ is distance and $v$ is propagation speed. RTT is round-trip time, including forward and reverse path delays and any relevant processing. The bandwidth-delay product $R\times RTT$ estimates how many bits must be in flight to keep a path busy when feedback takes one RTT.

> [!example]- A 1500-byte packet traverses a 10 Mbps link of length 2000 km. Propagation speed is $2\times10^8$ m/s. Find transmission and propagation delay.
> $L=1500\times8=12000$ bits.
> $d_{trans}=12000/10^7=1.2$ ms.
> $d_{prop}=2\times10^6/(2\times10^8)=10$ ms.
> Ignoring processing and queuing, first-bit-to-last-bit delivery takes $11.2$ ms. Increasing bandwidth reduces transmission delay, not propagation delay.

> [!example]- A 100 Mbps path has RTT 40 ms. Find its bandwidth-delay product.
> $BDP=100\times10^6\times0.04=4\times10^6$ bits = 500,000 bytes (approximately 488 KiB). A reliable sender generally needs an effective window of this magnitude to approach full utilization, ignoring overhead and losses.

For a store-and-forward path with $N$ equal-rate links, negligible processing and queuing, one packet incurs $NL/R$ transmission delay plus propagation delays. With $P$ equal packets pipelined over the same links, the transmission component is $(N+P-1)L/R$. Different-rate links are constrained by the bottleneck rather than the arithmetic mean of link rates.

---
## 1.2 Network Topologies
Topology describes the arrangement of nodes and links. Physical topology describes actual wiring or radio connections; logical topology describes the path used by data. For example, Ethernet using a hub may be physically a star but logically a shared bus.

### 1.2.1 Mesh, star, bus, ring and hybrid
```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TB
    subgraph Mesh
        A --- B
        A --- C
        A --- D
        B --- C
        B --- D
        C --- D
    end
    subgraph Star
        S[Central switch] --- S1[Host 1]
        S --- S2[Host 2]
        S --- S3[Host 3]
    end
    subgraph Ring
        R1 --- R2 --- R3 --- R4 --- R1
    end
    subgraph Bus
        T1[Terminator] --- B1(( )) --- B2(( )) --- B3(( )) --- T2[Terminator]
        B1 --- H1[Host 1]
        B2 --- H2[Host 2]
        B3 --- H3[Host 3]
    end
```

In a full mesh, every pair of devices has a direct link, providing redundancy at the cost of wiring and ports. For $n$ nodes, the number of bidirectional links is $n(n-1)/2$, and each node has $n-1$ interfaces. A partial mesh connects only selected pairs. In a star, endpoints connect to a central device. An individual link failure affects one endpoint, but a central device failure can disconnect the entire star. Switched Ethernet commonly uses an extended star.

A bus shares a backbone, historically with terminators to avoid signal reflection. A backbone failure can affect all devices and shared bandwidth limits scalability. A ring connects each node to its neighbors; data may circulate in one or both directions depending on the system. A dual ring can support recovery from certain failures. A tree is a hierarchical arrangement of interconnected branches; a hybrid combines topologies, such as stars connected through a mesh core.

| Topology | Strength | Weakness |
|---|---|---|
| Full mesh | Multiple independent paths | High link and port cost |
| Star | Easy expansion and isolation of individual faults | Central failure dependency |
| Bus | Low wiring cost in small legacy systems | Shared medium, backbone failures |
| Ring | Structured access and paths | Failure recovery depends on design |
| Tree | Hierarchical scalability | Upper-level bottlenecks or failures |

> [!example]- How many links and interfaces per node are needed for a full mesh of 12 computers?
> Links $=12(11)/2=66$. Each node requires 11 link interfaces, for a total of 132 interface endpoints.

---
## 1.3 Protocols, Standards and Network Architecture
A protocol defines how entities communicate. Its three classical elements are syntax (format and encoding), semantics (meaning and required actions) and timing (when and at what rate information is exchanged). A protocol specification may also define state transitions, error handling, retransmission and interoperability requirements.

Standards allow independent implementations to interoperate. De jure standards are formally adopted by recognized bodies; de facto standards gain acceptance through widespread use. ISO develops international standards, IEEE develops standards including the 802 LAN family, IETF publishes Internet protocol specifications as RFCs, ITU-T develops telecommunications recommendations, and W3C develops many Web standards. Not every RFC is an Internet standard.

### 1.3.1 OSI reference model
The ISO Open Systems Interconnection model divides networking into seven layers. Each layer offers services to the layer above it and relies on services below it. Peer entities conceptually communicate according to their layer's protocol.

| Layer | Primary responsibility | Examples / PDU |
|---|---|---|
| 7 Application | Network services for applications | HTTP, DNS, SMTP; messages |
| 6 Presentation | Representation, encoding, encryption, compression | Character encodings, serialization; data |
| 5 Session | Session establishment, synchronization, dialogue management | Session mechanisms; data |
| 4 Transport | End-to-end process communication, multiplexing, optional reliability | TCP segments, UDP datagrams |
| 3 Network | Logical addressing and routing | IP packets |
| 2 Data link | Framing, local delivery, medium access, error detection | Ethernet frames |
| 1 Physical | Signals, bit transmission, physical interfaces | Bits and symbols |

The physical layer specifies signaling and transmission, not IP addresses. The data link layer makes communication across a particular link possible and can detect frame errors. The network layer enables forwarding across multiple networks. Transport protocols identify application endpoints and may provide reliability, ordering, flow control or congestion control. The upper layers handle application-oriented functions. OSI is a conceptual model: actual protocols do not always fit into exactly one layer.

### 1.3.2 Encapsulation and decapsulation
Encapsulation is the addition of control information as data moves down a protocol stack. At a receiver, decapsulation removes and interprets those headers (and trailers). For a TCP application over Ethernet, a message becomes TCP payload; a TCP header forms a segment, an IP header forms a packet, and Ethernet headers and a frame check sequence form a frame. The physical layer encodes the frame into signals.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[Application message] --> B[TCP header + message]
    B --> C[IP header + TCP segment]
    C --> D[Ethernet header + IP packet + FCS]
    D --> E[Bits and signals across medium]
    E --> F[Receiver checks frame and removes link header]
    F --> G[IP processing]
    G --> H[TCP processing]
    H --> I[Application message]
```

Routers typically remove the incoming link encapsulation, inspect the IP header and generate new link encapsulation for the outgoing hop. MAC addresses therefore normally change across routed Ethernet hops, while source and destination IP addresses remain unchanged unless mechanisms such as NAT or tunneling modify the path's addressing. TTL or Hop Limit changes at routers.

### 1.3.3 TCP/IP model and addressing
The Internet architecture is commonly described using four layers (application, transport, Internet, link), or five when the link layer is separated into data link and physical layers. OSI layers 5–7 correspond approximately to the TCP/IP application layer. OSI layer 4 maps to transport and layer 3 to Internet.

| Identifier | Scope | Example |
|---|---|---|
| MAC address | Link-local delivery | `02:00:00:00:00:01` |
| IP address | Network-layer addressing | `192.0.2.10` |
| Port number | Transport endpoint | TCP 443 |
| Domain name | Application-level naming | `example.com` |

A protocol is not the same as a service or interface. A service is what a lower layer offers, an interface specifies how another layer accesses it, and a protocol specifies how peers communicate. TCP/IP was developed around working protocols, while OSI provides a general reference framework.

---
## 1.4 Transmission Media and Physical Layer Concepts
A transmission medium carries signals. Guided media confine signals along a physical path; unguided media transmit electromagnetic waves through free space. Attenuation is loss of signal strength, distortion changes the signal waveform, and noise adds unwanted energy. Repeaters regenerate or reshape signals, while amplifiers boost signals and may also amplify noise.

### 1.4.1 Guided media
Twisted-pair cable uses pairs of insulated copper wires twisted to reduce electromagnetic interference and crosstalk. UTP has no individual metallic shielding in its common basic form; shielded variants provide additional protection when installed correctly. Ethernet uses balanced signaling over appropriate twisted-pair categories. A typical structured copper Ethernet channel is limited to 100 m for many common standards, although speed and cable category matter.

Coaxial cable has a central conductor, dielectric, shield and outer jacket. It offers good shielding and is used in cable broadband, RF systems and legacy Ethernet. Fiber-optic cable carries light through a core surrounded by cladding. Single-mode fiber supports one main spatial mode and typically longer distances; multimode fiber supports multiple modes and commonly serves shorter building or data-center links. Fiber is resistant to electromagnetic interference and provides high bandwidth but needs suitable transceivers, connectors and installation.

| Medium | Main advantage | Limitation |
|---|---|---|
| Twisted pair | Low cost, easy installation | Distance and interference constraints |
| Coaxial | Shielding and RF performance | Bulk and deployment constraints |
| Optical fiber | Long range, high capacity, electrical isolation | Optics and installation cost |

### 1.4.2 Unguided media
Radio waves can support mobility and may propagate through obstacles depending on frequency. Microwave links often require directional antennas and line of sight; terrestrial microwave is used for point-to-point backhaul. Satellites provide broad coverage; propagation latency depends heavily on orbital altitude, with geostationary systems generally having substantially higher propagation delay than low Earth orbit systems. Infrared supports short-range optical communication and is generally obstructed by opaque objects. Spectrum availability, interference, path loss and antenna design constrain wireless systems.

### 1.4.3 Bit rate, baud rate and channel capacity
Baud rate is symbols per second. If each symbol encodes $\log_2 M$ bits in an ideal $M$-ary modulation scheme, raw bit rate is $R=S\log_2 M$, where $S$ is the symbol rate. Coding overhead can reduce useful information rate.

For an ideal noiseless baseband channel, the Nyquist maximum bit rate is $C=2B\log_2 M$, where $B$ is bandwidth in hertz and $M$ is the number of distinguishable signal levels. For an ideal noisy channel with additive white Gaussian noise, Shannon capacity is $C=B\log_2(1+S/N)$. The signal-to-noise ratio must be linear, not expressed directly in dB; $SNR_{dB}=10\log_{10}(S/N)$.

> [!example]- Calculate Nyquist bit rate for a 3 kHz noiseless channel using 8 levels.
> $C=2(3000)\log_2 8=18000$ bps = 18 kbps.

> [!example]- Find Shannon capacity for a 3 kHz channel with SNR 30 dB.
> $S/N=10^{30/10}=1000$.
> $C=3000\log_2(1001)\approx29.9$ kbps.
> Shannon is a theoretical upper bound, not guaranteed achievable application throughput.

Line coding maps bits to baseband waveforms. NRZ represents levels without necessarily returning to zero within each bit; Manchester encoding uses a mid-bit transition for timing recovery at the expense of signaling bandwidth. Modulation varies a carrier's amplitude (ASK), frequency (FSK), phase (PSK) or combinations (QAM). Higher modulation orders can increase bits per symbol but require adequate signal quality. Encoding, modulation, encryption and compression are distinct operations.

---
## 1.5 Local Area Networks
A LAN provides communication within a limited physical or administrative area. IEEE 802 standards divide link-layer responsibilities into MAC (medium access, frame addressing) and logical link control concepts. Modern Ethernet and Wi-Fi are the dominant wired and wireless LAN families.

### 1.5.1 Wired LAN: Ethernet
IEEE 802.3 Ethernet specifies physical and MAC-layer behavior. A common Ethernet II frame contains destination MAC (6 bytes), source MAC (6), EtherType (2), payload and padding (normally 46–1500 bytes without VLAN tag), and FCS (4). Preamble (7) and start frame delimiter (1) precede the MAC frame on the wire; they are not part of its normal 64–1518-byte size. An optional 802.1Q tag adds 4 bytes.

| Field | Purpose |
|---|---|
| Preamble and SFD | Synchronization and frame start |
| Destination MAC | Intended link-layer receiver |
| Source MAC | Transmitting interface address |
| EtherType | Identifies carried protocol, such as IPv4 |
| Payload | Higher-layer data, padded if needed |
| FCS | CRC-based error detection |

A MAC address is typically 48 bits, represented in hexadecimal. An individual unicast address identifies one interface on a link, multicast identifies a group, and `ff:ff:ff:ff:ff:ff` is the Ethernet broadcast address. MAC addresses can be locally administered or changed; they are not trustworthy authentication identities.

Legacy hub-based Ethernet uses a shared collision domain and CSMA/CD. Modern switched, full-duplex links do not use CSMA/CD because there is no shared collision domain on a normal point-to-point full-duplex link. The standard minimum frame size was important for detecting collisions in legacy Ethernet.

### 1.5.2 Network connecting devices
| Device | Typical layer | Behavior |
|---|---|---|
| Repeater | Physical | Regenerates signals |
| Hub | Physical | Repeats incoming bits to other ports |
| Bridge / switch | Data link | Learns MAC addresses and forwards frames |
| Router | Network | Forwards packets between IP networks |
| Access point | Data link / physical | Connects wireless stations to a distribution network |
| Gateway | Context-dependent | Provides access or translates between systems/protocols |

An Ethernet switch learns the source MAC and incoming port of frames. For a known unicast destination it forwards to the appropriate port (or filters if the destination is on the ingress port). For an unknown unicast or broadcast it floods within the VLAN, excluding the ingress port. MAC table entries age out. A switch separates collision domains per port but does not separate broadcast domains unless VLANs or routing are used.

Layer 2 loops can cause broadcast storms, duplicate frames and unstable MAC learning because ordinary Ethernet frames have no hop limit. Spanning Tree Protocol creates a loop-free active topology by logically blocking redundant paths and can reconverge after topology changes. Link aggregation is another mechanism for combining compatible parallel links into a logical link.

### 1.5.3 Wireless LAN
IEEE 802.11 Wi-Fi uses a shared radio medium. In infrastructure mode, stations associate with an access point in a basic service set (BSS). Multiple BSSs can form an extended service set (ESS) through a distribution system. An SSID identifies a wireless network by name, whereas a BSSID identifies a particular basic service set, commonly an AP radio's MAC-like identifier. Independent/ad hoc operation allows peer communication without conventional infrastructure APs.

Wireless transmission faces fading, interference, limited spectrum and hidden terminals. Wi-Fi uses carrier sensing and collision avoidance (CSMA/CA), discussed in [[02 - Data Link Layer and Medium Access]]. A station scans, authenticates/associates as applicable, and exchanges frames under MAC access rules. Encryption and authentication are provided by security mechanisms such as WPA2 or WPA3, not by hiding the SSID. Actual throughput is below advertised PHY rate because of contention, framing, acknowledgments, modulation changes and other overhead.

### 1.5.4 Connecting LANs and virtual LANs
LANs can be interconnected at Layer 2 using switches or bridges, or at Layer 3 using routers. A VLAN logically partitions a switched network into separate broadcast domains independent of physical location. A VLAN is not an IP subnet by definition, but one subnet per VLAN is a common design. Hosts in different VLANs need a router or Layer 3 switch for normal IP communication.

Access ports typically carry untagged traffic for one assigned VLAN. A trunk carries traffic for multiple VLANs using IEEE 802.1Q tags; native VLAN handling may be untagged depending on configuration. The tag includes a 12-bit VLAN identifier (ordinary configurable VLAN IDs are 1–4094) and priority fields.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart LR
    A[PC A: VLAN 10] --- S1[Switch 1]
    B[PC B: VLAN 20] --- S1
    S1 ---|802.1Q trunk| S2[Switch 2]
    S2 --- C[PC C: VLAN 10]
    S2 --- D[PC D: VLAN 20]
    S2 ---|Trunk or routed interfaces| R[Router / L3 switch]
```

A broadcast from PC A reaches VLAN 10 ports but not VLAN 20 ports. Inter-VLAN routing can use router subinterfaces (router-on-a-stick) or switched virtual interfaces on a Layer 3 switch. VLANs reduce broadcast scope and help administrative separation, but they do not replace firewall rules, authentication or encryption. Trunks must be configured carefully to prevent unintended exposure.

> [!example]- Two switches each serve VLAN 10 and VLAN 20. Why can hosts in VLAN 10 communicate across switches but not directly with VLAN 20?
> The trunk transports tagged frames for each VLAN. Switches forward frames only within the matching VLAN. Hosts in VLAN 10 share a logical Layer 2 domain across both switches; reaching VLAN 20 requires Layer 3 forwarding and appropriate IP configuration.

---
## 1.6 Bandwidth Utilization: Multiplexing
Multiplexing combines multiple independent signals into a shared high-capacity communication channel; demultiplexing separates them at the destination. It differs from switching, which selects paths or output ports, although networks use both together.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart LR
    A[Input 1] --> M[Multiplexer]
    B[Input 2] --> M
    C[Input 3] --> M
    M -->|Shared channel| D[Demultiplexer]
    D --> E[Output 1]
    D --> F[Output 2]
    D --> G[Output 3]
```

### 1.6.1 Frequency division multiplexing (FDM)
FDM allocates distinct frequency bands to simultaneous signals. The combined channel bandwidth must accommodate all subchannels and guard bands. Radio broadcasting and cable systems are typical examples. Orthogonal frequency division multiplexing (OFDM) uses mutually orthogonal subcarriers, allowing spectral overlap while preserving separation under suitable synchronization; Wi-Fi uses OFDM-based physical layers. OFDMA additionally assigns groups of subcarriers to different users.

> [!example]- Five channels of 4 kHz are multiplexed with 1 kHz guard bands between adjacent channels. Find minimum total bandwidth.
> There are four internal guard bands. Total bandwidth = $5(4)+4(1)=24$ kHz, assuming no external guard bands are required.

### 1.6.2 Time division multiplexing (TDM)
TDM allocates different time intervals of a shared link to different inputs. Synchronous TDM assigns fixed slots even when an input is idle. Statistical TDM allocates slots to active inputs and normally needs identifiers and buffering, improving utilization for bursty traffic at the cost of variable delay and additional overhead.

If $n$ equal-rate inputs each operate at $r$ bps, the synchronous aggregate payload rate is $nr$ bps before framing and synchronization overhead. A frame contains one or more slots from each input depending on the design.

> [!example]- Four 1 kbps input streams use synchronous TDM with one bit per input per frame plus one synchronization bit. Find output bit rate.
> Each input contributes one bit to each frame, so frame rate is 1000 frames/s. Each frame contains five bits. Output rate = $1000\times5=5000$ bps. Payload efficiency = $4/5=80\%$.

### 1.6.3 Wavelength division multiplexing (WDM)
WDM carries different optical wavelengths through the same fiber. Optical multiplexers combine light from multiple transmitters and demultiplexers separate wavelengths at the receiver. CWDM uses relatively wider wavelength spacing; DWDM uses denser spacing for greater channel count. WDM is conceptually analogous to FDM because optical wavelength corresponds to frequency, but implementations rely on optical components. WDM increases fiber capacity without requiring a separate fiber for every signal.

| Scheme | Resource divided | Use |
|---|---|---|
| FDM | Frequency bands | RF and cable systems |
| TDM | Time slots | Digital multiplexed links |
| WDM | Optical wavelengths | Fiber backbone links |
| CDM | Distinguishable codes | Spread-spectrum multiuser systems |

---
## 1.7 Spread Spectrum
Spread spectrum deliberately distributes a signal over a wider frequency range than the minimum required by its information rate. Benefits can include resistance to narrowband interference and improved coexistence. It is not inherently encryption or immunity to jamming. A receiver needs the appropriate synchronization and spreading sequence to recover the intended signal.

### 1.7.1 Frequency hopping spread spectrum (FHSS)
FHSS changes the carrier frequency according to a shared hopping sequence. Sender and receiver synchronize their hopping so they use the same channel at the same time. Narrowband interference may affect only a fraction of hops. In slow hopping multiple symbols may be sent in one hop; in fast hopping there can be multiple hops per symbol. Classic Bluetooth uses frequency hopping and adaptive frequency hopping to avoid congested channels.

### 1.7.2 Direct sequence spread spectrum (DSSS)
DSSS multiplies the data symbol sequence by a higher-rate spreading code. The smaller intervals of the spreading sequence are called chips. The receiver correlates the received signal with the matching code to despread the signal. The processing gain is approximately the chip rate divided by the data symbol rate in the simple binary case, or $10\log_{10}(R_c/R_b)$ dB when one bit corresponds to one symbol.

> [!example]- A binary DSSS transmitter sends 1 Mbps data using an 11 Mchip/s spreading sequence. Calculate approximate processing gain.
> $G_p=11/1=11$, or $10\log_{10}(11)\approx10.4$ dB.

Code division multiple access (CDMA) allows users to share time and frequency resources through distinct spreading codes. Ideally orthogonal codes have zero cross-correlation under synchronization; practical systems face timing offsets, multipath and near-far effects. CDMA power control can reduce the problem of a strong nearby user overwhelming a weaker distant user. See [[02 - Data Link Layer and Medium Access]] for a numerical code example.

---
## 1.8 Exam and Interview Revision
### Common theory questions
- Explain the five components of data communication and the three direction modes.
- Draw the OSI model and explain the responsibilities of each layer; compare it with TCP/IP.
- Compare mesh, star, bus and ring topologies and derive the mesh link count.
- Compare guided and unguided media; distinguish single-mode and multimode fiber.
- Explain Ethernet frame fields, switch learning and VLAN operation.
- Compare FDM, synchronous/statistical TDM, WDM, FHSS and DSSS.
- Solve delay, channel capacity, mesh link count and multiplexing numericals.

### Interview checks
| Question | Key answer |
|---|---|
| Why does a high-bandwidth satellite connection still feel slow? | Propagation and RTT are distinct from transmission capacity. |
| Hub vs switch vs router? | Hub repeats bits; switch forwards frames using MAC learning; router forwards IP packets across networks. |
| Does a switch stop broadcasts? | No, not inside the same VLAN; routers normally separate broadcast domains. |
| Why does full-duplex Ethernet not require CSMA/CD? | A normal point-to-point link has separate simultaneous directions, not a shared collision medium. |
| Does a VLAN encrypt frames? | No, it provides logical Layer 2 segmentation. |
| Why might actual Wi-Fi speed be much lower than the advertised rate? | Shared airtime, contention, retransmissions, protocol overhead and variable PHY rates. |
| Does an IP packet retain its original MAC addresses through a router? | No, link headers are replaced for the next hop. |
| Bandwidth vs throughput vs goodput? | Nominal capacity vs measured delivery vs useful application data rate. |

**Connections:** [[02 - Data Link Layer and Medium Access]] · [[03 - Network Layer]] · [[04 - Transport Layer]] · [[05 - Application Layer]]

## Related files
- [[02 - Data Link Layer and Medium Access]]
- [[03 - Network Layer]]
- [[04 - Transport Layer]]
- [[05 - Application Layer]]
- [[Computer Networks Syllabus]]
- [[01 - Database System Architecture]]
- [[02 - Relational Query Languages and Database Design]]
- [[03 - Storage Strategies]]
- [[04 - Transaction Processing]]
- [[05 - Database Security]]
- [[06 - Advanced Topics]]
- [[Database Management System Syllabus]]
- [[Semester 06 Syllabus]]
- [[Research Methodology Syllabus]]

[[01 - Data Communication#Data Communication|Go to top]]
