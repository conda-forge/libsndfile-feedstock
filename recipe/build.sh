#!/bin/bash
# Get an updated config.sub and config.guess
cp $BUILD_PREFIX/share/gnuconfig/config.* ./build-aux

if [ "$(uname)" == "Linux" ]
then
   export LDFLAGS="$LDFLAGS -Wl,-rpath-link,${PREFIX}/lib"
fi

# The bundled ALAC code defines bool/true/false, which are keywords in C23.
export CFLAGS="${CFLAGS} -std=gnu17"
./configure prefix=$PREFIX
make -j${CPU_COUNT}
make install
