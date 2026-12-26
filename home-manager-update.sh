#!/usr/bin/env bash

set -euxo pipefail

VERSION_NEW=26.11

cd "users/marijke"
nix-channel --add https://github.com/nix-community/home-manager/archive/release-${VERSION_NEW}.tar.gz home-manager
nix-channel --update

if [[ -d "flakes" ]]
then
    exec home-manager switch -b backup --extra-experimental-features flakes
else
    exec home-manager switch -b backup
fi


# EOF
