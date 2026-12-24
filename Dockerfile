# Use the official Conduit image from GitLab Container Registry
# Dependabot monitors for base image updates weekly
FROM docker.io/matrixconduit/matrix-conduit:v0.10.18

# This image has no /etc/passwd at all (it's an effectively "FROM
# scratch" Nix build), and Fly's SSH server (Hallpass) needs one to
# authenticate the connecting user -- without it, `flyctl ssh` fails
# with "unable to authenticate" before it even gets to running
# anything, console or sftp alike. These are plain data, not code: no
# shell, no coreutils, nothing executable added.
COPY passwd /etc/passwd
COPY group /etc/group

# Set working directory
WORKDIR /app

# Copy the configuration file
COPY conduit.toml /etc/conduit.toml

# Expose the port Conduit uses
EXPOSE 6167

# Set the config file path
ENV CONDUIT_CONFIG=/etc/conduit.toml

