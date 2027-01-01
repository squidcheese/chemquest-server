FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    ca-certificates \
    libfontconfig1 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY index.x86_64 /app/index.x86_64
COPY index.pck /app/index.pck

RUN chmod +x /app/index.x86_64

EXPOSE 10000

CMD ["/app/index.x86_64", "--headless","--verbose"]]