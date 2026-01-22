#!/bin/bash -e

mkdir -p root

pkg="$1"
rm -rf run
mkdir run
cd run
dnf download --repo=fedora --repo=updates --forcearch=x86_64 --best "$pkg"
rpmdev-extract *.x86_64.rpm
cp -rp */* ../root
