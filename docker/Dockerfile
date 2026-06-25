FROM ubuntu:22.04

ARG GID
ARG UID

# skip user interaction for apt-get
ENV DEBIAN_FRONTEND=noninteractive

SHELL ["/bin/bash", "-c"]

# install required packages
RUN <<EOF
	apt-get -y update

	apt-get -y upgrade

    apt-get install -y --no-install-recommends \
        build-essential chrpath \
        cpio debianutils diffstat \
        file gawk gcc \
        git iputils-ping libacl1 \
        libcrypt-dev locales python3 \
        python3-git python3-jinja2 python3-pexpect \
        python3-pip python3-subunit socat \
        texinfo unzip wget \
        xz-utils zstd liblz4-tool
        
EOF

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

# configure git user-related information so that repo won't whine about it
RUN git config --global user.email "nxp-robotics-yocto@docker.com"
RUN git config --global user.name "NXP Robotics Yocto"
