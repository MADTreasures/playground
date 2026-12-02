#!/usr/bin/env bash
# Installs the parts of the Android SDK this project needs and writes local.properties.
# For build machines without Android Studio (cloud sessions, CI); Android Studio does the same
# by itself. Needs a JDK (17+), curl and unzip. Safe to run again: installed parts are kept.
#
#   tools/setup-android-sdk.sh                  # into $ANDROID_HOME, default /opt/android-sdk
#   tools/setup-android-sdk.sh --maven-mirror   # also take Maven Central from Google's mirror
#   ./gradlew :app:assembleRelease              # see README "Signieren" for the release key
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
sdk="${ANDROID_HOME:-/opt/android-sdk}"

mirror=false
for arg in "$@"; do
  case "$arg" in
    --maven-mirror) mirror=true ;;
    *) echo "usage: $0 [--maven-mirror]" >&2; exit 2 ;;
  esac
done

# command-line tools 23.0 (repository2-3.xml of dl.google.com, 2.12.2026)
tools_zip="commandlinetools-linux-16111833_latest.zip"
tools_sha1="e025545c62a8e64c7559119566a569fb1dec5f60"
# the versions of app/build.gradle.kts: compileSdk, build tools, ndkVersion, cmake
packages=("platforms;android-37.0" "build-tools;37.0.0" "ndk;30.0.16248370" "cmake;3.31.6")

sdkmanager="$sdk/cmdline-tools/latest/bin/sdkmanager"
if [ ! -x "$sdkmanager" ]; then
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  curl -fsSL --retry 3 -o "$tmp/tools.zip" "https://dl.google.com/android/repository/$tools_zip"
  echo "$tools_sha1  $tmp/tools.zip" | sha1sum -c - >/dev/null
  unzip -q "$tmp/tools.zip" -d "$tmp"
  mkdir -p "$sdk/cmdline-tools"
  rm -rf "$sdk/cmdline-tools/latest"
  mv "$tmp/cmdline-tools" "$sdk/cmdline-tools/latest"
fi

# accept the licences ("yes" ends with a broken pipe once sdkmanager has read enough)
(yes || true) | "$sdkmanager" --sdk_root="$sdk" --licenses >/dev/null
"$sdkmanager" --sdk_root="$sdk" "${packages[@]}"

echo "sdk.dir=$sdk" > "$here/local.properties"
echo "Android SDK in $sdk: ${packages[*]}"

if $mirror; then
  # Maven Central answers "429 Too Many Requests" to the shared addresses of cloud machines, for
  # Gradle and for Robolectric (which fetches its Android jars itself). This init script applies to
  # every Gradle build of this user on this machine; the project itself stays on Maven Central.
  init_dir="${GRADLE_USER_HOME:-$HOME/.gradle}/init.d"
  mkdir -p "$init_dir"
  cat > "$init_dir/maven-central-mirror.gradle" <<'EOF'
// written by fluency/tools/setup-android-sdk.sh --maven-mirror
def mirror = 'https://maven-central.storage-download.googleapis.com/maven2/'
def redirect = { repos ->
    repos.withType(org.gradle.api.artifacts.repositories.MavenArtifactRepository).configureEach { repo ->
        if (repo.url.host in ['repo.maven.apache.org', 'repo1.maven.org']) repo.url = java.net.URI.create(mirror)
    }
}
beforeSettings { settings ->
    redirect(settings.pluginManagement.repositories)
    redirect(settings.dependencyResolutionManagement.repositories)
}
allprojects {
    redirect(buildscript.repositories)
    redirect(repositories)
    tasks.withType(Test).configureEach {
        systemProperty 'robolectric.dependency.repo.url', mirror
        systemProperty 'robolectric.dependency.repo.id', 'maven-central-mirror'
    }
}
EOF
  echo "Maven Central from Google's mirror: $init_dir/maven-central-mirror.gradle"
fi
