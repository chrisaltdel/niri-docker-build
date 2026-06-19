# syntax=docker.io/docker/dockerfile:1

ARG BASE_IMAGE=docker.io/debian:trixie
FROM ${BASE_IMAGE}

RUN <<EOF
  set -eux
  apt update
  apt --yes install git rustup gcc clang libudev-dev libgbm-dev libxkbcommon-dev libegl1-mesa-dev libwayland-dev libinput-dev libdbus-1-dev libsystemd-dev libseat-dev libpipewire-0.3-dev libpango1.0-dev libdisplay-info-dev
EOF

RUN <<EOF
  set -eux
  rustup default stable
  cargo install cargo-deb
EOF
#
RUN <<EOF
  set -eux
  git clone https://github.com/YaLTeR/niri.git src
  cd src
  cargo deb
EOF

CMD ["sh", "-c", "mkdir -p /deb && cp -v src/target/debian/*.deb /deb/ && echo 'Finish: .deb is saved under ./deb/ and ready to install'"]
