#!/bin/bash

set -eE
set -x
export SHELLOPTS
shopt -s nullglob

level=top
# no arguments - top level build
# current working directory
export TOOLWD="$(pwd)"

#### @defc
#!/bin/bash
# @make must export TOOLWD, before calling this script ("@defc")
export WD="${TOOLWD}" # synonym for TOOLWD, sometimes it makes more sense to think in terms of WD, sometimes in terms of TOOLWD
export PBP="${WD}/pbp"
export PATH="${PBP}:$PATH"
export PYTHONPATH="${PBP}/kernel:${PYTHONPATH}"
# T2TLIBD is the lib directory for t2t - PBP tools should not contain hard-coded directory paths
export T2TLIBD="${PBP}/t2td/lib"

# These are the top-level defaults.
# For use at a sub-level (@makec is called with 3 args), @makec must override CALLERPATH and TARGET
export CALLERPATH="${TOOLWD}"
export TARGET="helloworldpy"

####


# common

set -eE pipefail

"${PBP}"/resetlog

rm -f *.mr
rm -f *.json
rm -f temp.*
rm -f out.*
cd "${TOOLWD}"

echo 'temp: @testc'

tester_sm="helloworld-verifier"
sm_tool=${HOME}/projects/sm
# create python code from state machine diagram "helloworld-verifier.drawio"
${sm_tool}/@make ${sm_tool} "${tester_sm}" $(pwd)

# das2json ${TARGET}.drawio
# python main.py "${CALLERPATH}/${TARGET}".drawio test_jig ${TARGET}.drawio.json
# rm ${TARGET}.drawio.json
