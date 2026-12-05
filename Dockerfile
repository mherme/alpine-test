FROM frolvlad/alpine-gcc

RUN apk add --no-cache git make tar curl
ENV SHELL=/bin/sh

RUN git clone --depth=1 https://github.com/ciao-lang/ciao

WORKDIR /ciao

RUN cat /etc/os-release

RUN cat /etc/os-release && gcc --version && apk info -v gcc

RUN { \
    status=0; \
    ./ciao-boot.sh configure \
        --core:register_shell=no \
        --ciao_emacs:register_emacs=no \
        --disable ciao_ppl \
        --disable ciao_java \
        || status=$?; \
    printf '\nCiao configure exited with status %s\n' "$status"; \
    exit 0; \
} 2>&1
