#!/usr/bin/perl
# fixups2.pl -- second round: leftover statements and one over-applied replacement.
use strict;
use warnings;
use utf8;
use open qw(:std :encoding(UTF-8));
my $W = shift or die "usage: fixups2.pl WORKDIR\n";

sub lit {
    my ($rel, $old, $new) = @_;
    my $f = "$W/$rel";
    open my $in, '<:encoding(UTF-8)', $f or do { warn "skip $rel\n"; return; };
    local $/;
    my $s = <$in>;
    close $in;
    my $i = index($s, $old);
    if ($i < 0) { warn "NOT FOUND $rel: " . substr($old, 0, 50) . "\n"; return; }
    substr($s, $i, length($old), $new);
    open my $out, '>:encoding(UTF-8)', $f or die "$f: $!";
    print $out $s;
    close $out;
    print "fixed $rel\n";
}

lit('CapsuleCraft/assets/promo/posts_RU.md',
    '· MITPA-1.1PA-1.1PA-1.1',
    '· MITPA-1.1');
lit('CapsuleCraft/assets/promo/posts_EN.md',
    'Rust/egui, MIT, fully offline.',
    'Rust/egui, MITPA-1.1 (source-available), fully offline.');
lit('CapsuleCraft/assets/promo/posts_EN.md',
    'https://github.com/kostyk348/CapsuleCraft · MIT.',
    'https://github.com/kostyk348/CapsuleCraft · MITPA-1.1.');
lit('homeo/BEAUTY.md',
    '112 тестов, MIT."',
    '112 тестов, MITPA-1.1."');
lit('mbscada-rs/assets/promo/posts_EN.md',
    'One ~6 MB executable, MIT.',
    'One ~6 MB executable, MITPA-1.1 (source-available).');
lit('mbscada-rs/assets/promo/posts_RU.md',
    'распространяется по MIT.',
    'распространяется по MITPA-1.1.');
lit('mbscada-rs/docs/site.js',
    '"ft.tag": "mbSCADA — Modbus Poll, переосмысленный. Лицензия MIT."',
    '"ft.tag": "mbSCADA — Modbus Poll, переосмысленный. Лицензия MITPA-1.1."');
lit('rlisp-engine/docs/openxcom-port.md',
    '| Лицензия | rlisp-engine MIT; OpenXcom GPL-3.0 |',
    '| Лицензия | rlisp-engine MITPA-1.1; OpenXcom GPL-3.0 |');
lit('rlisp-engine/RELEASE_NOTES.md',
    'Код — MIT. Ассеты игр процедурные.',
    'Код — MITPA-1.1. Ассеты игр процедурные.');
lit('sint-jcr/BEAUTY.md',
    '24-server MCP catalog. MIT."',
    '24-server MCP catalog. MITPA-1.1."');
lit('brev/docs/SPEC.md',
    'MIT (текущая) или AGPL, как у N-OSI?',
    'MITPA-1.1 (текущая) или AGPL, как у N-OSI?');
