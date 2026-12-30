# Task 12 – Day-4 Design Challenge: Driverless Trains & Cloud Ticketing (8 Marks)

## A. Impact Analysis (2 Marks)

Driverless trains elevate the on-board OS to autonomous control plus continuous authenticated radio signaling. Mobile ticketing and shared cloud analytics move passenger PII to a multi-tenant distributed cloud with internet-facing APIs.

## B. Evaluation of Original Design (2 Marks)

The train-control microkernel meets the 5 ms hard real-time target, but lacks certified partitioning between autonomous driving, radio links, and infotainment. The single-line control-room cluster cannot host multi-operator cloud analytics safely.

## C. Adaptation / Redesign — MODIFY & PARTIALLY REDESIGN (2 Marks)

1. Deploy a certified safety-critical RTOS atop a **Type-1 hypervisor** on driverless trains to isolate autonomous driving, radio signaling, and infotainment.
2. Keep real-time rail signaling on the internal **air-gapped cluster**; move mobile ticketing and shared 5-line analytics to a **distributed cloud platform** behind API gateways and mTLS.

## D. Evidence-Based Defence (2 Marks)

- Hypervisor partitioning keeps `<= 5 ms` brake loops deterministic even if infotainment crashes.
- Separating rail control from the public cloud ensures a cloud outage or DDoS never impacts live train movement.
- Cloud microservices scale elastically across 5 partner lines.

## Reference Artifacts

- [`Dockerfile`](./Dockerfile): Hardened, unprivileged container image for the separated cloud mobile-ticketing service (read-only rootfs ready, non-root UID).
- [`cloud_architecture.yaml`](./cloud_architecture.yaml): Declarative separation between the air-gapped rail signaling zone and the cloud ticketing/analytics zone.
