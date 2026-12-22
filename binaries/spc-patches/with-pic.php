<?php
// Loaded by static-php-cli (`spc build --with-added-patch`) at every patch point.
// PHP 8.6 rejects --with-pic (Libtool 2.5 renamed it --enable-pic), but static-php-cli 2.8.5
// still passes it. Libtool keeps accepting --with-pic, so drop only PHP's check.
if (patch_point() !== 'before-php-buildconf') {
    return;
}
$m4 = SOURCE_PATH . '/php-src/build/php.m4';
$text = file_get_contents($m4);
$fixed = preg_replace('/AS_VAR_IF\(\[with_pic\], \[\], \[\], \[AC_MSG_ERROR\(.*?\]\)\)\]\)/s', 'dnl open-ampp: --with-pic check removed (see binaries/spc-patches/with-pic.php)', $text, 1, $count);
if ($count === 1) {
    file_put_contents($m4, $fixed);
    logger()->info('open-ampp: PHP accepts --with-pic again');
}
