# Static busybox, used only so the scheduled backup workflow's
# `flyctl ssh console` calls have a tar/rm to run -- this Conduit image
# otherwise ships no shell or coreutils at all.
FROM docker.io/busybox:musl@sha256:d08c8fa1bd2ff48a2e28bab531d5076edf66eed42730a526557206210ebe529c AS busybox

# Use the official Conduit image from GitLab Container Registry
# Dependabot monitors for base image updates weekly
FROM docker.io/matrixconduit/matrix-conduit:v0.10.18

COPY --from=busybox /bin/busybox /usr/local/bin/busybox

# Set working directory
WORKDIR /app

# Copy the configuration file
COPY conduit.toml /etc/conduit.toml

# Expose the port Conduit uses
EXPOSE 6167

# Set the config file path
ENV CONDUIT_CONFIG=/etc/conduit.toml

