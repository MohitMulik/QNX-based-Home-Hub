# native/qnx — QNX Neutrino bridge prototype

**Compiles with QNX SDP 8.0** (x86_64 and ARM64, no warnings), and the x86_64
build **runs on QNX 8.0 in a VirtualBox VM**, connected to the hub. It has not
been run on physical hardware, and SDP 7.1 is untested. The code targets documented QNX Neutrino 7.1/8.0 APIs (`ChannelCreate`,
`ConnectAttach`, `SIGEV_PULSE_INIT`, `timer_create`, `MsgReceivePulse`,
`SCHED_FIFO`).

| File | Purpose |
|---|---|
| `hubd_bridge.c` | Pulse-driven sampler (prio 40) with a local safety interlock + low-priority TCP bridge to the hub |
| `demo.sh` | Run on QNX: `demo co`, `demo smoke` or `demo normal` triggers a simulated scenario |
| `Makefile` | `make` (qcc x86_64), `make TARGET=aarch64le`, `make posix` (host build, protocol testing only) |

Sensor reads, the siren and the light are **stubs** (state is kept and printed,
no hardware is driven); by default the program emits
synthetic values and declares them `"simulated": true` to the hub.

Full design notes, protocol and build/run steps:
[`docs/QNX_INTEGRATION.md`](../../docs/QNX_INTEGRATION.md).
