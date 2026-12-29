# Starlight

Run `./switch-local.sh starlight` or `./switch-remote.sh starlight`.
Home Manager installs the Compose files for the official AdGuard Home and
Caddy images. Install Docker Engine and the Compose plugin separately.
Start each service manually from its own directory with `docker compose up -d`
in `~/docker/adguard-home` or `~/docker/caddy`. Home Manager only places files.

After editing `dockerfiles/Caddyfile`, run the switch again. Host-specific
additions go directly in `~/docker/caddy/sites/*.caddy`. For either type of
configuration change, run these commands in `~/docker/caddy`:

```sh
docker compose run --rm --no-deps caddy caddy validate --config /etc/caddy/Caddyfile &&
  docker compose up -d --force-recreate caddy
```

After the first start, export the public CA certificate from the same directory:

```sh
docker compose cp caddy:/data/caddy/pki/authorities/local/root.crt ./starlight-root.crt
openssl x509 -in starlight-root.crt -noout -fingerprint -sha256
```

Trust `~/docker/caddy/starlight-root.crt` on client devices after verifying
the SHA-256 fingerprint. Preserve the private `caddy_caddy-data` volume
across updates. Removing it changes the CA that clients need to trust.
