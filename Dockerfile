ARG AMAZON_LINUX_BASE=amazonlinux/amazonlinux:2023.10.20260216.1
FROM public.ecr.aws/${AMAZON_LINUX_BASE} AS builder

# Set working directory
WORKDIR /app

RUN dnf update -y && \
    dnf group install -y "Development Tools" && \
    dnf install -y \
        python3-pip \
        python${PYTHON_VERSION//./}-devel \
        kernel-devel \
        net-tools \
        krb5-devel \
        openssl-devel \
        expat-devel \
        sqlite-devel \
        xz-devel && \
    dnf clean all  # Clean dnf cache to reduce layer size

COPY requirements.txt .

# This part is problematic in amazonlinux2023 but ok in Debian
#RUN python3 -m pip install --upgrade pip setuptools wheel && \
RUN    python3 -m pip install --no-cache-dir -r requirements.txt

RUN sr3 add subscribe/hpfx_amis.conf && \
    mkdir /tmp/hpfx_amis  
   # sr3 --no 7 foreground subscribe/hpfx_amis
#ENTRYPOINT ["sr3", "--no 7 foreground subscribe/hpfx_amis"]
ENTRYPOINT ["sr3", "run"]