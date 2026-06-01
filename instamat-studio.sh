#!/usr/bin/env bash

cd /opt/InstaMATStudio || exit

export LD_PRELOAD="/usr/lib/libstdc++.so.6"
export LD_LIBRARY_PATH="/opt/InstaMATStudio/lib:${LD_LIBRARY_PATH}"

export QT_QPA_PLATFORM="xcb"

export mesa_glthread=true
export MESA_SHADER_CACHE_DISABLE=0
export MESA_SHADER_CACHE_MAX_SIZE="2G"

exec "./InstaMAT Studio" "$@"