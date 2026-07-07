# syntax=docker/dockerfile:1

# ── Build stage ────────────────────────────────────────────────────────────
FROM rust:1-slim-bookworm AS builder

WORKDIR /app

COPY Cargo.toml Cargo.lock ./
COPY src ./src
# Migrations are baked into the binary at compile time via `include_str!`
# (see src/mesh/store.rs). Without this COPY, `cargo build` fails inside
# the container with "couldn't read .../migrations/001_mesh_versions.sql".
COPY migrations ./migrations

RUN cargo build --release

# ── Runtime stage ──────────────────────────────────────────────────────────
FROM debian:bookworm-slim

RUN apt-get update && \
    apt-get install -y --no-install-recommends ca-certificates curl && \
    rm -rf /var/lib/apt/lists/*

COPY --from=builder /app/target/release/relay /usr/local/bin/relay

# Persistent state — mesh_versions SQLite lives here.
RUN mkdir -p /data && chown -R 1000:1000 /data
VOLUME ["/data"]

ENV REMOTEPI_RELAY_PORT=7860
ENV REMOTEPI_MESH_DB_PATH=/data/mesh.db

EXPOSE 7860

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD curl -sf http://localhost:7860/health

CMD ["relay"]
