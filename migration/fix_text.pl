#!/usr/bin/perl
# fix_text.pl -- rewrite current-licence statements in READMEs, docs and site pages
# from MIT / "MIT OR Apache-2.0" to MITPA-1.1.
#
# Only lines that speak about licensing are touched. Third-party mentions (Tabler icons, the
# Wayland protocol, SIL OFL fonts, mistral.rs, bundled skills) are skipped on purpose.
use strict;
use warnings;
use utf8;
use open qw(:std :encoding(UTF-8));

my @skip = (
    qr/Wayland/i, qr/Tabler/i, qr/3\.34\.1/, qr/\bOFL\b/, qr/mistral/i,
    qr/z-ai/i, qr/pi-subs/i, qr/Mario Zechner/i, qr/Asset provenance/i,
);

my $fixed = 0;
for my $f (@ARGV) {
    open my $in, '<:encoding(UTF-8)', $f or do { warn "skip $f: $!\n"; next; };
    my @lines = <$in>;
    close $in;
    my $changed = 0;
    for my $line (@lines) {
        my $orig = $line;
        my $skipped = 0;
        for my $r (@skip) { if ($line =~ $r && $line =~ /\bMIT\b/) { $skipped = 1; last; } }
        if (!$skipped) {
            # 1. badge URLs and their alt text
            if ($line =~ /img\.shields\.io/ && $line =~ /\bMIT\b/) {
                $line =~ s{https?://img\.shields\.io/badge/[^)\]\s"']+}{https://img.shields.io/badge/license-MITPA--1.1-red.svg}g;
                $line =~ s/\[!\[[^\]]*\]/[![License: MITPA-1.1]/;
                $line =~ s/!\[[^\]]*license[^\]]*\]/![License: MITPA-1.1]/i;
                $line =~ s/alt="[^"]*"/alt="License: MITPA-1.1"/;
                $line =~ s{https?://opensource\.org/licenses/MIT}{LICENSE}g;
                $line =~ s/\]\(#license\)/](LICENSE)/;
            }
            # 2. prose that states the licence
            my $licence_context =
                   $line =~ /licen[cs]e|лиценз/i
                || $line =~ /^\s*MIT\b/
                || $line =~ /\bMIT\s*©/
                || $line =~ /\[MIT\]\(/
                || $line =~ /\bMIT\s*·/
                || $line =~ /\bMIT\s*—/
                || $line =~ /\bMIT\.\s*$/
                || $line =~ /\(MIT\)/
                || $line =~ />\s*MIT\s*</
                || $line =~ /^\s*<[^>]+>\s*MIT\b/
                || $line =~ /MIT OR Apache-2\.0/;
            if ($licence_context) {
                $line =~ s/\bMIT OR Apache-2\.0\b/MITPA-1.1/g;
                $line =~ s/\bMIT-licensed\b/MITPA-1.1-licensed/g;
                $line =~ s/\bMIT License\b/MITPA-1.1/g;
                $line =~ s/\bMIT licence\b/MITPA-1.1 (source-available)/g;
                $line =~ s/\bMIT license\b/MITPA-1.1 (source-available)/g;
                $line =~ s/\bMIT\b/MITPA-1.1/g;
            }
        }
        $changed = 1 if $line ne $orig;
    }
    if ($changed) {
        open my $out, '>:encoding(UTF-8)', $f or die "$f: $!";
        print $out @lines;
        close $out;
        print "fixed $f\n";
        $fixed++;
    }
}
print "files changed: $fixed\n";
