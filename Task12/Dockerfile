# Hardened container blueprint for the separated Cloud Ticketing microservice
# (Task 12: isolated from the air-gapped real-time rail signaling cluster)
FROM ubuntu:24.04 AS builder

RUN apt-get update && apt-get install -y --no-install-recommends gcc libc6-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /src
COPY Task09/mem_hierarchy.c /src/service_check.c
RUN gcc -std=c11 -Wall -Wextra -O2 /src/service_check.c -o /src/service_check

FROM ubuntu:24.04 AS runtime

RUN groupadd --system metro && useradd --system --gid metro --no-create-home metro
COPY --from=builder /src/service_check /usr/local/bin/service_check

USER metro
ENV SERVICE_ZONE=cloud-ticketing
ENV MTLS_REQUIRED=true
ENV READ_ONLY_ROOTFS=true

HEALTHCHECK --interval=30s --timeout=3s --retries=3 \
    CMD /usr/local/bin/service_check || exit 1

ENTRYPOINT ["/usr/local/bin/service_check"]
