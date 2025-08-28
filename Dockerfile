# Stage 1: Build Environment
# Use a 32-bit Debian image as the base for building
FROM arm32v7/debian:stable-slim AS builder

# Install build dependencies, using the new package names
RUN apt-get update && apt-get install -y \
    autoconf \
    libtool \
    libdaemon-dev \
    libasound2-dev \
    libpopt-dev \
    libconfig-dev \
    libavahi-client-dev \
    libssl3t64 \
    make \
    mono-complete \
    tar \
    gzip \
    wget \
    --no-install-recommends

# Create a build directory and copy the tarball
WORKDIR /build
COPY AirfoilSpeakersLinux.tgz .

# Extract the tarball and run the Makefile installation
RUN tar zxfv AirfoilSpeakersLinux.tgz && \
    cd airfoilspeakers && \
    make install

# Stage 2: Runtime Environment
# Use a minimal 32-bit image to keep the final container small
FROM arm32v7/debian:stable-slim

# Install only the runtime dependencies, using the new package names
RUN apt-get update && apt-get install -y \
    mono-complete \
    libasound2t64 \
    libdaemon0 \
    libpopt0 \
    libavahi-client3 \
    libssl3t64 \
    avahi-daemon \
    procps \
    dbus \
    libc-bin \
    --no-install-recommends && \
    rm -rf /var/lib/apt/lists/*

RUN ln -s /lib/ld-linux-armhf.so.3 /lib/ld-linux.so.3

# Copy the installed files from the build stage
COPY --from=builder /usr/lib/airfoilspeakers /usr/lib/airfoilspeakers
COPY --from=builder /usr/bin/airfoilspeakers /usr/bin/airfoilspeakers

# Expose ports for AirPlay discovery and communication
EXPOSE 5000 7000

# Copy the startup script into the container
COPY start-airfoil.sh /usr/local/bin/start-airfoil.sh

# Make the script executable
RUN chmod +x /usr/local/bin/start-airfoil.sh

CMD ["/usr/local/bin/start-airfoil.sh"]


