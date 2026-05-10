FROM ubuntu:26.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Europe/Rome

RUN apt-get update && apt-get install -y \
    software-properties-common \
    ca-certificates \
    wget \
    file \
    fuse \
    libfuse2 \
    libfaketime \
    x11-apps \
    dbus-x11 \
    libgtk-3-0 \
    libnss3 \
    libxss1 \
    libasound2t64 \
    libgbm1 \
    libx11-xcb1 \
    libxcb-dri3-0 \
    libdrm2 \
    libatk-bridge2.0-0 \
    libatk1.0-0 \
    libcups2t64 \
    libxcomposite1 \
    libxdamage1 \
    libxrandr2 \
    libxfixes3 \
    libpango-1.0-0 \
    libcairo2 \
    libglib2.0-0 \
    libxkbcommon0 \
    libxshmfence1 \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/mlol

COPY MLOLeReader2.0.1-0release-ubuntu-amd64.AppImage /opt/mlol/mlol.AppImage

RUN chmod +x /opt/mlol/mlol.AppImage && \
    /opt/mlol/mlol.AppImage --appimage-extract

ENV LD_PRELOAD=/usr/lib/x86_64-linux-gnu/faketime/libfaketime.so.1
ENV FAKETIME="-0d"

RUN printf '#!/bin/bash\n\
set -e\n\
export DISPLAY=${DISPLAY}\n\
export APPDIR=/opt/mlol/squashfs-root\n\
cd /opt/mlol/squashfs-root\n\
exec ./AppRun --no-sandbox\n' > /usr/local/bin/start-mlol.sh \
 && chmod +x /usr/local/bin/start-mlol.sh

CMD ["/usr/local/bin/start-mlol.sh"]