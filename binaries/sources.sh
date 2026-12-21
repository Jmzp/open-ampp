# Source versions and SHA-256 checksums, taken from the official announcements.
# shellcheck disable=SC2034

HTTPD_VERSION=2.4.72
HTTPD_URL="https://archive.apache.org/dist/httpd/httpd-${HTTPD_VERSION}.tar.gz"
HTTPD_SHA256=4eafe4aeb1066a1b070c50752524be8ab2a4fad82958148035bc0d05fcce1eb9

APR_VERSION=1.7.6
APR_URL="https://archive.apache.org/dist/apr/apr-${APR_VERSION}.tar.gz"
APR_SHA256=6a10e7f7430510600af25fabf466e1df61aaae910bf1dc5d10c44a4433ccc81d

APRUTIL_VERSION=1.6.6
APRUTIL_URL="https://archive.apache.org/dist/apr/apr-util-${APRUTIL_VERSION}.tar.gz"
APRUTIL_SHA256=acd5f38440eda830e40c4fe35c2a6b8119493cfdba9c9d73d985c317beb4e4f8

PCRE2_VERSION=10.49
PCRE2_URL="https://github.com/PCRE2Project/pcre2/releases/download/pcre2-${PCRE2_VERSION}/pcre2-${PCRE2_VERSION}.tar.gz"
PCRE2_SHA256=929f0b20e62879252a15886b06c89f1edef61a363cbd5826fb041080a5e557ae

EXPAT_VERSION=2.9.0
EXPAT_URL="https://github.com/libexpat/libexpat/releases/download/R_${EXPAT_VERSION//./_}/expat-${EXPAT_VERSION}.tar.gz"
EXPAT_SHA256=16afbb9cefead2aa278105cf27d9f597bde7fbf3dbb85015857ca7ca6a4e89ba

OPENSSL_VERSION=3.5.9
OPENSSL_URL="https://github.com/openssl/openssl/releases/download/openssl-${OPENSSL_VERSION}/openssl-${OPENSSL_VERSION}.tar.gz"
OPENSSL_SHA256=603f5602e2eef00d77fbd429d34dcd5822bb301757a1bc9cdb24c670f1eb859a

# MariaDB: one entry per supported LTS version.
mariadb_sha256() {
  case "$1" in
    10.11.20) echo ac5c003f725950a4cbf9829bd9b191b73f8ab0f2630d6dbc6292fc5244d3c7cb ;;
    11.4.14) echo 5295025835da449871518606f50c1134047df978e43939e4553737dd078e1261 ;;
    11.8.10) echo 77d62a86477d5b836da960f5228eb4e13458692ab775f2ad95d55fd4a4d3b117 ;;
    12.3.4) echo 75aae4d48df905734e24a85b955bbcdc43f4b122b450bc4ad2bc92f5d1ac578d ;;
    *) return 1 ;;
  esac
}
mariadb_url() { echo "https://archive.mariadb.org/mariadb-$1/source/mariadb-$1.tar.gz"; }

# static-php-cli: builds PHP as a static binary (CLI + FPM) with the extensions below.
SPC_VERSION=2.8.5
spc_sha256() {
  case "$1" in
    linux-aarch64) echo 675a3840dcdc4ed041fe20eaa54310ce019a9984c1c03951df9ec66df5795213 ;;
    linux-x86_64) echo 523ba4279c54c7a377156c0dd3a36adf92ee64b01e9a7f5e9e2ec084b8e458e5 ;;
    macos-aarch64) echo acf2f25d56d0cbf8e65aa82e5054fef555f7be7c5c38046c6e0819f266d83225 ;;
    macos-x86_64) echo e8b798048f62ca4960764196543b60ae703f7174aa418824cf542aeec1d2cd6a ;;
    *) return 1 ;;
  esac
}
spc_url() { echo "https://github.com/crazywhalecc/static-php-cli/releases/download/${SPC_VERSION}/spc-$1.tar.gz"; }

# XAMPP's default set (bz2, curl, fileinfo, gettext, mbstring, exif, mysqli, pdo_mysql, pdo_sqlite,
# openssl, ftp) plus what common frameworks and phpMyAdmin expect.
PHP_EXTENSIONS="bcmath,bz2,calendar,ctype,curl,dom,exif,fileinfo,filter,ftp,gd,gettext,gmp,iconv,intl,mbregex,mbstring,mysqli,mysqlnd,opcache,openssl,pcntl,pdo,pdo_mysql,pdo_pgsql,pdo_sqlite,pgsql,phar,posix,readline,redis,session,simplexml,soap,sockets,sodium,sqlite3,tokenizer,xml,xmlreader,xmlwriter,xsl,zip,zlib"
# Optional libraries that give GD JPEG, WebP and FreeType support.
PHP_EXTRA_LIBS="libjpeg,libwebp,freetype"

# MySQL: Oracle's official builds, repackaged (see repack-mysql.sh). Only LTS series.
# Oracle numbers rebuilds with a fourth part (8.4.13.1) and then lists only those.
MYSQL_VERSIONS="8.4.13.1"
# Optional SHA-256 pins of Oracle's archives. Oracle publishes MD5 and GnuPG signatures rather
# than SHA-256, so an archive without a pin is taken from Oracle's HTTPS CDN and its SHA-256 and
# MD5 are written to the release notes, to compare with the download page.
mysql_sha256() {
  case "$1" in
    *) return 1 ;;
  esac
}
# Candidate file names per target, most preferred first: the "minimal" Linux builds are stripped
# (Oracle has none for ARM, so its full build is trimmed instead), and macOS builds carry the macOS
# release they were built on.
mysql_candidates() {
  local v=$1 target=$2
  case "$target" in
    linux-x64) echo "mysql-$v-linux-glibc2.28-x86_64-minimal.tar.xz mysql-$v-linux-glibc2.17-x86_64-minimal.tar.xz" ;;
    linux-arm64) echo "mysql-$v-linux-glibc2.28-aarch64-minimal.tar.xz mysql-$v-linux-glibc2.28-aarch64.tar.xz" ;;
    # Oracle has no Intel macOS build of MySQL 8.4 any more; kept in case a series brings it back.
    macos-x64) echo "mysql-$v-macos26-x86_64.tar.gz mysql-$v-macos15-x86_64.tar.gz mysql-$v-macos14-x86_64.tar.gz" ;;
    macos-arm64) echo "mysql-$v-macos26-arm64.tar.gz mysql-$v-macos15-arm64.tar.gz mysql-$v-macos14-arm64.tar.gz" ;;
    windows-x64) echo "mysql-$v-winx64.zip" ;;
    *) return 1 ;;
  esac
}
# The current release of a series lives in Downloads/, older ones in archives/.
mysql_base_urls() {
  local series
  series=$(echo "$1" | cut -d. -f1-2)
  echo "https://cdn.mysql.com/Downloads/MySQL-$series https://cdn.mysql.com/archives/mysql-$series"
}
