#!/bin/sh

TARGET_CONFIG=$1

NIX_CONFIG="${NIX_CONFIG:+$NIX_CONFIG
}extra-experimental-features = nix-command flakes" \
    home-manager switch --flake ".#$TARGET_CONFIG" --impure
