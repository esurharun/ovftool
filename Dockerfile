FROM ubuntu:22.04
LABEL MAINTAINER "Harun Esur <harun.esur@sceptive.com>"

# Suppress warning about UTF-8
ENV LC_CTYPE=POSIX
ENV OVFTOOL_FILENAME=VMware-ovftool-5.1.0-25410048-lin.x86_64.zip

ADD $OVFTOOL_FILENAME /tmp/

WORKDIR /root

RUN apt update && \
    apt install unzip && \
    unzip /tmp/$OVFTOOL_FILENAME -d /root/ 


RUN rm -f /tmp/$OVFTOOL_FILENAME

ENTRYPOINT ["/root/ovftool/ovftool"]
