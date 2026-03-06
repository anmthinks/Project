FROM fedora:39
RUN dnf update -y && \
    dnf install -y livecd-tools lorax spin-kickstarts vim git && \
    dnf clean all
WORKDIR /workspace
CMD ["/bin/bash"]
