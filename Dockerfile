# OSV-Scanner with a pinned snapshot of the OSV Go vulnerability database, for offline (air-gapped) scans.
FROM ghcr.io/google/osv-scanner:v2.7.1@sha256:a70ffffc2bfd33482953e5d6b64c6fcdb30239717a07b0f0d3ab2859ce3e4cde
COPY db/ /osvdb/
ENV OSV_SCANNER_LOCAL_DB_CACHE_DIRECTORY=/osvdb
