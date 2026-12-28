# One Neck, Guitar Scales

An interactive guitar neck for scales in A: pentatonic, blues, minor, harmonic minor and major, with fingerings and a practice mode.

Live: https://apps.marc-jekel.de/one_neck/

The whole app is `index.html`. The server checks this repository every 5 minutes and takes over a new `index.html` from the `main` branch.

`server/setup.sh` sets that up once (run as root on the server). To switch it off, delete `/etc/cron.d/one-neck`.
