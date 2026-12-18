---

subject: Computer Networks
Studied: false
revised: 0
Weightage:
Comments:
Links:
---

> Check [[#Related files]]

# Transport Layer
## 4.1 Process-to-Process Communication
The transport layer provides logical communication between application processes on different hosts. The network layer delivers packets to hosts or interfaces; the transport layer distinguishes application endpoints, multiplexes outgoing data and demultiplexes incoming data. Depending on the protocol, it also provides connection management, reliability, ordering, flow control and congestion control.

### 4.1.1 Ports, sockets and multiplexing
A transport port is a 16-bit identifier in a protocol's endpoint namespace. TCP and UDP have separate port namespaces. The standard allocation ranges are 0–1023 system/well-known ports, 1024–49151 user/registered ports, and 49152–65535 dynamic/private ports. Operating systems may use a different configurable range for ephemeral client ports. A server typically listens on a known port, while a client is assigned an ephemeral source port.

A TCP connection is identified by the local IP, local port, remote IP and remote port (the four-tuple within a network namespace). Adding the transport protocol gives the familiar five-tuple used by many flow classifiers. A socket is an operating-system communication endpoint; a socket API supports operations such as `bind`, `listen`, `accept`, `connect`, `send` and `recv`. A listening TCP socket can accept many separate established sockets on the same local port because their remote tuples differ. UDP demultiplexing depends on binding and whether the socket is connected; UDP does not have TCP-style established connections on the wire.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart LR
    A[Browser] --> M[Transport multiplexing]
    B[SSH client] --> M
    M --> IP[IP network]
    IP --> D[Transport demultiplexing]
    D --> C[HTTPS server: TCP 443]
    D --> E[SSH server: TCP 22]
```

### 4.1.2 Connection-oriented and connectionless service
A connection-oriented transport establishes shared protocol state and generally provides an ordered logical channel, though the exact guarantees depend on the protocol. Connectionless transport sends independent datagrams without a transport-layer handshake. Connection-oriented does not imply a dedicated physical circuit; TCP connections run over packet-switched IP. A reliable transport can recover from many packet losses, but cannot guarantee success under permanent disconnection or host failure.

| Function | UDP | TCP | SCTP |
|---|---|---|---|
| Abstraction | Datagrams | Byte stream | Messages in streams |
| Setup | No transport handshake | Three-way handshake | Cookie-based association setup |
| Delivery guarantee | Best effort | Reliable, ordered bytes | Reliable messages; configurable ordered/unordered delivery |
| Congestion control | Not built into UDP | Built in | Built in |
| Flow control | Not built into UDP | Receive window | Receiver window |
| Native multistreaming | No | No | Yes |

---
## 4.2 User Datagram Protocol (UDP)
UDP is a connectionless transport protocol that adds port numbers, length and checksum to IP. It preserves message boundaries: each UDP send normally corresponds to one datagram, though the receiver may truncate it if its buffer is too small. Datagrams can be lost, duplicated, reordered or corrupted (with checksum failures normally causing discard). UDP provides no built-in retransmission, flow control, ordering or congestion control. Applications must implement appropriate congestion management when needed; sending unlimited UDP traffic is not an acceptable substitute for TCP.

### 4.2.1 UDP header
```text
  0                             15 16                            31
 +-------------------------------+-------------------------------+
 |          Source Port          |       Destination Port        |
 +-------------------------------+-------------------------------+
 |            Length             |           Checksum            |
 +-------------------------------+-------------------------------+
 |                          Payload ...                          |
 +---------------------------------------------------------------+
```

The UDP header is 8 bytes. Length includes the header and data. For ordinary IPv4, a UDP datagram can contain at most 65,507 bytes of application data (65,535 maximum IP total length minus 20-byte IP header and 8-byte UDP header); IP options reduce this value. Practical datagrams are usually far smaller to avoid fragmentation. The UDP checksum covers a pseudo-header (IP addresses, protocol and length) plus UDP header and payload. A zero checksum field can indicate omission in IPv4; IPv6 ordinarily requires a UDP checksum, with narrow standardized exceptions. If a computed checksum is zero, UDP transmits all ones instead.

> [!example]- Find maximum UDP application payload on an Ethernet path with IPv4 MTU 1500 and no IP options, without IP fragmentation.
> IP header = 20 bytes, UDP header = 8 bytes. Maximum payload = $1500-20-8=1472$ bytes. With an IPv6 base header and no extension headers, it would be $1500-40-8=1452$ bytes.

UDP is useful for applications that prioritize low overhead, message boundaries or application-specific recovery: DNS commonly uses UDP for queries, DHCP uses UDP, voice/video applications often use UDP-based protocols, and QUIC implements encrypted reliable streams and congestion control over UDP. DNS also supports TCP and other transports. UDP does not guarantee lower application latency than TCP; behavior depends on network conditions and application design.

---
## 4.3 Transmission Control Protocol (TCP)
TCP provides a connection-oriented, full-duplex, reliable byte stream. It numbers bytes, uses acknowledgments and retransmission to recover from loss, detects many forms of corruption with a checksum, reassembles received bytes in order and regulates in-flight data. A TCP connection has independent sequence spaces for its two directions. TCP does not preserve application message boundaries: a receiver may read part of one send or multiple sends in one read. Applications need explicit message framing such as lengths, delimiters or a structured protocol.

### 4.3.1 TCP segment format
The TCP header is at least 20 bytes and can be up to 60 bytes with options. Its key fields are:

| Field | Size / role |
|---|---|
| Source and destination ports | 16 bits each; identify endpoints |
| Sequence number | 32 bits; first payload byte's sequence number (SYN has special semantics) |
| Acknowledgment number | 32 bits; next expected sequence number when ACK is set |
| Data offset | 4 bits; header length in 32-bit words |
| Flags | SYN, ACK, FIN, RST, PSH, URG, ECE, CWR and associated control bits |
| Window | 16 bits; advertised receive window, subject to negotiated scaling |
| Checksum | 16 bits; covers pseudo-header, header and data |
| Urgent pointer | 16 bits; interpreted when URG is set |
| Options and padding | MSS, window scale, SACK permitted, timestamps, etc. |

```text
 +-------------------------------+-------------------------------+
 |          Source Port          |       Destination Port        |
 +---------------------------------------------------------------+
 |                        Sequence Number                        |
 +---------------------------------------------------------------+
 |                     Acknowledgment Number                     |
 +-------+-----------------------+-------------------------------+
 | Offset| Reserved / Flags      |            Window             |
 +-------------------------------+-------------------------------+
 |           Checksum            |        Urgent Pointer         |
 +---------------------------------------------------------------+
 |                       Options / Padding                       |
 +---------------------------------------------------------------+
 |                            Data ...                           |
 +---------------------------------------------------------------+
```

MSS is the maximum amount of TCP data a peer advertises it is willing to receive in a segment under the MSS option's rules. It is distinct from IP MTU and TCP window. A typical IPv4 Ethernet MTU of 1500 gives nominal MSS 1460 with minimum headers; options can reduce the actual data in a packet. TCP window scaling allows advertised windows greater than 65,535 bytes and must be negotiated during setup. SACK (Selective Acknowledgment) communicates received noncontiguous byte ranges.

### 4.3.2 Three-way handshake
TCP establishes connections through a three-way handshake. The initiating endpoint sends SYN with an initial sequence number (ISN). The responder sends SYN+ACK with its own ISN and acknowledgment of the first SYN. The initiator acknowledges the responder's SYN. Each SYN consumes one sequence number even without payload. The handshake synchronizes sequence spaces, confirms bidirectional reachability and negotiates options; it does not provide encryption or application authentication.

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    Note over S: LISTEN
    C->>S: SYN, seq=1000
    Note over C: SYN-SENT
    S-->>C: SYN+ACK, seq=5000, ack=1001
    Note over S: SYN-RECEIVED
    C->>S: ACK, seq=1001, ack=5001
    Note over C,S: ESTABLISHED
    C->>S: Application data
```

A two-message handshake would not provide the same confirmation to the responder that the initiator received its sequence number, and delayed duplicate requests could cause ambiguity. Modern ISN generation also helps resist certain blind injection attacks. SYN floods can exhaust pending handshake resources; SYN cookies and rate management are defensive techniques.

### 4.3.3 Sequence numbers, ACKs and reliable delivery
TCP uses byte sequence numbers modulo $2^{32}$. A segment containing $L$ payload bytes starting at sequence number $s$ covers $s$ through $s+L-1$. An ACK of $s+L$ cumulatively acknowledges bytes through $s+L-1$, assuming contiguous delivery. A pure ACK consumes no sequence number. SYN and FIN each consume one. Receivers commonly buffer out-of-order data; cumulative ACK remains at the first missing byte until the gap is filled. SACK may communicate ranges beyond the gap.

> [!example]- A client sends a SYN with sequence 700, the server uses ISN 3000, and the client then sends 500 data bytes. Find handshake ACKs and the expected ACK for data.
> SYN+ACK: seq 3000, ack 701. Final ACK: seq 701, ack 3001. Data: seq 701, covers bytes 701–1200. If all are received contiguously, the server sends ACK 1201. Its own sequence number remains 3001 if it has sent no payload or FIN.

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>R: seq=1001, len=1000
    R-->>S: ACK 2001
    S-xR: seq=2001, len=1000 lost
    S->>R: seq=3001, len=1000
    R-->>S: ACK 2001, SACK 3001-4001 if negotiated
    S->>R: Retransmit seq=2001
    R-->>S: ACK 4001
```

This illustrates cumulative ACK and selective information, not a claim that one duplicate ACK necessarily triggers classic fast retransmit. TCP typically retransmits after a retransmission timeout (RTO) or a loss-detection mechanism. Classical fast retransmit uses three duplicate ACKs as evidence of a missing segment; newer mechanisms can use additional timing and selective acknowledgment information. Duplicate ACKs can also be caused by reordering, so they are not absolute proof of loss.

### 4.3.4 RTT estimation and retransmission timeout
A fixed timeout is inadequate because network RTT changes. TCP estimates smoothed RTT (SRTT) and RTT variation (RTTVAR). The classic RFC 6298 update equations for a subsequent measured RTT $R$ are:

$$
RTTVAR\leftarrow(1-\beta)RTTVAR+\beta|SRTT-R|
$$
$$
SRTT\leftarrow(1-\alpha)SRTT+\alpha R
$$
$$
RTO=SRTT+\max(G,4RTTVAR)
$$

Typical constants are $\alpha=1/8$, $\beta=1/4$, and $G$ is clock granularity. RTTVAR uses the previous SRTT. For the first sample, initialize SRTT to the sample and RTTVAR to half of it. The standard applies an RTO lower-bound recommendation and timeout backoff; implementations may have specific timer policies. Karn's algorithm avoids ambiguous RTT measurements from retransmitted segments unless timestamps or other mechanisms disambiguate them.

> [!example]- Given SRTT 100 ms, RTTVAR 20 ms and new sample 140 ms, calculate the updated estimates and raw RTO ignoring granularity and timer bounds.
> $RTTVAR=0.75(20)+0.25|100-140|=25$ ms.
> $SRTT=0.875(100)+0.125(140)=105$ ms.
> Raw $RTO=105+4(25)=205$ ms. Actual RTO may be larger due to the applicable implementation's minimum timer rules.

### 4.3.5 Connection termination and TCP states
TCP supports independent shutdown of each direction. In an ordinary orderly close, one endpoint sends FIN, the other ACKs, and the other endpoint later sends FIN when ready; the first ACKs that FIN. ACK and FIN can be combined, so four packets are common but not mandatory. A half-close permits receiving data after the local endpoint has stopped sending. RST aborts a connection rather than gracefully draining both directions.

```mermaid
sequenceDiagram
    participant A as Active closer
    participant B as Passive closer
    A->>B: FIN
    Note over A: FIN-WAIT-1
    B-->>A: ACK
    Note over A: FIN-WAIT-2
    Note over B: CLOSE-WAIT
    B->>A: FIN
    Note over B: LAST-ACK
    A-->>B: ACK
    Note over A: TIME-WAIT
    Note over B: CLOSED
    Note over A: Wait 2 MSL conceptually, then CLOSED
```

TIME-WAIT allows retransmission of the final ACK if the peer's FIN is repeated and allows old segments to expire before potentially conflicting reuse of a connection tuple. MSL means maximum segment lifetime; actual timeout values vary. CLOSE-WAIT means the peer has closed its sending side but the local application has not completed its close; persistent growth in CLOSE-WAIT often indicates application resource handling problems. A TCP half-open connection can refer to a connection whose state is inconsistent between peers, for example after a crash; handshake-incomplete connections are also informally called half-open.

---
## 4.4 TCP Flow Control and Performance
Flow control protects the receiver from buffer overflow. The receiver advertises how much additional data it can accept using its receive window (`rwnd`), derived from available buffering and its window management policy. The sender tracks the advertised right edge of the receive window and its unacknowledged bytes. If the receiver advertises a zero window, the sender stops ordinary new data and uses a persist mechanism to probe for reopening, preventing a lost window-update message from creating permanent deadlock.

Congestion control protects the network rather than the receiver. The sender maintains a congestion window (`cwnd`) based on estimated network capacity and congestion feedback. The effective ordinary send limit is approximately $\min(rwnd,cwnd)$, subject to application availability and protocol details. The number of additional bytes that can be sent is approximately this limit minus bytes in flight, not the entire limit on each ACK.

> [!example]- A TCP connection has rwnd 64 KiB, cwnd 32 KiB, and 20 KiB already in flight. How much new data can be sent under the simple window model?
> Effective limit = $\min(64,32)=32$ KiB. New data allowance = $32-20=12$ KiB. Congestion, rather than receiver buffering, is the active constraint.

For a window-limited steady flow, throughput is approximately $W/RTT$ with $W$ in bytes and RTT in seconds. A path with rate $R$ and RTT has a bandwidth-delay product $R\times RTT$; high-bandwidth long-delay paths require large in-flight windows to fill the path. This approximation ignores loss recovery, pacing, protocol overhead and application delays.

> [!example]- A 1 Gbps link has RTT 80 ms. Estimate window needed to fill the path and throughput with an effective window of 64 KiB.
> BDP = $10^9\times0.08=80\times10^6$ bits = 10 MB. A 64 KiB window gives approximately $65536\times8/0.08=6.55$ Mbps. Window scaling and sufficient congestion window are needed to approach the link rate.

### 4.4.1 Silly window syndrome, Nagle and delayed ACK
Silly window syndrome occurs when small window advertisements or small writes cause inefficient tiny segments. Receiver-side avoidance delays advertising insignificant increases until a useful amount of space is available, subject to protocol rules. Nagle's algorithm reduces small-packet overhead by buffering small writes while earlier data is unacknowledged, unless sufficient data is available to send a full-sized segment. Applications may disable it with `TCP_NODELAY` when interactive latency matters. Delayed ACK allows a receiver to acknowledge multiple arrivals or piggyback ACKs after a bounded delay. Interactions between small writes, Nagle and delayed ACK can increase latency.

TCP has head-of-line blocking at the byte-stream level: even if later bytes arrive, a missing earlier range prevents their ordered delivery to the application. Independent logical requests multiplexed onto one TCP byte stream can therefore share transport-level blocking. QUIC streams and SCTP multistreaming reduce cross-stream ordered-delivery dependencies, although they still share network capacity and congestion control.

---
## 4.5 Stream Control Transmission Protocol (SCTP)
SCTP is a reliable, message-oriented transport designed for multiple logical streams and multihomed endpoints. A connection-like relationship is called an association. Unlike TCP's undifferentiated byte stream, SCTP preserves user message boundaries and identifies streams within an association. Ordered delivery is normally per stream, so loss in one stream need not prevent delivery of complete messages in another. Unordered delivery can also be requested. Large fragmented messages and implementation scheduling can still create dependencies, so multistreaming does not eliminate every source of blocking.

### 4.5.1 Packet format and association setup
An SCTP packet contains a common header (source port, destination port, verification tag, CRC-32C checksum) followed by one or more chunks. DATA chunks carry user messages and sequence information; control chunks include INIT, INIT ACK, COOKIE ECHO, COOKIE ACK, SACK, HEARTBEAT and shutdown messages. The Transmission Sequence Number (TSN) supports reliable association-wide tracking, while stream sequence information controls ordered delivery within streams. SCTP uses CRC-32C rather than the Internet checksum used by TCP.

```mermaid
sequenceDiagram
    participant A as Initiator
    participant B as Responder
    A->>B: INIT
    B-->>A: INIT ACK with state cookie
    A->>B: COOKIE ECHO
    B-->>A: COOKIE ACK
    Note over A,B: Association established
```

The responder can encode setup state in a protected cookie and defer allocating substantial association state until the initiator returns it. This helps mitigate certain handshake resource-exhaustion attacks. It is not a replacement for authentication or encryption.

### 4.5.2 Multihoming and reliability
An SCTP endpoint can advertise multiple IP addresses. An association can use an alternate destination path when its primary path fails; traditional SCTP multihoming is primarily for resilience, not automatic simultaneous bandwidth aggregation. HEARTBEAT messages help monitor path reachability. SCTP acknowledges TSNs with cumulative acknowledgment and gap information in SACK chunks. It implements flow control and congestion control, generally tracking congestion and RTT state per destination path. Shutdown is coordinated to complete outstanding reliable data delivery; SCTP also supports abrupt abort.

SCTP is used in telecommunications signaling and, via appropriate encapsulation, WebRTC data channels. Partial reliability extensions can allow abandonment of stale messages. SCTP deployment across the public Internet may face middleboxes that expect TCP or UDP. Native SCTP uses IP protocol 132.

---
## 4.6 Congestion Control
Congestion occurs when offered traffic exceeds the capacity of network resources such as links, queues or forwarding processors. Queues grow, delay increases, buffers overflow and packets are dropped. Excessive retransmission can consume capacity without useful progress and contribute to congestion collapse. Congestion control is different from flow control: a receiver can have ample buffer space while an intermediate router is overloaded.

### 4.6.1 Open-loop and closed-loop approaches
Open-loop measures try to prevent congestion through admission control, traffic shaping, scheduling and appropriate retransmission or discard policies. Closed-loop control reacts to congestion using feedback such as loss, delay or explicit marks. Traditional textbook examples include backpressure and choke packets; modern Internet endpoints commonly adapt to loss, ECN and/or measured path behavior. ICMP Source Quench is obsolete and should not be considered a modern congestion mechanism.

### 4.6.2 TCP slow start and congestion avoidance
Classical TCP Reno-style control uses a congestion window `cwnd` and a slow-start threshold `ssthresh`. During slow start, cwnd increases approximately by one MSS per ACK acknowledging new data in the simple one-ACK-per-segment model, producing roughly exponential growth each RTT. Once cwnd reaches the threshold, congestion avoidance increases it approximately one MSS per RTT, i.e. additive increase. Loss causes multiplicative decrease, forming the classical AIMD sawtooth.

On a retransmission timeout, classical TCP sets `ssthresh` to approximately half the flight size, with a lower bound of two MSS, reduces cwnd to a loss window of one MSS and restarts slow start. On three duplicate ACKs, fast retransmit resends the missing segment. Reno fast recovery sets ssthresh from flight size, temporarily inflates cwnd to account for duplicate ACKs, and returns to congestion avoidance after an ACK covers the recovered data under the simple single-loss model. Tahoe instead returns to slow start after fast retransmit as well as timeout. NewReno improves recovery from multiple losses; SACK-based recovery provides more precise received-range information.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[Start or recover after timeout] --> B[Slow start]
    B -->|cwnd reaches threshold| C[Congestion avoidance]
    B -->|Three duplicate ACKs| D[Fast retransmit and fast recovery]
    C -->|Three duplicate ACKs| D
    D -->|Recovery complete| C
    B -->|Timeout| E[Reduce threshold and cwnd]
    C -->|Timeout| E
    D -->|Timeout| E
    E --> B
```

> [!example]- In a simplified TCP slow-start problem, initial cwnd is 1 MSS and ssthresh is 8 MSS. Find cwnd at the beginning and after each of the first five loss-free RTTs.
> Assuming a full window per RTT and textbook doubling until threshold, values are 1, 2, 4, 8, 9, 10 MSS. Growth becomes approximately linear at threshold. Real TCP initial windows are often larger and ACK patterns influence growth.

> [!example]- Reno is in congestion avoidance with 20 MSS in flight and cwnd 20 MSS. Three duplicate ACKs indicate one lost segment. Compare with timeout behavior.
> Simplified Reno: ssthresh becomes 10 MSS; fast recovery temporarily sets cwnd to 13 MSS (threshold plus three MSS), retransmits the missing segment, and deflates to 10 MSS when recovery completes. A timeout instead sets threshold to about 10 MSS and cwnd to 1 MSS. These values assume the stated flight size and classical behavior.

### 4.6.3 Modern congestion control and queue management
TCP CUBIC increases the congestion window according to a cubic function of time since congestion events, improving utilization on many high-bandwidth-delay paths relative to classic Reno. BBR-style algorithms estimate bottleneck bandwidth and round-trip propagation behavior and use pacing and in-flight limits; details vary by version and deployment. Neither algorithm can guarantee zero loss or universally best performance. Modern stacks may use pacing, SACK, time-based loss detection and improved recovery algorithms alongside congestion control.

ECN (Explicit Congestion Notification) lets participating routers mark packets rather than immediately dropping them to signal congestion; cooperating transports communicate and react to marks. Active queue management (AQM), such as RED or CoDel, marks or drops some traffic before persistent queue buildup becomes excessive. Bufferbloat refers to excessive latency from overly deep or poorly managed queues, particularly when a link is saturated. Fair queuing can isolate flows and reduce the effect of a bulky transfer on interactive traffic.

UDP applications and protocols built over UDP must implement suitable rate/congestion behavior. QUIC provides congestion control and reliable streams over UDP; bare UDP does not. SCTP congestion control broadly follows TCP-like principles with association/path-specific state as appropriate.

---
## 4.7 Quality of Service (QoS)
QoS is the ability to provide differentiated or predictable network service according to traffic requirements. Key metrics are bandwidth/throughput, end-to-end delay, jitter and packet loss. Voice and interactive gaming are sensitive to delay and jitter; large file transfers prioritize goodput and reliable completion; buffered video can tolerate some latency but needs sufficient sustained throughput.

QoS mechanisms include classification (identify traffic classes), marking (e.g. DSCP), policing (drop or remark nonconforming traffic), shaping (buffer and delay packets to regulate output), scheduling and admission control. QoS manages contention; it cannot manufacture capacity. End-to-end guarantees require cooperation across relevant network domains.

| Scheduling technique | Behavior | Trade-off |
|---|---|---|
| FIFO | First arriving packet served first | Simple; large queues can delay urgent packets |
| Strict priority | Always serve highest nonempty priority queue first | Low delay for priority traffic; possible starvation |
| Round robin | Visit queues in turn | Equal turns do not imply equal byte rates for different packet sizes |
| Weighted fair queuing | Approximate weighted resource sharing | Better isolation; more complexity |

Integrated Services (IntServ) uses per-flow resource reservation concepts, commonly associated with RSVP signaling. It can provide fine-grained service but per-flow state limits scalability. Differentiated Services (DiffServ) classifies packets into aggregates and uses DSCP-based per-hop behavior. It scales better in large domains but a marking alone does not guarantee end-to-end service. A router can rewrite DSCP according to policy.

---
## 4.8 Leaky Bucket and Token Bucket Algorithms
### 4.8.1 Leaky bucket
In the common textbook queue-based leaky bucket model, arriving packets enter a finite-capacity buffer and leave at a regulated rate. If input exceeds output for long enough, the buffer fills and further arrivals are dropped or otherwise handled according to policy. This converts bursty arrivals into a smoother stream. If the queue is empty, there is nothing to send. Packetized implementations may regulate bytes rather than fixed-size packets; some literature also describes a meter-based leaky bucket equivalent to a token-bucket conformance test.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[Bursty packet arrivals] --> B{Buffer has space?}
    B -->|Yes| C[Finite queue]
    B -->|No| D[Drop or apply policy]
    C -->|Regulated output rate r| E[Network]
```

> [!example]- A fluid leaky bucket has capacity 10 KB, initially empty, and drains at 2 KB/s. An instantaneous 14 KB burst arrives. What happens?
> 10 KB can enter the queue; 4 KB overflows and is dropped under the stated model. With no further arrivals, the queued 10 KB drains in $10/2=5$ seconds. Packetized implementations require whole-packet admission and may differ at the boundary.

### 4.8.2 Token bucket
A token bucket generates tokens at average rate $r$ up to maximum capacity $B$. In a byte-based model, a packet of size $L$ requires $L$ tokens. If enough tokens exist, the packet consumes them and may be transmitted subject to link capacity. If insufficient tokens exist, a shaper waits for tokens or a policer drops/remarks the packet. Unused tokens accumulate until the bucket is full, permitting future bursts. Over an interval of duration $t$, traffic admitted by a full bucket is bounded by $B+rt$ bytes in the ideal model.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[Token generator: rate r] --> B[Token bucket: capacity B]
    C[Incoming packet] --> D{Enough tokens?}
    B --> D
    D -->|Yes| E[Consume tokens and transmit]
    D -->|No| F[Wait, drop or remark]
```

> [!example]- A token bucket has capacity 12 KB, token generation rate 3 KB/s and starts full. Find maximum admitted bytes over 4 seconds and time to refill after an instantaneous 12 KB burst.
> Maximum envelope = $B+rt=12+3(4)=24$ KB, assuming enough link capacity and conforming packet sizes. After consuming 12 KB instantly in the ideal model, refill time with no further consumption is $12/3=4$ s.

> [!example]- A full token bucket has B = 100 KB, r = 20 KB/s and peak link rate P = 70 KB/s. How long can a sustained peak-rate burst continue?
> Tokens are consumed at 70 KB/s and replenished at 20 KB/s, so net depletion is 50 KB/s. Burst duration $=100/50=2$ s. Total bytes transmitted in that interval = 140 KB; 100 KB of stored tokens plus 40 KB newly generated tokens. This assumes an ideal fluid model and a continuous peak-rate demand.

| Property | Queue-based leaky bucket | Token bucket |
|---|---|---|
| Output | Smoothed at configured service rate when backlogged | Bursts permitted up to token/peak constraints |
| Idle time | No stored transmission credit | Tokens accumulate up to capacity |
| Overflow | Queue fills and drops arrivals under simple model | Extra generated tokens discarded; nonconforming packets wait/drop/remark |
| Main purpose | Smooth traffic | Enforce average rate while permitting bursts |

These algorithms can be combined to enforce both an average rate and a peak rate. They are traffic management tools, not retransmission algorithms.

---
## 4.9 Exam and Interview Revision
### Common questions
- Explain process-to-process communication, port addressing and socket multiplexing.
- Draw UDP and TCP headers; compare service guarantees and appropriate applications.
- Draw TCP establishment and termination; solve sequence and acknowledgment numericals.
- Explain TCP reliability, adaptive timeout, receive window and congestion window.
- Compare TCP and SCTP; explain multistreaming, multihoming and cookie handshake.
- Explain slow start, congestion avoidance, fast retransmit and fast recovery; compare Tahoe and Reno.
- Define QoS metrics, IntServ/DiffServ, and solve leaky/token bucket problems.

### Interview checks
| Question | Key answer |
|---|---|
| Does TCP guarantee application message boundaries? | No, it is a byte stream; the application must frame messages. |
| Is TCP ACK evidence of database commit or application processing? | No, it indicates transport receipt, not application-level completion. |
| Why use UDP for QUIC if QUIC is reliable? | UDP provides deployable datagrams; QUIC implements reliability, encryption and congestion control above it. |
| Flow vs congestion control? | Receive buffer capacity vs network capacity. |
| Why does TCP have TIME-WAIT? | Handles repeated final FINs and protects against stale segments from previous connections. |
| What is head-of-line blocking? | Later ordered data is held back by a missing earlier unit. |
| How can a server handle thousands of connections on port 443? | Established sockets differ by connection tuple. |
| What is MSS vs MTU? | TCP data size vs IP packet size supported by a link/path. |
| Does increasing TCP receive buffer always improve speed? | No; congestion window, bottleneck, RTT and application rate may dominate. |

Useful Linux observations: `ss -tan`, `ss -tin`, `ss -lun`, `ss -ltn`. The `-i` TCP output can expose RTT, congestion window and retransmission information when available. A listener on `127.0.0.1` is not ordinarily reachable directly from other hosts; a listener on a wildcard address may be, depending on routing and filtering.

**Connections:** [[02 - Data Link Layer and Medium Access]] · [[03 - Network Layer]] · [[05 - Application Layer]]

## Related files
- [[01 - Data Communication]]
- [[02 - Data Link Layer and Medium Access]]
- [[03 - Network Layer]]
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

[[04 - Transport Layer#Transport Layer|Go to top]]
