FROM python:3.14-trixie

WORKDIR /usr/src/app

COPY ./requirements.txt ./requirements-optional.txt ./

ENV PYTHONUNBUFFERED=1

RUN pip install --upgrade pip

RUN apt-get update
RUN apt-get upgrade -y
RUN DEBIAN_FRONTEND=noninteractive apt-get install -qq -y --fix-missing --no-install-recommends \
    gcc \
    zlib1g-dev \
    libblas-dev \
    liblapack-dev \
    make \
    cmake \
    automake \
    ninja-build \
    g++ \
    subversion \
  && pip install -r requirements.txt -r requirements-optional.txt \
  && pip cache purge \
  && apt-get remove -y gcc \
  && apt-get autoremove -y \
  && apt-get autoclean -y \
  && apt-get clean -y \
  && rm -rf /var/lib/apt/lists/* \
  && rm -rf /usr/share/doc/*

ADD ./TwitchChannelPointsMiner ./TwitchChannelPointsMiner
ADD ./assets ./assets
ADD ./config.example.py ./config.example.py

# Compiled here because the runtime user can't write to the code.
RUN python -m compileall -q TwitchChannelPointsMiner

# The miner doesn't run as root. The code stays owned by root, so the miner can
# only write to these data directories. Numeric, so Kubernetes' runAsNonRoot can
# check it. Another user works too (docker run --user) when it can write to the
# directories mounted here; see docs/docker.md.
RUN groupadd --gid 1000 miner \
  && useradd --uid 1000 --gid 1000 --create-home --shell /usr/sbin/nologin miner \
  && install -d -o 1000 -g 1000 analytics cookies logs config
USER 1000:1000

ENTRYPOINT [ "python", "-u", "-m", "TwitchChannelPointsMiner.runner" ]
