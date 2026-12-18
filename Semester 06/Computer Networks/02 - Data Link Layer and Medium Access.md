---

subject: Computer Networks
Studied: false
revised: 0
Weightage:
Comments:
Links:
---

> Check [[#Related files]]

# Data Link Layer and Medium Access
## 2.1 Data Link Layer Fundamentals
The data link layer provides node-to-node communication across an individual link. It receives network-layer packets, organizes them into frames, controls access to shared media and detects transmission errors. Depending on the protocol, it may also correct errors, retransmit damaged frames and regulate the rate at which frames are sent. Ethernet generally detects corrupted frames and discards them rather than providing reliable delivery; Wi-Fi uses link-layer acknowledgments and retransmissions for many unicast frames.

The logical link control (LLC) and medium access control (MAC) sublayers are a common IEEE 802 architectural distinction. LLC provides a common upper interface and protocol multiplexing mechanisms; MAC deals with link addressing, framing and access to the medium. Actual Ethernet II frames commonly identify the upper protocol directly through EtherType.

### 2.1.1 Framing
Framing separates a continuous stream into recognizable units. Character count framing uses a length field, but corruption of that field can cause synchronization problems. Byte-oriented framing uses reserved flag bytes and escape bytes. Bit-oriented framing uses a distinctive bit pattern as the delimiter. Physical-layer coding violations may also distinguish frame boundaries if the physical encoding permits reserved symbols.

Byte stuffing escapes a flag or escape character occurring inside the payload. Bit stuffing in HDLC-style framing inserts a zero after five consecutive ones in the frame body, so the flag `01111110` cannot accidentally appear in the stuffed body. The receiver removes those inserted zeros. Delimiters themselves are not stuffed.

> [!example]- Apply bit stuffing to the data `01111110111110` using the HDLC rule.
> Original groups: `0 | 111111 | 0 | 11111 | 0`.
> Insert a zero after each run of five ones: `0 | 11111 0 1 | 0 | 11111 0 | 0`.
> Stuffed data: `0111110101111100`. The receiver reverses the operation before checking the original frame content.

### 2.1.2 Error, flow and medium access control
Noise may cause single-bit errors or burst errors. Burst length is measured from the first corrupted bit to the last, including any correct bits in between. Error control is concerned with corruption, loss, duplication and ordering as defined by the particular protocol. Flow control prevents a fast sender from overwhelming a receiver. Medium access control coordinates devices competing for a shared channel. Congestion control, by contrast, protects overloaded network resources and is discussed in [[04 - Transport Layer]].

---
## 2.2 Error Detection and Error Correction
Redundancy allows a receiver to detect or correct certain error patterns. An error-detecting code identifies invalid received codewords but does not necessarily recover the original data. Forward error correction (FEC) uses redundant symbols to reconstruct data without retransmission. Automatic repeat request (ARQ) uses detection, feedback and retransmission. Hybrid ARQ combines error correction and retransmission.

### 2.2.1 Block coding and Hamming distance
A block code maps each $k$-bit dataword to an $n$-bit codeword, adding $r=n-k$ redundant bits. Of the $2^n$ possible bit patterns, at most $2^k$ are valid codewords in a one-to-one encoding. Code rate is $k/n$. A linear binary block code is closed under XOR; a generator matrix produces codewords, and a parity-check matrix can test their validity.

Hamming distance $d(x,y)$ is the number of positions at which two equal-length bit strings differ. It equals the number of ones in $x\oplus y$. Minimum Hamming distance $d_{min}$ is the smallest distance between any distinct valid codewords. For a linear code, it equals the minimum weight of a nonzero codeword.

A code with minimum distance $d_{min}$ guarantees detection of up to $d_{min}-1$ bit errors, or correction of up to $\lfloor(d_{min}-1)/2\rfloor$ bit errors using nearest-codeword decoding. To correct $t$ errors and detect up to $s$ errors (where $s\ge t$) without miscorrecting errors within that guarantee, require $d_{min}\ge t+s+1$.

> [!example]- Find the Hamming distance between `101101` and `111001`. Can a code with minimum distance 4 correct two errors?
> XOR = `010100`, containing two ones; distance = 2. For $d_{min}=4$, guaranteed detection is 3 errors and guaranteed correction is $\lfloor3/2\rfloor=1$ error. Two-error correction is not guaranteed.

A single parity bit makes the total number of ones even (even parity) or odd (odd parity). Single parity detects every odd number of bit flips but misses every even number. Two-dimensional parity arranges bits in rows and columns, and can locate a single-bit error by intersecting the failed row and column. Some multiple-error patterns remain undetected, such as flips at all four corners of a rectangle.

### 2.2.2 Hamming code
A binary Hamming code places parity bits at powers-of-two positions (1, 2, 4, 8, ...), while data fills the remaining positions. The parity bits cover positions whose binary indices have the corresponding bit set. For $m$ data bits and $r$ parity bits, single-error correction requires $2^r\ge m+r+1$ to represent all possible single-bit error positions and the no-error case. The standard Hamming code has minimum distance 3.

For Hamming(7,4), $r=3$, with positions 1, 2 and 4 as parity bits. Using even parity:

| Parity | Positions checked |
|---|---|
| $p_1$ | 1, 3, 5, 7 |
| $p_2$ | 2, 3, 6, 7 |
| $p_4$ | 4, 5, 6, 7 |

At the receiver, recompute the parity of each checked set, producing syndrome bits $s_4s_2s_1$. A nonzero syndrome identifies the erroneous position under the single-error assumption. A zero syndrome indicates no detected error, not absolute proof of correctness.

> [!example]- Encode `1011` with even-parity Hamming(7,4). Correct a bit flip at position 6.
> Number positions from left to right. Put data at 3, 5, 6, 7: `_ _ 1 _ 0 1 1`.
> $p_1=1\oplus0\oplus1=0$; $p_2=1\oplus1\oplus1=1$; $p_4=0\oplus1\oplus1=0$.
> Codeword = `0110011`.
> Received word after position 6 flips = `0110001`.
> $s_1=0$, $s_2=1$, $s_4=1$. Syndrome `110` is decimal 6, so flip position 6 back to 1. Extract positions 3, 5, 6, 7 to recover `1011`.

Extended Hamming code adds an overall parity bit to raise the minimum distance to 4 and supports SECDED (single-error correction, double-error detection). With a nonzero syndrome and odd overall parity, a single error in the original Hamming portion can be corrected; with zero syndrome and odd overall parity, the overall parity bit is the suspected error. Nonzero syndrome with even overall parity indicates a detected double error under the assumed error bound. Plain Hamming decoding cannot safely distinguish all double errors from single errors.

### 2.2.3 Cyclic redundancy check (CRC)
CRC treats a bit string as polynomial coefficients over GF(2). Binary polynomial addition and subtraction both use XOR, with no carry or borrow. Let $D(x)$ be the data polynomial and $G(x)$ be a degree-$r$ generator polynomial whose leading and constant coefficients are 1. Append $r$ zeros to the data and divide by $G(x)$ using modulo-2 long division. Append the resulting $r$-bit remainder instead of the zeros.

The transmitted codeword is $T(x)=x^rD(x)+R(x)$, where $R(x)=x^rD(x)\bmod G(x)$. Consequently, $T(x)\bmod G(x)=0$. The receiver divides the received codeword by the same generator; a nonzero remainder signals a detected error. Real CRC algorithms may specify initial values, reflected bit ordering and final XOR conventions; use the textbook zero-initialized convention unless a problem states otherwise.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[Dataword] --> B[Append r zeros]
    B --> C[Modulo-2 division by generator]
    C --> D[Append remainder to original data]
    D --> E[Transmit codeword]
    E --> F[Receiver divides by same generator]
    F --> G{Remainder zero?}
    G -->|Yes| H[Accept: no detected error]
    G -->|No| I[Reject or request retransmission]
```

> [!example]- Compute the CRC for data `1101011011` and generator `10011`.
> Generator degree = 4. Append four zeros: `11010110110000`.
> Modulo-2 division can be performed by XORing the aligned generator whenever the current leading bit is 1.
> ```text
> 11010110110000
> 10011000000000 XOR
> --------------
> 01001110110000
> 01001100000000 XOR
> --------------
> 00000010110000
> 00000010011000 XOR
> --------------
> 00000000101000
> 00000000100110 XOR
> --------------
> 00000000001110
> ```
> Remainder = `1110`. Transmitted codeword = `11010110111110`. Dividing it by `10011` gives zero remainder.

A degree-$r$ generator with nonzero constant term detects all burst errors of length at most $r$. A generator containing factor $(x+1)$ detects every odd number of bit errors. Detection of two-bit errors depends on the generator and frame length. For suitably chosen CRCs and random longer error patterns, the probability of an undetected error is approximately $2^{-r}$; this is not a guarantee for deliberate or correlated errors. CRC is not a cryptographic integrity mechanism, because an attacker can recompute it.

### 2.2.4 Internet checksum
A common checksum sums fixed-width words using one's-complement arithmetic, wraps carries around to the least significant bit and complements the result. The receiver adds all words including the checksum and expects all ones under this convention. IPv4 uses a header checksum; TCP and UDP use a checksum covering their transport content and a pseudo-header. Checksums are cheap but generally weaker than a well-chosen CRC for many structured error patterns.

> [!example]- Calculate an illustrative 8-bit one's-complement checksum of `10011001` and `11100010`.
> Hexadecimal sum $0x99+0xE2=0x17B$. End-around carry gives $0x7B+1=0x7C$. Complement = $0x83$ (`10000011`). Receiver addition of the two words and checksum gives $0xFF$ after carry wrapping.

---
## 2.3 Flow Control and ARQ
The simplest reliable protocol transmits one frame at a time and uses feedback. More efficient protocols pipeline frames. All ARQ designs require assumptions about bounded sequence spaces, delayed duplicates, timeouts and acknowledgments. A positive acknowledgment (ACK) confirms receipt according to the protocol; a negative acknowledgment (NAK) may explicitly request retransmission but is not mandatory. A timer detects missing feedback even if both data and acknowledgments can be lost.

### 2.3.1 Stop-and-Wait and Stop-and-Wait ARQ
In basic Stop-and-Wait flow control, the sender transmits one frame, waits for a receiver response, then transmits the next. Stop-and-Wait ARQ adds error detection, acknowledgments, timers and alternating sequence numbers 0 and 1 to distinguish retransmissions from new frames. After receiving a valid expected frame, the receiver delivers it once and acknowledges it. If an ACK is lost, the sender retransmits after timeout; the receiver recognizes the duplicate and acknowledges again without delivering duplicate data.

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>R: Frame 0
    R-->>S: ACK 1 (expects 1)
    S->>R: Frame 1
    Note over S,R: ACK 0 lost
    R--xS: ACK 0
    Note over S: Timer expires
    S->>R: Frame 1 again
    Note over R: Duplicate; discard payload
    R-->>S: ACK 0
    S->>R: Frame 0
```

This diagram uses ACK numbers indicating the next expected frame. Some textbooks instead acknowledge the received frame number; the semantics must be stated consistently. Stop-and-Wait has a sender window of 1 and receiver window of 1.

Let transmission time be $T_t=L/R$, one-way propagation time $T_p$, and ACK transmission time $T_a$. Ignoring processing, errors and queuing, utilization $U=T_t/(T_t+2T_p+T_a)$. For negligible ACK transmission time, $a=T_p/T_t$ gives $U=1/(1+2a)$. Effective throughput is approximately $UR$ for full-size data frames without other overhead.

> [!example]- A 1 Mbps link sends 1000-bit frames with one-way propagation delay 10 ms. Find Stop-and-Wait utilization.
> $T_t=1000/10^6=1$ ms. $a=10$. $U=1/(1+20)=1/21\approx4.76\%$. Throughput is about 47.6 kbps, ignoring ACK transmission and other overhead. The link spends most of the cycle waiting for feedback.

### 2.3.2 Sliding window
A sliding window permits multiple unacknowledged frames. The sender maintains a range of sequence numbers that may be outstanding; as acknowledgments arrive, the window advances. The receiver window describes sequence numbers that the receiver is prepared to accept. With $m$ sequence bits, numbering wraps modulo $2^m$.

In an ideal error-free model with negligible ACK size, sender window $W$ yields $U=\min(1,W/(1+2a))$. For full utilization choose $W\ge\lceil1+2a\rceil$. If the window is expressed in bytes rather than frames, the bandwidth-delay product offers a useful approximation. A larger window does not create bandwidth; it prevents waiting for feedback from leaving the channel idle.

> [!example]- Using the previous 1 Mbps link, find the minimum window needed for continuous transmission.
> $1+2a=21$, so at least 21 frames must be permitted in flight in this ideal model. A window of 10 gives utilization $10/21\approx47.6\%$.

### 2.3.3 Go-Back-N ARQ (GBN)
GBN allows multiple outstanding frames but its basic receiver accepts only the next expected sequence number. ACKs are cumulative: ACK $n$ may mean all frames through $n-1$ have been accepted, depending on convention. Out-of-order frames are discarded. When the oldest outstanding frame times out, the sender retransmits that frame and all later outstanding frames. A common implementation uses one timer for the oldest unacknowledged frame.

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>R: Frame 0
    R-->>S: ACK 1
    S-xR: Frame 1 lost
    S->>R: Frame 2
    R-->>S: ACK 1 (discard 2)
    S->>R: Frame 3
    R-->>S: ACK 1 (discard 3)
    Note over S: Timeout for frame 1
    S->>R: Frame 1
    S->>R: Frame 2
    S->>R: Frame 3
    R-->>S: ACK 4
```

With $m$ sequence bits, basic GBN has $W_s\le2^m-1$ and $W_r=1$. If the sender window could span the entire sequence space, after receiving a full cycle the receiver could confuse retransmitted old frames with new ones when ACKs are lost. Cumulative ACKs can recover from loss of individual ACKs if a later ACK covers them. GBN is simpler than Selective Repeat but wastes bandwidth when an early frame in a large window is lost.

### 2.3.4 Selective Repeat ARQ (SR)
SR accepts and buffers valid out-of-order frames within its receiver window. It acknowledges received frames individually (or communicates equivalent selective information). The sender retransmits only missing or timed-out frames. The receiver delivers buffered frames to the upper layer in sequence when the gap is filled. SR usually requires more receiver memory, more complex bookkeeping and per-frame timers or equivalent mechanisms.

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>R: Frame 0
    R-->>S: ACK 0
    S-xR: Frame 1 lost
    S->>R: Frame 2
    R-->>S: ACK 2 (buffer)
    S->>R: Frame 3
    R-->>S: ACK 3 (buffer)
    Note over S: Timeout for frame 1
    S->>R: Frame 1
    R-->>S: ACK 1
    Note over R: Deliver 1, 2, 3 in order
```

For the usual symmetric SR design, $W_s=W_r=W\le2^{m-1}$. More generally the combined sender and receiver window sizes must fit within the sequence space under the basic model. If old and new receive windows overlap ambiguously after wraparound, an old retransmission could be mistaken for new data.

> [!example]- With 3-bit sequence numbers, find the maximum sender windows for GBN and symmetric SR. If frames 0–3 are sent and frame 1 is lost, what is retransmitted?
> Sequence space = 8. GBN allows up to 7; symmetric SR allows up to 4. In GBN, assuming 0 was acknowledged and 2 and 3 were discarded, the sender retransmits 1, 2 and 3 on timeout. SR buffers 2 and 3 and retransmits only 1 if the ACKs for the others arrive.

| Property | Stop-and-Wait | Go-Back-N | Selective Repeat |
|---|---|---|---|
| Sender window | 1 | Up to $2^m-1$ | Up to $2^{m-1}$ (symmetric) |
| Receiver window | 1 | 1 | Multiple frames |
| Out-of-order reception | Reject | Reject | Buffer within window |
| Retransmission | Single outstanding frame | Missing frame and subsequent outstanding frames | Missing frames only |
| Complexity | Low | Moderate | Higher |
| Long-delay link utilization | Often poor | Good with sufficient window | Good with sufficient window |

TCP is not exactly either textbook GBN or SR. It uses byte sequence numbers, cumulative acknowledgments and optionally selective acknowledgment information, along with adaptive retransmission and congestion control.

### 2.3.5 Piggybacking
In bidirectional data exchange, an acknowledgment can be included in the header of an outgoing data frame rather than transmitted separately. This is piggybacking. It reduces overhead and shared-medium contention. A receiver must not wait indefinitely for outgoing data: a bounded ACK timer sends a standalone acknowledgment if necessary. Delaying ACKs too long increases latency and can cause unnecessary retransmission.

---
## 2.4 Medium Access Control
When multiple stations share a transmission medium, simultaneous transmissions may interfere. MAC protocols determine how access is coordinated. Random access uses contention rather than fixed turn assignments. Controlled access includes reservation, polling and token passing. Channelization divides resources by frequency, time, codes or other dimensions. A collision is a reception failure caused by overlapping transmissions under the model; not every frame loss is a collision.

### 2.4.1 Pure ALOHA
A station transmits whenever it has data. If acknowledgment does not arrive, it waits a random time before retransmitting. Under the classical equal-frame-length Poisson offered-load model, a frame of duration $T$ collides with any transmission starting within $T$ before or after its start. Vulnerable period is $2T$. Let $G$ be the average number of transmission attempts per frame time, including retransmissions. The probability of no competing attempt in the vulnerable interval is $e^{-2G}$. Normalized successful throughput is $S=Ge^{-2G}$.

Differentiating yields $dS/dG=e^{-2G}(1-2G)=0$ at $G=0.5$. Maximum throughput is $S_{max}=1/(2e)\approx0.184$ (18.4% of the channel's frame-rate capacity). This is an idealized theoretical result, not a universal measured throughput.

### 2.4.2 Slotted ALOHA
Slotted ALOHA divides time into slots of one frame duration and allows transmission only at slot boundaries. Overlapping frames occur only when multiple stations choose the same slot. Vulnerable period reduces to $T$. Under the same model, $S=Ge^{-G}$ and maximum throughput occurs at $G=1$, giving $1/e\approx36.8\%$. Slot synchronization is required. Slotted ALOHA improves maximum efficiency but still wastes idle slots and slots with collisions.

> [!example]- In the ALOHA model with $G=0.5$, calculate throughput for Pure and Slotted ALOHA.
> Pure: $0.5e^{-1}\approx0.1839$.
> Slotted: $0.5e^{-0.5}\approx0.3033$.
> If raw channel capacity is 1000 frames/s, these correspond to about 184 and 303 successful frames/s under the stated assumptions.

### 2.4.3 Carrier Sense Multiple Access (CSMA)
CSMA listens to the medium before transmitting. Carrier sensing reduces avoidable collisions but cannot eliminate them because signals take time to propagate. Two distant stations may both sense an idle channel before either station's signal reaches the other.

- 1-persistent CSMA: transmit immediately when the medium is idle; continue sensing while busy. Multiple waiting stations may collide when it becomes idle.
- Nonpersistent CSMA: if busy, wait a random interval before sensing again. This reduces synchronized attempts but may waste idle time.
- p-persistent CSMA: on a slotted idle medium, transmit with probability $p$, otherwise defer to a later slot according to the protocol.

### 2.4.4 CSMA with Collision Detection (CSMA/CD)
Legacy shared half-duplex Ethernet uses CSMA/CD. A station senses the medium, transmits if permitted, monitors for collision while transmitting, sends a jam signal if collision is detected, aborts and retries after binary exponential backoff. After the $i$th collision, classical Ethernet chooses a random number of slot times from $0$ to $2^{\min(i,10)}-1$; after 16 unsuccessful transmission attempts it reports failure. The exact timing follows Ethernet's MAC rules.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[Frame ready] --> B{Medium idle?}
    B -->|No| B
    B -->|Yes| C[Transmit and monitor]
    C --> D{Collision detected?}
    D -->|No| E[Complete transmission]
    D -->|Yes| F[Jam and abort]
    F --> G{Retry limit reached?}
    G -->|Yes| H[Report failure]
    G -->|No| I[Random exponential backoff]
    I --> B
```

For worst-case collision detection, the sending station must still be transmitting when a collision indication can return from the far end. If maximum one-way propagation delay is $T_p$, require $T_t\ge2T_p$ and hence minimum frame length $L_{min}\ge2T_pR$ in the simplified model. Actual Ethernet standards include other timing constraints. In classic 10 Mbps Ethernet, the slot time is 512 bit times and the minimum MAC frame size is 64 bytes.

> [!example]- A shared 10 Mbps network has maximum one-way propagation delay 25 microseconds. Find the theoretical minimum frame length.
> $L_{min}=2(25\times10^{-6})(10^7)=500$ bits. This is 62.5 bytes, rounded upward to 63 bytes for whole-byte framing. Classical Ethernet uses a minimum of 64 bytes under its specified timing rules.

Modern switched full-duplex Ethernet normally has no collisions and does not use CSMA/CD. Collision detection is unsuitable for ordinary Wi-Fi because receiving a weak remote signal while transmitting a much stronger local signal is difficult and stations may be hidden from one another.

### 2.4.5 CSMA with Collision Avoidance (CSMA/CA)
The syllabus lists `CDMA/CA`; the standard Wi-Fi contention protocol is CSMA/CA, while CDMA is a separate channelization method. Both are covered here.

In basic IEEE 802.11 distributed contention, a station senses the medium, waits the applicable interframe interval, selects a random backoff when required and decrements its counter in idle slots. If another transmission begins, the counter freezes and later resumes according to the access rules. When it reaches zero, the station transmits. Many unicast frames receive a link ACK after a short interframe space (SIFS). Absence of the ACK may trigger retransmission with an increased contention window. QoS variants use different contention parameters for different traffic categories.

A hidden terminal occurs when A and C cannot hear each other but both can reach B. They may transmit simultaneously and collide at B. RTS/CTS (Request to Send/Clear to Send) optionally reserves airtime: nodes hearing the duration information defer through a virtual carrier-sense timer called NAV. It reduces certain hidden-terminal collisions but adds overhead and does not eliminate every collision. An exposed terminal senses a nearby transmission and defers even though another spatially separated transmission could potentially succeed.

```mermaid
sequenceDiagram
    participant A as Station A
    participant B as Access point
    participant C as Hidden station C
    A->>B: RTS with duration
    B-->>A: CTS
    B-->>C: CTS heard; set NAV
    A->>B: DATA
    B-->>A: ACK
    Note over C: May contend again after reservation
```

| CSMA/CD | CSMA/CA |
|---|---|
| Detects collision during transmission | Tries to avoid collisions before transmission |
| Shared legacy Ethernet | Contention-based Wi-Fi |
| Jam signal and exponential backoff | Random backoff, ACKs and optional RTS/CTS |
| Sender can detect many collisions directly | Loss inferred from missing expected ACK or other feedback |

---
## 2.5 Code Division Multiple Access (CDMA)
CDMA allows simultaneous users to share a frequency band by spreading their data with different codes. In an ideal synchronous binary model, each user's bit is represented by $+1$ or $-1$ and multiplied by a chip sequence of values $\pm1$. The channel sums the users' transmitted chips. A receiver correlates the combined sequence with its target code. Orthogonal codes satisfy $c_i\cdot c_j=0$ for $i\ne j$ and $c_i\cdot c_i=N$ for length $N$. The recovered bit value is $(r\cdot c_i)/N$ under perfect synchronization and no noise. Real CDMA systems face nonideal correlations, timing offsets and power imbalance.

> [!example]- User A has code $(1,1,-1,-1)$, B has code $(1,-1,1,-1)$. A sends $+1$ and B sends $-1$. Recover both bits.
> A transmits $(1,1,-1,-1)$; B transmits $(-1,1,-1,1)$.
> Combined received sequence $r=(0,2,-2,0)$.
> $r\cdot c_A=0+2+2+0=4$; divide by 4 to get $+1$.
> $r\cdot c_B=0-2-2+0=-4$; divide by 4 to get $-1$.
> The same physical channel carries both users; correlation separates them in this ideal model.

Walsh codes can be constructed recursively using a Hadamard matrix: $H_1=[1]$ and $H_{2n}=\begin{bmatrix}H_n&H_n\\H_n&-H_n\end{bmatrix}$. Orthogonal rows can serve as spreading codes in a synchronized system. Near-far interference arises when a strong user's received power overwhelms weaker users; power control and receiver design mitigate it.

---
## 2.6 Exam and Interview Revision
### Common theory and numerical questions
- Compare detection, correction and retransmission; calculate minimum distance and Hamming parity bits.
- Construct a Hamming code, calculate syndrome, perform CRC division and calculate checksum.
- Explain Stop-and-Wait, GBN and SR with lost frame/ACK timelines and derive sequence-space limits.
- Calculate utilization, required window and throughput given frame size and propagation delay.
- Derive maximum throughput of both ALOHA variants and explain vulnerable periods.
- Explain CSMA variants, CSMA/CD and minimum frame size; describe hidden/exposed terminals and RTS/CTS.
- Encode and decode an ideal orthogonal CDMA example.

### Interview checks
| Question | Key answer |
|---|---|
| Why can a CRC miss an error? | An error polynomial divisible by the generator produces zero remainder. |
| CRC vs checksum vs hash? | Error detection algorithms with different properties; a cryptographic hash is designed for adversarial resistance, but authentication needs a trusted expected value or MAC/signature. |
| Why use sequence numbers? | Distinguish new data from duplicates and support ordered delivery. |
| Why does a window improve throughput? | Pipelining keeps the channel busy while acknowledgments travel back. |
| Does an ACK guarantee the application processed data? | Generally no; it confirms receipt at the relevant protocol layer. |
| Why does SR need a smaller maximum window than GBN? | Its acceptance window permits out-of-order data and must avoid ambiguity after sequence wraparound. |
| Why don't modern Ethernet switches use CSMA/CD? | Normal full-duplex point-to-point links do not contend for a shared collision medium. |
| Why does Wi-Fi use ACKs at the link layer if TCP is reliable? | Local recovery can be faster and prevents wireless errors from unnecessarily reaching end-to-end recovery. |
| Is CSMA/CA collision-free? | No; it reduces collisions through sensing and randomization. |

**Connections:** [[01 - Data Communication]] · [[03 - Network Layer]] · [[04 - Transport Layer]]

## Related files
- [[01 - Data Communication]]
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

[[02 - Data Link Layer and Medium Access#Data Link Layer and Medium Access|Go to top]]
