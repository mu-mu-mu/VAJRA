FROM ubuntu:18.04

ENV DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
      ca-certificates \
      libllvm6.0; \
    rm -rf /var/lib/apt/lists/*

WORKDIR /opt/vajra

COPY . /opt/vajra

RUN set -eux; \
    ln -sf /opt/vajra/bin/libz3.so.4.8.7.0 /opt/vajra/bin/libz3.so.4.8; \
    ln -sf /opt/vajra/bin/vajra /usr/local/bin/vajra

ENV LD_LIBRARY_PATH=/opt/vajra/bin
ENV PATH=/opt/vajra/bin:${PATH}

CMD ["/bin/bash"]
