#!/bin/sh

url_latest="https://www.steinberg.net/asiosdk"
url_234="https://github.com/audiosdk/asio/archive/496a0765b8bb9c26f764f22f9a9712a937177db2.zip"

VERSION="${1#v}"
OUTDIR="${2%/}"

verbose=""

geturl() {
 case "${1}" in
   latest)
        echo "${url_latest}"
        ;;
    2.3.5)
        echo "${url_latest}"
        ;;
    2.3.4)
        echo "${url_234}"
        ;;
  esac
}

copyfile() {
  srcfile="$1"
  targetdir="$2"
  targetfiledir="${targetdir}/${srcfile%/*}"
  mkdir -p "${targetfiledir}"
  cp ${verbose} "${srcfile}" "${targetfiledir}"
}

URL="$(geturl "${VERSION}")"
if [ -z "${URL}" ]; then
  echo "Unsupported ASIO SDK version ${VERSION}"
  exit 1
fi
echo "Fetching ASIO SDK (${VERSION}) from ${URL}"

tmpdir="$(mktemp -d)"
outzip="${tmpdir}/asio.zip"

trap 'rm -rf "${tmpdir}"' EXIT INT TERM


curl -SsL -o "${outzip}" "${URL}"
7z -o"${tmpdir}" x "${outzip}" || unzip "${outzip}" -d "${tmpdir}"
rm -f "${outzip}"


echo "Copying ASIO SDK to '${OUTDIR}' (in '$(pwd)')"

mkdir -p "${OUTDIR}"
OUTDIR="$(cd "${OUTDIR}" >/dev/null && pwd)"
if find "${OUTDIR}" -mindepth 1 | grep -q .; then
  echo "COPY"
  for d in "${tmpdir}"/*/; do
     echo "COPY '${d}' -> '${OUTDIR}'"
     (cd "$d" && find . -type f | while read -r f; do copyfile "${f}" "${OUTDIR}"; done)
     break
  done
else
  echo "MOVE"
  for d in "${tmpdir}"/*/; do
    mv ${verbose} "${d}"* "${OUTDIR}/"
    break
  done
fi
