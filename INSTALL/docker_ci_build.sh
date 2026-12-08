#!/bin/sh

VTOY_PATH=$PWD/..

date +"%Y/%m/%d %H:%M:%S"
echo downloading environment ...

CACHE_DIR=$VTOY_PATH/.cache
mkdir -p "$CACHE_DIR"

download() {
    URL=$1
    DESTINATION=$2
    FILENAME=${3:-$(basename "$DESTINATION")}
    if [ ! -f "$CACHE_DIR/$FILENAME" ]; then
        wget -q -O "$CACHE_DIR/$FILENAME" "$URL" || { rm -f "$CACHE_DIR/$FILENAME"; exit 1; }
    fi
    mkdir -p "$(dirname "$DESTINATION")"
    cp "$CACHE_DIR/$FILENAME" "$DESTINATION"
}

download "https://github.com/ventoy/vtoytoolchain/releases/download/1.0/dietlibc-0.34.tar.xz" "$VTOY_PATH/DOC/dietlibc-0.34.tar.xz"
download "https://github.com/ventoy/vtoytoolchain/releases/download/1.0/musl-1.2.1.tar.gz" "$VTOY_PATH/DOC/musl-1.2.1.tar.gz"
download "https://github.com/ventoy/vtoytoolchain/releases/download/1.0/grub-2.04.tar.xz" "$VTOY_PATH/GRUB2/grub-2.04.tar.xz"
download "https://codeload.github.com/tianocore/edk2/zip/edk2-stable201911" "$VTOY_PATH/EDK2/edk2-edk2-stable201911.zip"
download "https://github.com/ventoy/vtoytoolchain/releases/download/1.0/gcc-linaro-7.4.1-2019.02-x86_64_aarch64-linux-gnu.tar.xz" "/opt/gcc-linaro-7.4.1-2019.02-x86_64_aarch64-linux-gnu.tar.xz"
download "https://github.com/ventoy/vtoytoolchain/releases/download/1.0/aarch64--uclibc--stable-2020.08-1.tar.bz2" "/opt/aarch64--uclibc--stable-2020.08-1.tar.bz2"
download "https://github.com/ventoy/vtoytoolchain/releases/download/1.0/mips-loongson-gcc7.3-2019.06-29-linux-gnu.tar.gz" "/opt/mips-loongson-gcc7.3-2019.06-29-linux-gnu.tar.gz"
download "https://github.com/ventoy/musl-cross-make/releases/download/latest/output.tar.bz2" "/opt/output.tar.bz2"
download "https://codeload.github.com/relan/exfat/zip/v1.3.0" "$VTOY_PATH/ExFAT/exfat-1.3.0.zip"
download "https://codeload.github.com/libfuse/libfuse/zip/fuse-2.9.9" "$VTOY_PATH/ExFAT/libfuse-fuse-2.9.9.zip"

date +"%Y/%m/%d %H:%M:%S"
echo downloading environment finish...



date +"%Y/%m/%d %H:%M:%S"
echo downloading upstream pre-built binrary files ...

#7za.exe 
echo "download 7za.exe"
mkdir -p $VTOY_PATH/INSTALL/ventoy/7z/64  $VTOY_PATH/INSTALL/ventoy/7z/32
rm -f $VTOY_PATH/INSTALL/ventoy/7z/64/7za.xz $VTOY_PATH/INSTALL/ventoy/7z/32/7za.xz
download "https://github.com/ventoy/7zip/releases/download/ventoy-7zip-2605/7za-x64.exe" "$VTOY_PATH/INSTALL/ventoy/7z/64/7za" "ventoy-7zip-2605-7za-x64.exe"
download "https://github.com/ventoy/7zip/releases/download/ventoy-7zip-2605/7za-x86.exe" "$VTOY_PATH/INSTALL/ventoy/7z/32/7za" "ventoy-7zip-2605-7za-x86.exe"
download "https://github.com/ventoy/7zip/releases/download/ventoy-7zip-2605/SHA256SUMS" "/tmp/7z-checksum" "ventoy-7zip-2605-SHA256SUMS"
sed "s#7za-x64.exe#$VTOY_PATH/INSTALL/ventoy/7z/64/7za#g"  -i /tmp/7z-checksum
sed "s#7za-x86.exe#$VTOY_PATH/INSTALL/ventoy/7z/32/7za#g"  -i /tmp/7z-checksum
sha256sum -c /tmp/7z-checksum || exit 1
echo "7za checksum success"
xz --check=crc32 $VTOY_PATH/INSTALL/ventoy/7z/64/7za
xz --check=crc32 $VTOY_PATH/INSTALL/ventoy/7z/32/7za


#



echo downloading upstream pre-built binrary files finish...


sh all_in_one.sh CI
