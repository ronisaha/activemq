FROM amazoncorretto:21-al2023-headless

LABEL org.opencontainers.image.authors="Roni Kumar Saha <roni.csed@gmail.com>"

ARG ACTIVEMQ_VERSION=6.4.1

ENV ACTIVEMQ_DATA /data

WORKDIR /opt

RUN dnf install -y tar gzip && dnf clean all && \
    curl -fL "https://www.apache.org/dyn/closer.cgi?filename=/activemq/${ACTIVEMQ_VERSION}/apache-activemq-${ACTIVEMQ_VERSION}-bin.tar.gz&action=download" -o download.tar.gz && \
    tar zxvf download.tar.gz && ls && \
    rm download.tar.gz

WORKDIR /opt/apache-activemq-${ACTIVEMQ_VERSION}/bin

VOLUME  /data

CMD ["./activemq", "console"]
