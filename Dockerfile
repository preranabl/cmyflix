FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    build-essential \
    make \
    git \
    libbsd-dev \
    libcjson-dev \
    libcurl4-openssl-dev \
    imagemagick \
    ffmpeg \
    ca-certificates \
    curl \
    nginx \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY src/ ./src/
COPY extras/ ./extras/
COPY Makefile ./

RUN make bin

RUN mkdir -p /var/log /app/html /etc/cmyflix /app/html/shows /app/html/movies

COPY cmyflix.cfg /etc/cmyflix/
COPY startup.sh /app/

RUN cp bin/cmyflix /usr/local/bin/ && \
    cp -r bin/* /app/ && \
    chmod +x /usr/local/bin/cmyflix && \
    chmod +x /app/startup.sh

# Setup nginx to serve the generated HTML
RUN rm /etc/nginx/sites-enabled/default
COPY nginx.conf /etc/nginx/sites-enabled/cmyflix

RUN useradd -m -u 1000 cmyflix && \
    chown -R cmyflix:cmyflix /app /var/log /etc/cmyflix && \
    chown -R www-data:www-data /var/www /var/log/nginx

USER cmyflix
WORKDIR /app

EXPOSE 8080

CMD ["/app/startup.sh"]
