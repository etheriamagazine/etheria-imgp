# Dockerfile
# 
# To run two programs inside a container (Caddy + Imgproxy), we will build the final image
# on Ubuntu LTS and provide custom entrypoint script to launch both programs.
# Dependencies for imgproxy are installed as required.


FROM caddy:2.10.2-builder-alpine AS builder

RUN xcaddy build \
    --with github.com/darkweak/souin/plugins/caddy \
    --with github.com/darkweak/storages/nuts/caddy \
    --with github.com/darkweak/storages/badger/caddy  \   
    --with github.com/darkweak/storages/go-redis/caddy

FROM caddy:2.10.2

COPY --from=builder /usr/bin/caddy /usr/bin/caddy

COPY Caddyfile /etc/caddy/Caddyfile

