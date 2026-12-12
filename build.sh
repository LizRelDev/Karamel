#!/bin/bash

# --- ARCH ---
export ARCH=arm64
export SUBARCH=arm64

# --- TOOLCHAIN PATH ---
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:$PWD/clang/bin"
export CC=$PWD/clang/bin/clang
export CROSS_COMPILE=aarch64-linux-gnu-
export CROSS_COMPILE_ARM32=arm-linux-gnueabi-
export LD=ld.lld
export AR=llvm-ar
export NM=llvm-nm
export OBJCOPY=llvm-objcopy
export OBJDUMP=llvm-objdump
export STRIP=llvm-strip
export LLVM=1
export LLVM_IAS=1

# --- HOST TOOLS ---
export HOSTCC="gcc"
export HOSTCXX="g++"
export HOSTLD="/usr/bin/ld"
export HOSTAR="/usr/bin/ar"

# --- BUILD IDENTITY - menghormati dev sebelumnya ---
export KBUILD_BUILD_USER="LizRelDev&Kaguyaasama"
export KBUILD_BUILD_HOST="By_GengKapak"
export KBUILD_BUILD_TIMESTAMP=$(date -u "+%a %b %d %H:%M:%S UTC %Y")

# --- CLEAN OUT ---
rm -rf out
mkdir -p out

# --- DEFCONFIG ---
make O=out ARCH=arm64 onc_defconfig

# --- BUILD ---
make -j$(nproc --all) O=out ARCH=arm64 CC=$PWD/clang/bin/clang CROSS_COMPILE=aarch64-linux-gnu- CROSS_COMPILE_ARM32=arm-linux-gnueabi- LD=ld.lld AR=llvm-ar NM=llvm-nm OBJCOPY=llvm-objcopy OBJDUMP=llvm-objdump STRIP=llvm-strip LLVM=1 LLVM_IAS=1 HOSTCC=gcc HOSTCXX=g++ HOSTLD=/usr/bin/ld HOSTAR=/usr/bin/ar
