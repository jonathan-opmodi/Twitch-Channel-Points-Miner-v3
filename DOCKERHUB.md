# Twitch Channel Points Miner

Automatically watch configured Twitch channels, earn channel points, claim
Drops and Moments, and participate in predictions. The image supports
`linux/amd64` and `linux/arm64`.

## Quick start

Create the directories the container mounts, so that they belong to you and not
to root:

```sh
mkdir -p analytics cookies logs config
```

Copy
[`config.example.py`](https://github.com/zarmstrong/Twitch-Channel-Points-Miner-v3/blob/master/config.example.py)
to `config/config.py`. Customize the configuration before starting the image.

```yaml
services:
  miner:
    image: zacharmstrong/twitch-channel-points-miner:latest
    user: "1000:1000"
    stdin_open: true
    tty: true
    environment:
      - TERM=xterm-256color
      - TZ=America/Denver
    volumes:
      - ./analytics:/usr/src/app/analytics
      - ./cookies:/usr/src/app/cookies
      - ./logs:/usr/src/app/logs
      - ./config:/usr/src/app/config
    ports:
      - "54455:54455"
```

The miner doesn't run as root. It uses user and group `1000` unless `user` says
otherwise; set it to the output of `id -u` and `id -g` on the host, so that it
can write to the mounted directories. See
[User and file permissions](https://github.com/zarmstrong/Twitch-Channel-Points-Miner-v3/blob/master/docs/docker.md#user-and-file-permissions).

On first authentication, run the container interactively so you can complete
the Twitch login. The mounted directories preserve configuration, cookies,
logs, and analytics when the container is replaced.

Set `TZ` to an
[IANA time zone](https://en.wikipedia.org/wiki/List_of_tz_database_time_zones).
If it is omitted, the container uses UTC.

## Tags

- `latest`: the newest release. Use this one.
- `<version>`, for example `3.22.0`: one specific release.
- `nightly`: an automatic daily build of unreleased code, for trying a fix
  early. It can break; see the
  [nightly image guide](https://github.com/zarmstrong/Twitch-Channel-Points-Miner-v3/blob/master/docs/docker.md#nightly-image)
  before using it.

## Documentation

- [Configuration and complete usage guide](https://github.com/zarmstrong/Twitch-Channel-Points-Miner-v3#how-to-use)
- [Docker image build guide](https://github.com/zarmstrong/Twitch-Channel-Points-Miner-v3/blob/master/BUILD.md#docker-images)
- [Portainer deployment guide](https://github.com/zarmstrong/Twitch-Channel-Points-Miner-v3/wiki/Deploy-with-Portainer)
- [Issue tracker](https://github.com/zarmstrong/Twitch-Channel-Points-Miner-v3/issues)
- [Discord server](https://discord.gg/wXKrbREK2q) for questions and help

## Disclaimer

This project is not affiliated with or endorsed by Twitch. Use it at your own
risk and in accordance with Twitch's terms and applicable rules.
