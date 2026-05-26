#!/usr/bin/env sh
set -e

PROJECT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
MAVEN_VERSION="3.9.9"
MAVEN_DIR="$PROJECT_DIR/.mvn/apache-maven-$MAVEN_VERSION"
MAVEN_ZIP="$PROJECT_DIR/.mvn/apache-maven-$MAVEN_VERSION-bin.zip"
MAVEN_CMD="$MAVEN_DIR/bin/mvn"
MAVEN_URL="https://archive.apache.org/dist/maven/maven-3/$MAVEN_VERSION/binaries/apache-maven-$MAVEN_VERSION-bin.zip"
HADOOP_HELPER_DIR="$PROJECT_DIR/.mvn/hadoop"
HADOOP_BIN_DIR="$HADOOP_HELPER_DIR/bin"
WINUTILS_URL="https://github.com/cdarlint/winutils/raw/master/hadoop-3.3.6/bin/winutils.exe"
HADOOP_DLL_URL="https://github.com/cdarlint/winutils/raw/master/hadoop-3.3.6/bin/hadoop.dll"

if [ ! -x "$MAVEN_CMD" ]; then
    echo "Downloading Apache Maven $MAVEN_VERSION..."
    mkdir -p "$PROJECT_DIR/.mvn"
    if command -v curl >/dev/null 2>&1; then
        curl -L "$MAVEN_URL" -o "$MAVEN_ZIP"
    elif command -v wget >/dev/null 2>&1; then
        wget "$MAVEN_URL" -O "$MAVEN_ZIP"
    else
        echo "curl or wget is required to download Maven." >&2
        exit 1
    fi
    unzip -q -o "$MAVEN_ZIP" -d "$PROJECT_DIR/.mvn"
fi

case "$(uname -s 2>/dev/null || echo unknown)" in
    MINGW*|MSYS*|CYGWIN*)
        mkdir -p "$HADOOP_BIN_DIR"
        if [ ! -f "$HADOOP_BIN_DIR/winutils.exe" ]; then
            echo "Downloading Windows Hadoop helper winutils.exe..."
            if command -v curl >/dev/null 2>&1; then
                curl -L "$WINUTILS_URL" -o "$HADOOP_BIN_DIR/winutils.exe"
            else
                wget "$WINUTILS_URL" -O "$HADOOP_BIN_DIR/winutils.exe"
            fi
        fi
        if [ ! -f "$HADOOP_BIN_DIR/hadoop.dll" ]; then
            echo "Downloading Windows Hadoop helper hadoop.dll..."
            if command -v curl >/dev/null 2>&1; then
                curl -L "$HADOOP_DLL_URL" -o "$HADOOP_BIN_DIR/hadoop.dll"
            else
                wget "$HADOOP_DLL_URL" -O "$HADOOP_BIN_DIR/hadoop.dll"
            fi
        fi
        export HADOOP_HOME="$HADOOP_HELPER_DIR"
        export PATH="$HADOOP_BIN_DIR:$PATH"
        ;;
esac

export MAVEN_OPTS="-Djava.security.manager=allow ${MAVEN_OPTS:-}"

exec "$MAVEN_CMD" "$@"
