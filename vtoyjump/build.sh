#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
SRC_DIR="$SCRIPT_DIR/vtoyjump"
OUT_DIR="$SCRIPT_DIR/../INSTALL/ventoy"

CC32="${MINGW32_CC:-i686-w64-mingw32-gcc}"
CC64="${MINGW64_CC:-x86_64-w64-mingw32-gcc}"

SRCS="
$SRC_DIR/fat_io_lib/fat_access.c
$SRC_DIR/fat_io_lib/fat_cache.c
$SRC_DIR/fat_io_lib/fat_filelib.c
$SRC_DIR/fat_io_lib/fat_format.c
$SRC_DIR/fat_io_lib/fat_misc.c
$SRC_DIR/fat_io_lib/fat_string.c
$SRC_DIR/fat_io_lib/fat_table.c
$SRC_DIR/fat_io_lib/fat_write.c
$SRC_DIR/xz-embedded-20130513/linux/lib/decompress_unxz.c
$SRC_DIR/setupmon.c
$SRC_DIR/vtoyjump.c
"

COMMON_CFLAGS="
-O2
-DSTATIC=static
-DINIT=
-DFATFS_INC_FORMAT_SUPPORT=0
-DWIN32
-D_WIN32_WINNT=0x0601
-DNDEBUG
-D_CONSOLE
-D_LIB
-DMINGW_HAS_SECURE_API=1
-I$SRC_DIR
-I$SRC_DIR/fat_io_lib
-I$SRC_DIR/xz-embedded-20130513/linux/include
-I$SRC_DIR/xz-embedded-20130513/linux/include/linux
-I$SRC_DIR/xz-embedded-20130513/userspace
-ffunction-sections
-fdata-sections
"

COMMON_LDFLAGS="
-mwindows
-static-libgcc
-Wl,--gc-sections
-s
-lkernel32
-luser32
-ladvapi32
-lshell32
-lole32
-luuid
"

mkdir -p "$OUT_DIR"

echo "Building vtoyjump32.exe with $CC32 ..."
"$CC32" $COMMON_CFLAGS -DVTOY_BIT=32 $SRCS -o "$OUT_DIR/vtoyjump32.exe" $COMMON_LDFLAGS

echo "Building vtoyjump64.exe with $CC64 ..."
"$CC64" $COMMON_CFLAGS -DVTOY_BIT=64 $SRCS -o "$OUT_DIR/vtoyjump64.exe" $COMMON_LDFLAGS

ls -la "$OUT_DIR/vtoyjump32.exe" "$OUT_DIR/vtoyjump64.exe"
