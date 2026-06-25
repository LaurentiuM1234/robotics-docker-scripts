FROM ubuntu:24.04

ARG GID
ARG UID

# skip user interaction for apt-get
ENV DEBIAN_FRONTEND=noninteractive

SHELL ["/bin/bash", "-c"]

# install required packages
RUN apt-get -y update
RUN apt install -y gawk wget git-core diffstat unzip texinfo \
    gcc-multilib build-essential chrpath socat file cpio python3 \
    python3-pip python3-pexpect xz-utils debianutils iputils-ping \
    libsdl1.2-dev xterm tar locales net-tools rsync sudo vim curl zstd \
    liblz4-tool libssl-dev bc lzop libgnutls28-dev efitools git-lfs

# install google's repo
ADD https://storage.googleapis.com/git-repo-downloads/repo /usr/local/bin/
RUN chmod 755 /usr/local/bin/repo

# having a mix between user-owned and root-owned files in
# the working directory can cause trouble (e.g. you won't
# be able to delete root-owned files, kernel compilation
# might fail, etc...). Thus, create a user matching that
# from the host and switch to it. At this point, there
# shouldn't be a need to run anything else as root anyways.
RUN groupadd -g $GID lkss && useradd -u $UID -g $GID -m yocto

# set up locales otherwise bitbake will complain about it
# needs to be done as root so keep before switching user
RUN locale-gen en_US.UTF-8 && update-locale LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8
ENV LANG en_US.UTF-8
ENV LC_ALL en_US.UTF-8

USER yocto

# create and switch to the working directory
WORKDIR /home/yocto
