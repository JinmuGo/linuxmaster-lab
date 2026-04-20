#!/bin/bash
set -e

echo "=== Fetching latest package versions ==="

HTTPD_VERSION=$(curl -fsSL https://dlcdn.apache.org/httpd/ \
    | grep -oE 'httpd-[0-9]+\.[0-9]+\.[0-9]+\.tar\.gz' \
    | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' \
    | sort -V | tail -1)

APR_VERSION=$(curl -fsSL https://dlcdn.apache.org/apr/ \
    | grep -oE '"apr-[0-9]+\.[0-9]+\.[0-9]+\.tar\.gz"' \
    | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' \
    | sort -V | tail -1)

APR_UTIL_VERSION=$(curl -fsSL https://dlcdn.apache.org/apr/ \
    | grep -oE '"apr-util-[0-9]+\.[0-9]+\.[0-9]+\.tar\.gz"' \
    | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' \
    | sort -V | tail -1)

# PCRE (v1) 은 8.45 가 마지막 릴리즈로 고정
PCRE_VERSION=8.45

# linux-6.X.tar.xz 형식의 최신 메이저.마이너 버전
KERNEL_VERSION=$(curl -fsSL https://cdn.kernel.org/pub/linux/kernel/v6.x/ \
    | grep -oE 'linux-6\.[0-9]+\.tar\.xz' \
    | grep -oE '6\.[0-9]+' \
    | sort -V | tail -1)

echo "  httpd     : $HTTPD_VERSION"
echo "  apr       : $APR_VERSION"
echo "  apr-util  : $APR_UTIL_VERSION"
echo "  pcre      : $PCRE_VERSION"
echo "  kernel    : $KERNEL_VERSION"
echo ""

docker build \
    --build-arg httpd_version="$HTTPD_VERSION" \
    --build-arg apr_version="$APR_VERSION" \
    --build-arg apr_util_version="$APR_UTIL_VERSION" \
    --build-arg pcre_version="$PCRE_VERSION" \
    --build-arg kernel_version="$KERNEL_VERSION" \
    -t linuxmaster \
    "$@" \
    .
