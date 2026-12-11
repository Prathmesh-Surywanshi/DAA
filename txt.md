| Lab | Type in terminal 1 | Type in terminal 2 |
|---|---|---|
| **1 — Line coding** | `.\1.exe` → enter `1010` → enter `5` for Manchester. Expected levels: `-+ +- -+ +-`. | Only one terminal needed. |
| **3 — Hamming** | `.\3s.exe recv` | `.\3s.exe send A 7 5` |
| **4 — CRC** | `.\4.exe recv` | `.\4.exe send 1011001 5` |
| **5 — One-bit ARQ** | `.\5.exe recv loss` | `.\5.exe send ABCD` |
| **6 — Go-Back-N** | `.\6.exe recv` | `.\6.exe send ABCDEFGH 2` |
| **7 — Selective Repeat** | `.\7.exe recv` | `.\7.exe send ABCDEFGH 2` |
| **10 — TCP hello and file** | `.\10.exe server` | Run `.\10.exe hello`, then `.\10.exe file sample.txt` |
| **11 — Calculator** | `.\11.exe server` | Run `.\11.exe arith 10 + 20`, then `.\11.exe trig sin 30`. Expect `30` and `0.5`. |
| **12 — TCP media** | `.\12.exe recv` | Use the lab 12 commands below. |
| **13 — UDP files** | `.\13.exe recv` | Use the lab 13 commands below. |
| **16 — DNS** | `.\16.exe` → enter `1` → enter `dns.google`. To reverse it, enter `2` → `8.8.8.8`. | Only one terminal needed. |
| **17 — Packet analyzer** | `.\17.exe capture.pcap` → the last line should show **327 packets**. | Only one terminal needed. |
| **18 — TCP chat** | `.\18.exe server` | `.\18.exe client` → type `hello` and press Enter. Reply from terminal 1. |
| **19 — UDP chat** | `.\19.exe 5010 5011` | `.\19.exe 5011 5010` → type a message in either terminal and press Enter. |









For lab 12, start the receiver from the table. In terminal 2, paste these lines into Command Prompt, the terminal shown in your screenshots. They use the working audio and video samples from the tests
set "samples=%TEMP%\cn-lab-check-d20f0ffbd"
.\12.exe audio "%samples%\tone.mp3"
.\12.exe video "%samples%\clip.mp4"

For lab 13, open both terminals in folder 13_UDP_FILE_TRANSFER, start its receiver, and paste these lines into terminal 2:
set "samples=%TEMP%\cn-lab-check-d20f0ffbd"
.\13.exe send script "%samples%\run-13\script.py"
.\13.exe send text "..\10_TCP_HELLO_FILE_TRANSFER\sample.txt"
.\13.exe send audio "%samples%\tone.mp3"
.\13.exe send video "%samples%\clip.mp4"


Try one file transfer first — lab 10
1. In Wireshark, double-click Adapter for loopback traffic capture.
2. Click the top bar labeled “Apply a display filter…”, type tcp.port == 5005, and press Enter. Leave the lower “Enter a capture filter…” box empty.
3. In VS Code, right-click folder 10_TCP_HELLO_FILE_TRANSFER → Open in Integrated Terminal. Type .\10.exe server and press Enter. Leave it waiting.
4. Right-click folder 10_TCP_HELLO_FILE_TRANSFER again → Open in Integrated Terminal. In this second terminal, type .\10.exe file sample.txt and press Enter.
5. Back in Wireshark, packet rows should appear. Click the red square near the top-left to stop. Right-click one of the TCP rows → Follow → TCP Stream. You should see the text sent from sample.txt and the server’s reply.
Use the same loopback row for these other transfers when both terminals are on your laptop. Only the display filter changes:
Practical	Type in the top display-filter bar
10 — TCP hello or text file	tcp.port == 5005
12 — TCP audio or video	tcp.port == 5007
13 — UDP file transfer	udp.port == 5008


For lab 14 — which row do I click?
For a live wireless capture, double-click Wi-Fi, the first row. For a live wired capture, connect the network cable and double-click Ethernet. Loopback is for traffic that stays inside your laptop.

To practice lab 14 immediately, you already have a capture containing all four headers:
1. In Wireshark, click File → Open and open C:\Users\PRATHMESH\Desktop\DAA\17_CPP_PCAP_PACKET_ANALYZER\capture.pcap.
2. In the top display-filter bar, type tcp and press Enter. Click any packet row.
3. In the packet details below, click the small arrows next to Ethernet II, Internet Protocol Version 4, and Transmission Control Protocol. Look for MAC addresses, IP addresses, and port numbers, respectively.
4. Replace tcp with udp, press Enter, and click a packet. Expand User Datagram Protocol to see its source port, destination port, length, and checksum.
That saved file lets you inspect all four headers without starting a new capture.