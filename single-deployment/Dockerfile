# Dockerfile
# 
# To run two programs inside a container (Caddy + Imgproxy), we will build the final image
# on Ubuntu LTS and provide custom entrypoint script to launch both programs.
# Dependencies for imgproxy are installed as required.


# =============================================================================
# Imgproxy build

FROM darthsim/imgproxy-base:latest

RUN git clone https://github.com/imgproxy/imgproxy.git .

RUN bash -c 'go build -v -ldflags "-s -w" -o /opt/imgproxy/bin/imgproxy'

# =============================================================================
# Custom caddy build with souin plugin and go-redis storage plugins

FROM caddy:2.10.2-builder-alpine

RUN xcaddy build \
    --with github.com/darkweak/souin/plugins/caddy \
    --with github.com/darkweak/storages/badger/caddy  \   
    --with github.com/darkweak/storages/nuts/caddy \
    --with github.com/darkweak/storages/go-redis/caddy

# =============================================================================
# Final image

# 24.04 LTS
FROM ubuntu:noble

# Install required imgproxy dependencies
RUN apt-get update \
  && apt-get upgrade -y \
  && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    bash \
    ca-certificates \
    libstdc++6 \
    fontconfig-config \
    fonts-dejavu-core \
    media-types \
    libjemalloc2 \
    libtcmalloc-minimal4 \
    vim \       
  && ln -s /usr/lib/$(uname -m)-linux-gnu/libjemalloc.so.2 /usr/local/lib/libjemalloc.so \
  && ln -s /usr/lib/$(uname -m)-linux-gnu/libtcmalloc_minimal.so.4 /usr/local/lib/libtcmalloc_minimal.so \
  && rm -rf /var/lib/apt/lists/* \
  && rm -rf /etc/fonts/conf.d/10-sub-pixel-rgb.conf /etc/fonts/conf.d/11-lcdfilter-default.conf


# Copy imgproxy 
COPY --from=0 /opt/imgproxy/bin/imgproxy /opt/imgproxy/bin/
COPY --from=0 /opt/imgproxy/lib /opt/imgproxy/lib
RUN ln -s /opt/imgproxy/bin/imgproxy /usr/local/bin/imgproxy

# Copy caddy files
COPY --from=1 /usr/bin/caddy /usr/local/bin/caddy
COPY Caddyfile /etc/caddy/Caddyfile

# Copy entrypoint 
COPY entrypoint.sh /usr/local/bin/entrypoint.sh

ENTRYPOINT ["entrypoint.sh"]

EXPOSE 8081