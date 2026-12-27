#!/usr/bin/env bash
git submodule update --init --recursive
cd home
stow -vt ~ *
