#!bin/bash

set -uo pipefail

script_name=`basename "$0"`
script_abs_name=`readlink -f "$0"`
script_path=`dirname "$script_abs_name"`

src_dir=`readlink -f "$script_path"/../src`

cd "$src_dir"
if [ $? -ne 0 ]; then exit 1; fi

download_file()
{
    local url=$1
    local file_name=${2:-}

    if [ -z "$file_name" ]
    then
        file_name=`basename "$url"`
    fi

    # file already exists
    if [ -f "$src_dir"/"$file_name" ]
    then
        return 0
    fi

    # delete old version file
    local package_name=${file_name%%-*}
    find "$src_dir" -maxdepth 1 -type f -name "${package_name}*" -delete

    echo "start download $url -> $file_name"
    curl -fSL -o "$file_name" "$url"
    if [ $? -ne 0 ]; then exit 1; fi

    return 0
}

download_patch()
{
    local url=$1
    local file_name=${2:-}

    if [ -z "$file_name" ]
    then
        file_name=`basename "$url"`
    fi

    # file already exists
    if [ -f "$src_dir"/"$file_name" ]
    then
        return 0
    fi

    echo "start download $url -> $file_name"
    curl -fSL -o "$file_name" "$url"
    if [ $? -ne 0 ]; then exit 1; fi
}

download_file 'https://ftp.gnu.org/gnu/binutils/binutils-2.47.tar.xz'
download_file 'https://ftp.gnu.org/gnu/gmp/gmp-6.3.0.tar.xz'
download_file 'https://ftp.gnu.org/gnu/mpfr/mpfr-4.2.2.tar.xz'
download_file 'https://ftp.gnu.org/gnu/mpc/mpc-1.3.1.tar.gz'
download_file 'https://ftp.gnu.org/gnu/gcc/gcc-16.2.0/gcc-16.2.0.tar.xz'
download_patch 'https://mirrors.tuna.tsinghua.edu.cn/gentoo/distfiles/65/gcc-16.2.0-patches-1.tar.xz' 'gcc_patch-16.2.0-1.tar.xz'
download_file 'https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.67.tar.xz'
download_file 'https://ftp.gnu.org/gnu/glibc/glibc-2.44.tar.xz'
download_patch 'https://mirrors.tuna.tsinghua.edu.cn/gentoo/distfiles/ca/glibc-2.44-patches-1.tar.xz' 'glibc_patch-2.44-1.tar.xz'
download_file 'https://ftp.gnu.org/gnu/m4/m4-1.4.21.tar.xz'
download_file 'https://ftp.gnu.org/gnu/ncurses/ncurses-6.6.tar.gz'
download_file 'https://ftp.gnu.org/gnu/bash/bash-5.3.tar.gz'
download_file 'https://ftp.gnu.org/gnu/coreutils/coreutils-9.12.tar.xz'
download_file 'https://ftp.gnu.org/gnu/diffutils/diffutils-3.12.tar.xz'
download_file 'https://astron.com/pub/file/file-5.48.tar.gz'
download_file 'https://ftp.gnu.org/gnu/findutils/findutils-4.11.0.tar.xz'
download_file 'https://ftp.gnu.org/gnu/gawk/gawk-5.4.1.tar.xz'
download_file 'https://ftp.gnu.org/gnu/grep/grep-3.12.tar.xz'
download_file 'https://ftp.gnu.org/gnu/gzip/gzip-1.15.tar.xz'
download_file 'https://ftp.gnu.org/gnu/make/make-4.4.1.tar.gz'
download_file 'https://ftp.gnu.org/gnu/patch/patch-2.8.1.tar.xz'
download_file 'https://ftp.gnu.org/gnu/sed/sed-4.10.tar.xz'
download_file 'https://ftp.gnu.org/gnu/tar/tar-1.35.tar.xz'
download_patch 'https://gitlab.archlinux.org/archlinux/packaging/packages/tar/-/raw/main/fix-libacl-conflicts.patch' 'tar-1.35-fix-libacl-conflicts.patch'
download_file 'https://github.com/tukaani-project/xz/releases/download/v5.8.5/xz-5.8.5.tar.xz'
download_file 'https://ftp.gnu.org/gnu/gettext/gettext-1.0.tar.xz'
download_file 'https://ftp.gnu.org/gnu/bison/bison-3.8.2.tar.xz'
download_file 'https://www.cpan.org/src/5.0/perl-5.44.0.tar.xz'
download_file 'https://www.python.org/ftp/python/3.15.2/Python-3.15.2.tar.xz'
download_file 'https://pypi.org/packages/source/f/flit-core/flit_core-4.2.0.tar.gz'
download_file 'https://pypi.org/packages/source/p/packaging/packaging-26.4.tar.gz'
download_file 'https://pypi.org/packages/source/w/wheel/wheel-0.48.0.tar.gz'
download_file 'https://pypi.org/packages/source/s/setuptools/setuptools-84.2.1.tar.gz'
download_file 'https://pypi.org/packages/source/M/MarkupSafe/markupsafe-3.0.4.tar.gz'
download_file 'https://pypi.org/packages/source/J/Jinja2/jinja2-3.1.6.tar.gz'
download_file 'https://github.com/ninja-build/ninja/archive/v1.13.2/ninja-1.13.2.tar.gz'
download_file 'https://github.com/mesonbuild/meson/releases/download/1.12.1/meson-1.12.1.tar.gz'
download_file 'https://ftp.gnu.org/gnu/texinfo/texinfo-7.3.tar.xz'
download_file 'https://www.kernel.org/pub/linux/utils/util-linux/v2.42/util-linux-2.42.4.tar.xz'
download_file 'https://www.kernel.org/pub/linux/docs/man-pages/man-pages-6.17.tar.xz'
download_file 'https://github.com/Mic92/iana-etc/releases/download/20260310/iana-etc-20260310.tar.gz'
download_file 'https://data.iana.org/time-zones/releases/tzdata2026f.tar.gz' 'tzdata-2026f.tar.gz'
download_file 'https://zlib.net/fossils/zlib-1.4.tar.gz'
download_file 'https://www.sourceware.org/pub/bzip2/bzip2-1.0.8.tar.gz'
download_patch 'https://www.linuxfromscratch.org/patches/lfs/13.0/bzip2-1.0.8-install_docs-1.patch'
download_file 'https://github.com/lz4/lz4/releases/download/v1.10.0/lz4-1.10.0.tar.gz'
download_file 'https://github.com/facebook/zstd/releases/download/v1.5.7/zstd-1.5.7.tar.gz'
download_file 'https://ftp.gnu.org/gnu/readline/readline-8.3.tar.gz'
download_file 'https://github.com/PCRE2Project/pcre2/releases/download/pcre2-10.49/pcre2-10.49.tar.gz'
download_file 'https://ftp.gnu.org/gnu/bc/bc-1.08.2.tar.gz'
download_file 'https://github.com/westes/flex/releases/download/v2.7.15/flex-2.7.15.tar.gz'
download_file 'https://distfiles.ariadne.space/pkgconf/pkgconf-3.0.11.tar.xz'
download_file 'https://download.savannah.gnu.org/releases/attr/attr-2.5.2.tar.gz'
download_file 'https://download.savannah.gnu.org/releases/acl/acl-2.4.0.tar.xz'
download_file 'https://www.kernel.org/pub/linux/libs/security/linux-privs/libcap2/libcap-2.78.tar.xz'
download_file 'https://github.com/besser82/libxcrypt/releases/download/v4.5.2/libxcrypt-4.5.2.tar.xz'
download_file 'https://github.com/shadow-maint/shadow/releases/download/4.20.4/shadow-4.20.4.tar.xz'
download_file 'https://sourceforge.net/projects/psmisc/files/psmisc/psmisc-23.7.tar.xz'
download_file 'https://ftp.gnu.org/gnu/libtool/libtool-2.6.2.tar.xz'
download_file 'https://ftp.gnu.org/gnu/gdbm/gdbm-1.26.tar.gz'
download_file 'https://ftp.gnu.org/gnu/gperf/gperf-3.3.tar.gz'
download_file 'https://github.com/libexpat/libexpat/releases/download/R_2_11_0/expat-2.11.0.tar.xz'
download_file 'https://www.greenwoodsoftware.com/less/less-710.tar.gz'
download_file 'https://ftp.gnu.org/gnu/autoconf/autoconf-2.73.tar.xz'
download_file 'https://ftp.gnu.org/gnu/automake/automake-1.18.tar.xz'
download_file 'https://github.com/openssl/openssl/releases/download/openssl-4.1.1/openssl-4.1.1.tar.gz'
download_file 'https://sourceware.org/ftp/elfutils/0.195/elfutils-0.195.tar.bz2'
download_file 'https://github.com/libffi/libffi/releases/download/v3.5.2/libffi-3.5.2.tar.gz'
download_file 'https://sqlite.org/2026/sqlite-autoconf-3540100.tar.gz'
download_file 'https://ftp.gnu.org/gnu/groff/groff-1.24.1.tar.gz'
download_file 'https://download.savannah.gnu.org/releases/libpipeline/libpipeline-1.5.8.tar.gz'
download_file 'https://github.com/vim/vim/archive/refs/tags/v9.2.1453.tar.gz' 'vim-9.2.1453.tar.gz'
download_file 'https://www.kernel.org/pub/linux/utils/kernel/kmod/kmod-34.4.tar.xz'
download_file 'https://www.kernel.org/pub/linux/utils/net/iproute2/iproute2-7.3.0.tar.xz'
download_file 'https://www.kernel.org/pub/linux/utils/kbd/kbd-2.9.0.tar.xz'
download_patch 'https://www.linuxfromscratch.org/patches/lfs/13.0/kbd-2.9.0-backspace-1.patch'
download_file 'https://github.com/systemd/systemd/archive/refs/tags/v262.2.tar.gz' 'systemd-262.2.tar.gz'
download_file 'https://dbus.freedesktop.org/releases/dbus/dbus-1.16.2.tar.xz'

download_file 'https://ftp.gnu.org/gnu/libtasn1/libtasn1-4.21.0.tar.gz'
download_file 'https://github.com/lfs-book/make-ca/archive/v1.16.1/make-ca-1.16.1.tar.gz' 'make_ca-1.16.1.tar.gz'
download_file 'https://github.com/p11-glue/p11-kit/releases/download/0.26.2/p11-kit-0.26.2.tar.xz'
download_file 'https://github.com/thom311/libnl/releases/download/libnl3_12_0/libnl-3.12.0.tar.gz'
download_file 'https://github.com/htop-dev/htop/releases/download/3.4.1/htop-3.4.1.tar.xz'
download_file 'https://gitlab.com/OldManProgrammer/unix-tree/-/archive/2.3.2/unix-tree-2.3.2.tar.gz'
download_file 'https://ftp.gnu.org/gnu/libunistring/libunistring-1.4.2.tar.gz'
download_file 'https://ftp.gnu.org/gnu/libidn/libidn2-2.3.8.tar.gz'
download_file 'https://github.com/iputils/iputils/releases/download/20250605/iputils-20250605.tar.xz'
download_file 'https://github.com/rockdaboot/libpsl/releases/download/0.21.5/libpsl-0.21.5.tar.gz'
download_file 'https://curl.se/download/curl-8.24.0.tar.xz'
download_file 'https://www.kernel.org/pub/software/scm/git/git-2.56.1.tar.xz'
download_file 'https://download.gnome.org/sources/libxml2/2.15/libxml2-2.15.3.tar.xz'

exit 0
