---

subject: Computer Networks
Studied: false
revised: 0
Weightage:
Comments:
Links:
---

> Check [[#Related files]]

# Network Layer
## 3.1 Network Layer Fundamentals
The network layer provides logical addressing and delivery of packets across interconnected networks. Unlike the data link layer, which handles a single link, the network layer allows hosts on different networks to communicate through intermediate routers. IP provides a connectionless, best-effort datagram service: it does not guarantee delivery, ordering, duplication prevention or bandwidth. Reliability, where required, is usually implemented above IP.

Routing determines paths through a network. Forwarding is the per-packet action of choosing an outgoing interface and next hop. The control plane learns or computes routes and constructs forwarding state; the data plane uses this state to forward packets. A router may employ software or hardware acceleration for these operations.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart LR
    A[Source host] --> R1[Router 1]
    R1 --> R2[Router 2]
    R2 --> B[Destination host]
    R1 -.-> C[Alternate route]
    C -.-> R2
```

---
## 3.2 Switching
Switching moves information from an input to an appropriate output. Three classical communication switching techniques are circuit, message and packet switching.

### 3.2.1 Circuit switching
A circuit-switched network establishes a path and reserves resources before communication. Setup is followed by data transfer and teardown. Traditional telephone circuits illustrate the idea. A reserved capacity can provide predictable service and avoids ordinary per-packet contention for that allocation, but resources may be wasted while the sender is idle. Blocking can occur if insufficient resources exist for a new circuit. Circuit switching can use time or frequency division to support multiple simultaneous circuits.

### 3.2.2 Message switching
In message switching, each intermediate node receives and stores the complete message before forwarding it. No dedicated circuit is required. A message may wait in a queue until the next link becomes available. Long messages require substantial buffer space and may create excessive latency. Classical message switching is not the normal forwarding model of IP routers.

### 3.2.3 Packet switching
A message is divided into packets, each carrying forwarding information. Intermediate devices forward packets using shared network resources. Packetization enables statistical multiplexing, pipelining and shorter blocking intervals, but creates header overhead, variable queuing delay and possible loss.

Datagram packet switching treats packets independently; each router selects a next hop according to its forwarding table. Packets can arrive out of order if routes or queuing differ. IP is the principal example. Virtual-circuit packet switching establishes a logical path or forwarding state before transfer, and packets carry a short connection or label identifier. A virtual circuit need not reserve dedicated bandwidth. Technologies such as ATM use virtual circuits; MPLS uses label-switched paths and is conceptually related, not identical to a traditional circuit.

| Feature | Circuit | Message | Datagram packet | Virtual circuit packet |
|---|---|---|---|---|
| Setup | Required | Not required | Not required | Normally required |
| Unit | Continuous circuit data | Whole message | Packet | Packet with logical path ID |
| Resource reservation | Classical model yes | No | No | Optional |
| Delay | Predictable after setup | Potentially high | Variable | Depends on design |
| Path | Fixed during circuit | Per message | May vary per packet | Normally follows established path |

> [!example]- A 12,000-bit message crosses 3 store-and-forward links of 1 Mbps. Compare message switching with packet switching using 3 packets of 4000 bits each, ignoring all headers and other delays.
> Message switching: $3\times12000/10^6=36$ ms.
> Packet switching with pipelining: $(3+3-1)\times4000/10^6=20$ ms.
> Packetization allows successive links to work simultaneously. Real packet headers increase the transmitted size.

---
## 3.3 IPv4 Logical Addressing
An IPv4 address is a 32-bit value normally written as four decimal octets, e.g. `192.0.2.25`. An address assigned to an interface provides information about its location in the IP addressing topology. A device can have multiple interfaces and multiple addresses; an IP address does not permanently identify a physical device.

### 3.3.1 Classful addressing and CIDR
Historically, classful addressing divides unicast addresses into fixed network and host portions based on leading bits.

| Class | First octet | Default mask | Purpose |
|---|---|---|---|
| A | 0–127 (ordinary historical networks 1–126) | /8, 255.0.0.0 | Large unicast networks |
| B | 128–191 | /16, 255.255.0.0 | Medium unicast networks |
| C | 192–223 | /24, 255.255.255.0 | Small unicast networks |
| D | 224–239 | Not applicable | Multicast |
| E | 240–255 | Not applicable | Reserved/special use |

Classful addressing wasted addresses because allocation sizes were coarse. Classless Inter-Domain Routing (CIDR) represents a prefix as `address/prefix_length`, where the prefix length gives the number of leading network bits. Contemporary routing uses prefixes rather than classful assumptions. For `/p`, there are $2^{32-p}$ addresses in the block. A conventional subnet with a broadcast address has $2^{32-p}-2$ assignable host addresses. Exceptions include `/31` point-to-point links (both addresses usable) and `/32` host routes.

A subnet mask has ones in the network positions and zeros in the host positions. Network address = IP bitwise AND mask. Directed broadcast address = network address with all host bits set to 1. First and last conventional assignable host addresses are network + 1 and broadcast - 1.

> [!example]- Find the subnet details for `192.168.10.77/26`.
> Mask: `255.255.255.192`. The last octet mask is `11000000`. Block size = 64. The octet 77 is in the interval 64–127.
> Network: `192.168.10.64`; broadcast: `192.168.10.127`.
> Usable hosts: `192.168.10.65`–`192.168.10.126`, count 62.
> The network is not `192.168.10.0/24`; the supplied mask determines the actual prefix.

### 3.3.2 Subnetting, VLSM and supernetting
Subnetting borrows host bits from an existing network prefix to form smaller prefixes. Borrowing $s$ bits creates $2^s$ equal subnets under modern subnetting conventions. Fixed-length subnet masking (FLSM) uses the same prefix length for each subnet. Variable-length subnet masking (VLSM) allocates differently sized prefixes according to host requirements, preferably allocating larger aligned blocks first.

> [!example]- Divide `192.168.1.0/24` into at least 6 equal subnets. Find mask and capacity.
> Borrow 3 bits since $2^3=8\ge6$. New prefix `/27`, mask `255.255.255.224`. Each block contains 32 addresses and 30 conventional usable hosts. Network addresses in last octet are 0, 32, 64, 96, 128, 160, 192 and 224.

> [!example]- Allocate subnets inside `10.0.0.0/24` for 100, 50, 25 and 10 hosts using VLSM.
> 100 hosts require 128 addresses (`/25`): `10.0.0.0/25`, usable .1–.126.
> 50 hosts require 64 (`/26`): `10.0.0.128/26`, usable .129–.190.
> 25 hosts require 32 (`/27`): `10.0.0.192/27`, usable .193–.222.
> 10 hosts require 16 (`/28`): `10.0.0.224/28`, usable .225–.238.
> Remaining block: `10.0.0.240/28`. All allocated blocks start at valid prefix boundaries and do not overlap.

Supernetting or route aggregation combines contiguous, correctly aligned prefixes into a shorter prefix when they share the necessary leading bits and can be routed appropriately. Aggregation reduces routing table size but may obscure individual failures, so more-specific routes can be advertised where necessary. A `/p` prefix starts at an address whose final $32-p$ bits are zero.

> [!example]- Aggregate `192.168.0.0/24`, `192.168.1.0/24`, `192.168.2.0/24` and `192.168.3.0/24`.
> The first 22 bits are common and the four /24 blocks are contiguous and aligned. Summary: `192.168.0.0/22`, mask `255.255.252.0`. It covers exactly 1024 addresses from `192.168.0.0` to `192.168.3.255`.

### 3.3.3 Special IPv4 address ranges
| Prefix / address | Use |
|---|---|
| `10.0.0.0/8` | Private use |
| `172.16.0.0/12` | Private use (172.16–172.31) |
| `192.168.0.0/16` | Private use |
| `127.0.0.0/8` | Loopback; commonly `127.0.0.1` |
| `169.254.0.0/16` | IPv4 link-local autoconfiguration |
| `0.0.0.0` | Unspecified address; `0.0.0.0/0` is default route |
| `255.255.255.255` | Limited local broadcast |
| `224.0.0.0/4` | IPv4 multicast |
| `100.64.0.0/10` | Shared address space for carrier-grade NAT |
| `192.0.2.0/24`, `198.51.100.0/24`, `203.0.113.0/24` | Documentation examples |

Public IP addressing is distinct from reachability: a public address may be filtered or not advertised. Private prefixes are not globally routed on the public Internet, although private networks can be interconnected by VPNs. A host may have link-local connectivity when DHCP fails, but a link-local address is not a general replacement for routed Internet access.

### 3.3.4 IPv4 packet format
The base IPv4 header is 20 bytes, extending up to 60 bytes with options. The Internet Header Length (IHL) counts 32-bit words. Total Length includes header and payload and is 16 bits. The Differentiated Services field carries DSCP and ECN information. Identification, flags and fragment offset support fragmentation. TTL is decremented at routers to limit loops. Protocol identifies upper-layer content, e.g. TCP 6, UDP 17, ICMP 1. Header checksum covers only the IPv4 header, and routers update it when modifying TTL. Source and destination addresses are 32 bits each.

```text
  0                   1                   2                   3
  0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1
 +-------+-------+---------------+-------------------------------+
 |Version|  IHL  |   DSCP / ECN  |         Total Length          |
 +-------------------------------+-----+-------------------------+
 |         Identification        |Flags|     Fragment Offset     |
 +---------------+---------------+-------------------------------+
 |      TTL      |    Protocol   |        Header Checksum        |
 +---------------------------------------------------------------+
 |                        Source Address                         |
 +---------------------------------------------------------------+
 |                      Destination Address                      |
 +---------------------------------------------------------------+
 |                     Options / Padding (if any)                |
 +---------------------------------------------------------------+
```

### 3.3.5 IPv4 fragmentation and MTU
MTU is the maximum network-layer packet size a link can carry without IP fragmentation. Ethernet commonly uses a 1500-byte IP MTU. If an IPv4 packet exceeds the outgoing MTU and DF (Don't Fragment) is clear, a router may fragment it. Each fragment has its own IPv4 header, the same identification as required for reassembly, an offset in 8-byte units, and MF (More Fragments) set except on the final fragment. All nonfinal fragment payload sizes must be multiples of 8 bytes. The destination reassembles fragments; routers normally do not reassemble transit fragments.

> [!example]- Fragment a 4000-byte IPv4 packet (20-byte header, no options) for an MTU of 1500 bytes.
> Payload = 3980 bytes. Maximum nonfinal fragment payload = $8\lfloor(1500-20)/8\rfloor=1480$ bytes.
>
> | Fragment | Payload | Total length | Offset (8-byte units) | MF |
> |---|---:|---:|---:|---:|
> | 1 | 1480 | 1500 | 0 | 1 |
> | 2 | 1480 | 1500 | 185 | 1 |
> | 3 | 1020 | 1040 | 370 | 0 |
>
> The original 3980-byte payload is recovered by ordering fragments according to offsets. Losing any fragment generally prevents complete reassembly.

If DF is set and forwarding requires fragmentation, a router drops the packet and normally sends ICMP Destination Unreachable (fragmentation needed). Path MTU Discovery uses feedback to discover the largest supported size along a path. Packetization-layer PMTUD can probe sizes without relying exclusively on ICMP. MSS (TCP maximum segment size) is a TCP payload limit rather than an IP MTU: for IPv4 with 20-byte IP and TCP headers and MTU 1500, nominal MSS is 1460 bytes.

---
## 3.4 IPv6
IPv6 expands addresses to 128 bits, written as eight groups of four hexadecimal digits. Leading zeros within a group may be omitted and one contiguous run of all-zero groups may be compressed with `::` (only once per address). Prefix lengths use CIDR notation. For example, `2001:0db8:0000:0000:0000:0000:0000:0042` can be written `2001:db8::42`. IPv6 does not have broadcast addresses; it uses multicast and other addressing modes.

### 3.4.1 Address types and configuration
Unicast addresses identify interfaces; multicast addresses identify groups; anycast uses a unicast-format address assigned to multiple interfaces with routing choosing an appropriate instance. Global unicast addresses are generally drawn from `2000::/3` in common deployment. Link-local addresses use `fe80::/10` and are valid on the local link. Unique local addresses use `fc00::/7` (locally generated addresses typically begin `fd`). `::1` is loopback, `::` is unspecified, `ff00::/8` is multicast, and `2001:db8::/32` is for documentation.

A typical LAN subnet uses `/64`, leaving 64 bits for interface identification. SLAAC (Stateless Address Autoconfiguration) uses Router Advertisements to learn prefix and other information and construct addresses. Interface identifiers may be generated using stable or temporary privacy mechanisms rather than embedding hardware MACs. Duplicate Address Detection checks tentative addresses. DHCPv6 can supply addresses and/or other configuration depending on deployment; IPv6 default router discovery is normally provided by Router Advertisements, not DHCPv6.

> [!example]- Compress `2001:0db8:0000:0000:004a:0000:0000:0001`.
> Remove leading zeros: `2001:db8:0:0:4a:0:0:1`. Two zero runs tie in length; canonical notation compresses the first: `2001:db8::4a:0:0:1`. Using `::` twice would make the number of omitted groups ambiguous.

### 3.4.2 IPv6 packet format and differences
IPv6 has a fixed 40-byte base header: Version (4 bits), Traffic Class (8), Flow Label (20), Payload Length (16), Next Header (8), Hop Limit (8), Source Address (128) and Destination Address (128). Extension headers can carry optional information. Next Header identifies an extension header or upper-layer protocol. Payload Length counts bytes after the base header in ordinary packets. Hop Limit replaces TTL; there is no base-header checksum. Routers do not fragment IPv6 packets; a source can use a Fragment extension header if needed after determining suitable size. Every IPv6 link must support an MTU of at least 1280 bytes at the IPv6 layer.

| IPv4 | IPv6 |
|---|---|
| 32-bit addresses | 128-bit addresses |
| Variable 20–60 byte header | Fixed 40-byte base header |
| Header checksum | No base-header checksum |
| Routers can fragment if permitted | Only source fragments |
| Broadcast supported | Multicast instead of broadcast |
| ARP for IPv4-to-link address | Neighbor Discovery using ICMPv6 |
| DHCP or manual configuration | SLAAC, DHCPv6 and/or manual configuration |

IPv6 is not automatically encrypted or immune to attacks. IPsec can be used with either version. Transition mechanisms include dual stack (run both versions), tunneling one protocol through another network, and translation such as NAT64 together with DNS64 for certain IPv6-only clients accessing IPv4 services. A dual-stack application may race or prioritize available address families to reduce connection delays.

---
## 3.5 Address Mapping and Host Configuration
### 3.5.1 ARP (Address Resolution Protocol)
ARP resolves a known IPv4 next-hop address to a link-layer address on a local network, usually Ethernet. If the mapping is absent in its ARP cache, a host broadcasts an ARP Request asking which interface owns the target IPv4 address. The target normally replies by unicast with its link address. The sender caches the mapping for a limited time and uses it to construct frames. ARP requests are not routed as ordinary IP packets.

```mermaid
sequenceDiagram
    participant A as Host A
    participant L as Local Ethernet LAN
    participant B as Host B
    A->>L: Broadcast ARP Request: Who has 192.168.1.20?
    L->>B: Request reaches B
    B-->>A: ARP Reply: 192.168.1.20 is at MAC B
    Note over A: Cache mapping
    A->>B: Ethernet frame addressed to MAC B
```

ARP fields include hardware type, protocol type, address lengths, operation, sender hardware/protocol addresses and target hardware/protocol addresses. An ARP announcement can inform peers of an address mapping; ARP probing can help detect IPv4 conflicts. Proxy ARP is a router or other device responding on behalf of another address in certain configurations. ARP is not authenticated by default; forged responses may poison caches. Switch protections such as Dynamic ARP Inspection, when configured correctly, can help mitigate this risk.

IPv6 Neighbor Discovery uses ICMPv6 Neighbor Solicitation and Neighbor Advertisement, plus Router Solicitation/Advertisement and Redirect messages. It supports address resolution, router discovery, reachability detection and duplicate-address detection. Solicited-node multicast avoids conventional ARP-style broadcast. Do not block all ICMPv6 indiscriminately; essential IPv6 functions depend on it.

### 3.5.2 RARP and BOOTP
Reverse ARP obtains a protocol address from a known hardware address. Historically a diskless device broadcast a request and a server provided its IPv4 address. RARP required a server reachable on the local link and did not provide rich configuration.

BOOTP (Bootstrap Protocol) uses UDP, typically server port 67 and client port 68, to supply address, boot server and boot file information. BOOTP relay agents allow messages to cross routers. It is primarily associated with static configuration and network bootstrapping. DHCP extends BOOTP's message format and configuration capabilities with dynamic address leasing and additional options. RARP and traditional BOOTP are mainly legacy exam topics rather than the usual modern workstation configuration approach.

### 3.5.3 DHCP (Dynamic Host Configuration Protocol)
DHCPv4 supplies a client with an IPv4 address and configuration such as subnet mask, default router, DNS servers and lease duration. The classical initial exchange is DORA: Discover, Offer, Request, Acknowledge. A client initially lacking an address may send a broadcast from `0.0.0.0:68` to `255.255.255.255:67`; replies can be broadcast or unicast depending on message state and flags. A relay forwards client messages to an off-subnet server and identifies the client's subnet.

```mermaid
sequenceDiagram
    participant C as DHCP client
    participant S as DHCP server
    C->>S: DHCPDISCOVER
    S-->>C: DHCPOFFER: proposed address and options
    C->>S: DHCPREQUEST: select offered address
    S-->>C: DHCPACK: confirm lease and configuration
    Note over C: Configure interface and check conflicts as applicable
```

Lease renewal commonly begins at T1 (default around 50% of lease) with the original server; rebinding at T2 (default around 87.5%) may use broadcast to reach available servers. At expiry, a client without a renewed lease must stop using the expired address. DHCPNAK rejects invalid configuration; DHCPDECLINE reports an address conflict; DHCPRELEASE returns a lease. Reservations associate a client identity with a preferred address. DHCP snooping on switches can help prevent unauthorized server replies.

ARP and DHCP are complementary: DHCP supplies IP configuration, ARP discovers the MAC corresponding to a local IPv4 next hop. DNS resolves names and is separate from both.

---
## 3.6 Delivery, Forwarding and ICMP
Direct delivery occurs when the destination is reachable on the same attached network. Indirect delivery requires a next-hop router. A host uses its route table and longest-prefix matching to decide whether a destination is on-link or via a gateway. If no more-specific route exists, the default route is used if configured. The destination IP remains the final host's address; the destination Ethernet MAC on the first hop is the gateway's MAC for indirect delivery.

### 3.6.1 Longest prefix matching
Routing tables hold destination prefixes, next hops, interfaces, metrics and other information. Forwarding selects the most-specific matching prefix, not simply the route with lowest numeric metric across all prefixes. Route selection among candidates for the same prefix may consider source preference/administrative distance, protocol metric and equal-cost multipath. The default route `/0` matches every address but is least specific. Connected routes usually have next hop on-link.

> [!example]- Given these routes, choose the outgoing interface for `10.1.2.130`, `10.1.2.5`, `10.9.1.1` and `8.8.8.8`.
> | Prefix | Interface |
> |---|---|
> | `10.0.0.0/8` | A |
> | `10.1.2.0/24` | B |
> | `10.1.2.128/25` | C |
> | `0.0.0.0/0` | D |
>
> Answers: C, B, A, D respectively. `/25` is more specific than `/24` even if `/24` has a lower routing metric.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[Receive IP packet] --> B{Destination is local router?}
    B -->|Yes| C[Process locally]
    B -->|No| D{TTL or Hop Limit sufficient?}
    D -->|No| E[Drop; ICMP Time Exceeded as applicable]
    D -->|Yes| F[Longest prefix match]
    F --> G{Route exists?}
    G -->|No| H[Drop; unreachable response as applicable]
    G -->|Yes| I[Decrement TTL/Hop Limit; check MTU]
    I --> J[Resolve next hop link address]
    J --> K[Encapsulate and transmit]
```

Forwarding also applies policy, filters and MTU handling where relevant. Routers use optimized data structures such as prefix tries or hardware TCAM for longest-prefix lookup. The routing information base (RIB) contains candidate/selected routing information; the forwarding information base (FIB) contains usable forwarding entries and next-hop resolution.

### 3.6.2 ICMP and diagnostic tools
ICMP carries control, diagnostic and error information; it is carried by IP, not TCP or UDP. IPv4 examples include Echo Request/Reply, Destination Unreachable, Time Exceeded and Parameter Problem. ICMPv6 has corresponding functions plus Neighbor Discovery and Packet Too Big messages. ICMP error generation is restricted in various cases to avoid loops and amplification.

`ping` sends Echo Requests and estimates RTT from replies. Lack of reply can mean filtering, rate limiting, routing failure or host failure, not necessarily that all application traffic is impossible. `traceroute` or Windows `tracert` sends probes with increasing TTL/Hop Limit; routers where it expires may return Time Exceeded. Probe methods vary (UDP, ICMP or TCP); incomplete or inconsistent traces can result from filtering, load balancing or asymmetric paths. Neither tool guarantees that subsequent application traffic follows the same route.

### 3.6.3 Network address translation (NAT)
NAT modifies IP addresses across a boundary; network address and port translation (NAPT/PAT) additionally maps transport ports so multiple internal connections can share one external IPv4 address. A mapping table associates internal and external tuples; return traffic is translated using state. Static mappings and port forwarding can expose selected internal services. NAT helps conserve IPv4 space but complicates end-to-end reachability, protocols carrying addresses in payloads and peer-to-peer communication. NAT is not synonymous with a firewall, even though products often implement both.

---
## 3.7 Unicast Routing Protocols
Unicast routing selects paths to a single destination. Static routing is configured manually and is simple for small stable networks; dynamic routing protocols exchange reachability and adapt to topology changes. An autonomous system (AS) is a network or group of networks under common routing administration and policy. Interior gateway protocols (IGPs) operate within an AS; BGP exchanges reachability between ASes and is also used within an AS for distributing BGP information.

### 3.7.1 Distance-vector routing and Bellman-Ford
A distance-vector router advertises destination distances to neighbors. It updates its estimated cost using the Bellman-Ford relation $D_x(y)=\min_{v\in N(x)}[c(x,v)+D_v(y)]$, where $c(x,v)$ is cost to neighbor $v$. It selects the neighbor offering the least total cost. The router needs neighbor advertisements rather than a complete topology map. Convergence is the process of reaching consistent routing decisions after changes. Transient loops and count-to-infinity can occur when outdated information circulates.

> [!example]- Router A reaches neighbor B with cost 2 and C with cost 5. B advertises destination D at cost 4; C advertises D at cost 2. Find A's best route.
> Via B: $2+4=6$. Via C: $5+2=7$. A chooses B with metric 6. If B's advertised cost later rises to 10, via B becomes 12 and A chooses C with cost 7, assuming valid current information.

Split horizon prevents advertising a route back toward the neighbor from which it was learned. Poison reverse advertises it back with an infinite metric. Triggered updates communicate changes promptly. These techniques reduce certain routing loops but cannot prevent all transient loops in arbitrary topologies.

RIP (Routing Information Protocol) is a distance-vector IGP using hop count. A usable route has at most 15 hops; 16 means unreachable. RIPv2 supports classless prefixes, unlike RIPv1, and uses UDP port 520. It typically sends periodic updates and triggered changes. Its simplicity is useful pedagogically but hop count ignores bandwidth and it scales poorly compared with modern link-state designs. RIPng is the IPv6 variant.

### 3.7.2 Link-state routing and Dijkstra
A link-state router discovers neighbors, measures or assigns link costs, originates link-state advertisements (LSAs) and floods them within the appropriate scope. Routers in a common area construct a link-state database (LSDB) and independently run shortest-path-first (Dijkstra) to derive routes. Sequence numbers and aging help keep link-state information current. Link-state routing generally converges efficiently, but flooding and topology computation require resources.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart LR
    A((A)) ---|1| B((B))
    A ---|4| C((C))
    B ---|2| C
    B ---|6| D((D))
    C ---|3| D
```

> [!example]- Run Dijkstra from A for the graph shown above.
> Initially $d(A)=0$, $d(B)=1$, $d(C)=4$, $d(D)=\infty$.
> Settle B (cost 1): update C to 3 via B and D to 7 via B.
> Settle C (cost 3): update D to 6 via C.
> Settle D (cost 6). Final paths: B via B (1); C via B (3); D via B and C (6). The next hop from A for all three destinations is B.

OSPF (Open Shortest Path First) is a link-state IGP. It exchanges LSAs, maintains area-specific LSDBs and computes paths using configurable link costs (often derived from reference bandwidth divided by interface bandwidth). Areas limit flooding and computation; Area 0 is the backbone in standard hierarchical designs. Designated router and backup designated router reduce adjacency overhead on certain multiaccess links. OSPF runs directly over IP protocol 89; OSPFv2 is associated with IPv4 and OSPFv3 originally with IPv6, with additional address-family extensions available. IS-IS is another widely used link-state IGP.

### 3.7.3 Path-vector routing and BGP
BGP (Border Gateway Protocol) is the dominant interdomain routing protocol. It exchanges network prefixes with path attributes over TCP port 179. AS_PATH records traversed ASes and supports loop prevention; NEXT_HOP identifies the next hop. LOCAL_PREF expresses an AS's preferred outbound route, and MED can influence entry preferences between neighboring ASes subject to policy. BGP is policy-driven: shortest AS path is not always preferred because other attributes and local policy may take precedence. eBGP operates between ASes; iBGP distributes BGP routing information within an AS. Route reflectors can reduce the need for a full iBGP mesh.

BGP route leaks and hijacks occur when incorrect reachability is propagated. Prefix filtering and RPKI-based route origin validation can reduce certain failures, but origin validation alone does not validate the entire AS path.

| Feature | RIP | OSPF | BGP |
|---|---|---|---|
| Algorithm family | Distance vector | Link state | Path vector / policy |
| Scope | Intra-AS | Intra-AS | Inter-AS and iBGP distribution |
| Common selection information | Hop count | Link cost | Policy and path attributes |
| Transport | UDP 520 | IP protocol 89 | TCP 179 |
| Topology knowledge | Neighbor distances | Area topology | Advertised prefixes and attributes |

---
## 3.8 Exam and Interview Revision
### Common questions
- Compare circuit, message, datagram and virtual-circuit switching.
- Draw IPv4 and IPv6 headers; explain TTL, fragmentation, checksum and extension headers.
- Calculate subnet ranges, usable hosts, VLSM allocations, CIDR aggregates and fragment offsets.
- Explain ARP, RARP, BOOTP, DHCP DORA and IPv6 Neighbor Discovery.
- Distinguish direct/indirect delivery, forwarding and routing; solve longest-prefix match problems.
- Run Bellman-Ford or Dijkstra on a given topology; compare RIP, OSPF and BGP.

### Interview checks
| Question | Key answer |
|---|---|
| Does a packet to an off-subnet host use that host's MAC? | No; the first link frame uses the next-hop router's MAC. |
| What does a default gateway do? | Forwards traffic when the destination matches a route through that gateway, commonly the default route. |
| Does IPv6 use ARP or broadcast? | No; Neighbor Discovery and multicast provide related functions. |
| How does a router prevent infinite looping? | Each forwarding hop decrements TTL/Hop Limit; packets eventually expire. |
| Why does traceroute show asterisks? | A router may filter or rate-limit probe responses; not necessarily a forwarding failure. |
| Does BGP find the geographically shortest route? | No; it selects according to routing policy and attributes. |
| Is NAT necessary for IPv6? | Generally not for address conservation; firewall policy is still necessary. |
| What is the difference between an IP subnet and VLAN? | A subnet is a Layer 3 address prefix; a VLAN is a Layer 2 broadcast domain. |

Useful Linux commands: `ip addr`, `ip route`, `ip route get 192.0.2.1`, `ip neigh`, `ping -c 4 192.0.2.1`, `tracepath example.com`. Documentation addresses may not respond on a real network; substitute an authorized reachable test target. `ip route get` displays a selected local route, while `ip neigh` displays discovered neighbor mappings.

**Connections:** [[01 - Data Communication]] · [[02 - Data Link Layer and Medium Access]] · [[04 - Transport Layer]] · [[05 - Application Layer]]

## Related files
- [[01 - Data Communication]]
- [[02 - Data Link Layer and Medium Access]]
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

[[03 - Network Layer#Network Layer|Go to top]]
