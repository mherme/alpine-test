FROM frolvlad/alpine-gcc

RUN apk add --no-cache git make tar curl
ENV SHELL=/bin/sh

RUN git clone --depth=1 https://github.com/ciao-lang/ciao

WORKDIR /ciao
COPY ciao/ ./

RUN cat /etc/os-release
RUN ./ciao-boot.sh configure \
    --core:register_shell=no \
    --ciao_emacs:register_emacs=no \
    --disable ciao_ppl \
    --disable ciao_java
