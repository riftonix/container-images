#!/bin/sh
set -eu

target_arch=$1
cliproxyapi_version=$2
agy_version=$3
antigravity_version=$4
pii_filter_version=$5
output_dir=$PWD

case "$target_arch" in
  amd64) agy_arch=x64 ;;
  arm64) agy_arch=arm64 ;;
  *) printf 'Unsupported architecture: %s\n' "$target_arch" >&2; exit 1 ;;
esac

download() {
  curl --fail --silent --show-error --location --retry 3 --output "$2" "$1"
}

agy_release_digest() {
  if download "https://api.github.com/repos/google-antigravity/antigravity-cli/releases/tags/$agy_version" agy-release.json; then
    jq -er --arg archive "$agy_archive" \
      '.assets[] | select(.name == $archive) | .digest | select(test("^sha256:[0-9a-f]{64}$"))' agy-release.json
  else
    # GitHub also lists the same per-asset digest on the release page, outside the REST API rate limit.
    download "https://github.com/google-antigravity/antigravity-cli/releases/expanded_assets/$agy_version" agy-assets.html
    sed -n "s/.*aria-label=\"Copy to clipboard digest for $agy_archive\"[^>]*value=\"\(sha256:[0-9a-f]\{64\}\)\".*/\1/p" agy-assets.html
  fi
}

download_plugin() {
  repository=$1
  plugin=$2
  version=$3
  release_url="https://github.com/$repository/releases/download/v$version"
  archive="${plugin}_${version}_linux_${target_arch}.zip"

  download "$release_url/checksums.txt" checksums.txt
  download "$release_url/$archive" "$archive"
  checksum=$(awk -v archive="$archive" '$2 == archive { print $1 }' checksums.txt)
  printf '%s  %s\n' "$checksum" "$archive" | sha256sum --check --strict
  unzip -p "$archive" "$plugin.so" > "$output_dir/plugins/$plugin.so"
  download "https://raw.githubusercontent.com/$repository/v$version/LICENSE" "$output_dir/licenses/$plugin.txt"
}

workdir=$(mktemp -d)
trap 'rm -rf "$workdir"' EXIT
cd "$workdir"
mkdir -p "$output_dir/plugins" "$output_dir/licenses"

agy_archive="agy_cli_linux_${agy_arch}.tar.gz"
agy_digest=$(agy_release_digest)
download "https://github.com/google-antigravity/antigravity-cli/releases/download/$agy_version/$agy_archive" "$agy_archive"
printf '%s  %s\n' "${agy_digest#sha256:}" "$agy_archive" | sha256sum --check --strict
tar -xzf "$agy_archive" antigravity
install -m 0755 antigravity "$output_dir/agy"

download "https://raw.githubusercontent.com/router-for-me/CLIProxyAPI/$cliproxyapi_version/LICENSE" "$output_dir/licenses/cliproxyapi.txt"
download_plugin adeebahmad01/cliproxy-antigravity cliproxy-antigravity "$antigravity_version"
download_plugin helixnebulatech/cpa-plugin-pii-filter pii-filter "$pii_filter_version"
