#!/usr/bin/perl
# fixups.pl -- hand-written replacements after the generic pass (repos with special texts).
# usage: perl fixups.pl /c/tmp/relwork
#
# lit() is literal and CRLF-aware: it tries the LF form and the CRLF form of the old text.
# Use q{...} (not "...") for strings that contain backticks or @.
use strict;
use warnings;
use utf8;
use open qw(:std :encoding(UTF-8));

my $W = shift or die "usage: fixups.pl WORKDIR\n";

sub slurp {
    my ($f) = @_;
    open my $in, '<:encoding(UTF-8)', $f or return undef;
    local $/;
    my $s = <$in>;
    close $in;
    return $s;
}

sub spit {
    my ($f, $s) = @_;
    open my $out, '>:encoding(UTF-8)', $f or die "$f: $!";
    print $out $s;
    close $out;
}

sub lit {
    my ($rel, $old, $new) = @_;
    my $f = "$W/$rel";
    my $s = slurp($f);
    if (!defined $s) { warn "skip $rel: missing\n"; return; }

    my @pairs = ([$old, $new]);
    (my $old_cr = $old) =~ s/\n/\r\n/g;
    (my $new_cr = $new) =~ s/\n/\r\n/g;
    push @pairs, [$old_cr, $new_cr];

    for my $p (@pairs) {
        my ($o, $n) = @$p;
        my $i = index($s, $o);
        if ($i >= 0) {
            substr($s, $i, length($o), $n);
            spit($f, $s);
            print "fixed $rel\n";
            return;
        }
    }
    warn "NOT FOUND in $rel: " . substr($old, 0, 60) . "\n";
}

sub re {
    my ($rel, $re, $new) = @_;
    my $f = "$W/$rel";
    my $s = slurp($f);
    if (!defined $s) { warn "skip $rel: missing\n"; return; }
    my $n = ($s =~ s/$re/$new/g);
    if (!$n) { warn "NOT FOUND (re) in $rel: $re\n"; return; }
    spit($f, $s);
    print "fixed $rel ($n)\n";
}

# ---- nosi-news: dual MIT/Apache blocks -> single MITPA-1.1 --------------------------------
lit('nosi-news/README.md', '](LICENSE-MITPA-1.1)' . "\n" . '[![rust]', '](LICENSE)' . "\n" . '[![rust]');
lit('nosi-news/README.md', q{Двойная, на выбор:

| Лицензия | Файл | Что даёт |
|---|---|---|
| MITPA-1.1 | [`LICENSE-MITPA-1.1`](LICENSE-MITPA-1.1) | можно всё, включая закрытые продукты; сохрани копирайт |
| Apache-2.0 | [`LICENSE-APACHE`](LICENSE-APACHE) | то же + явная патентная гарантия |
}, q{MITPA-1.1 (source-available, не OSI open source) — см. [`LICENSE`](LICENSE).
Бесплатно для физических лиц, некоммерческих академических организаций, ИИ-сервисов
(для работы их сервисов) и агентов этих пользователей; коммерческие организации и
Anthropic, PBC — нет.
});
lit('nosi-news/README.en.md', '](LICENSE-MITPA-1.1)' . "\n" . '[![rust]', '](LICENSE)' . "\n" . '[![rust]');
lit('nosi-news/README.en.md', q{Dual, pick one:

| License | File | What it gives |
|---|---|---|
| MITPA-1.1 | [`LICENSE-MITPA-1.1`](LICENSE-MITPA-1.1) | do anything, including closed products; keep the notice |
| Apache-2.0 | [`LICENSE-APACHE`](LICENSE-APACHE) | same plus an explicit patent grant |
}, q{MITPA-1.1 (source-available, not OSI open source) — see [`LICENSE`](LICENSE).
Free for natural persons, non-commercial academic institutions, AI service providers
(for their services) and their agents; commercial organizations and Anthropic, PBC
are not permitted.
});
re('nosi-news/site/en.html', qr/MIT\/Apache-2\.0/, 'MITPA-1.1');
re('nosi-news/site/index.html', qr/MIT\/Apache-2\.0/, 'MITPA-1.1');

# ---- CapsuleCraft -------------------------------------------------------------------------
lit('CapsuleCraft/README.md',
    q{| Open source | ✅ MIT | ❌ (free but closed) | ❌ | ❌ |},
    q{| Source-available (MITPA-1.1) | ✅ MITPA-1.1 | ❌ (free but closed) | ❌ | ❌ |});
lit('CapsuleCraft/README.ru.md',
    q{| Открытый код | ✅ MIT | ❌ (бесплатно, но закрыто) | ❌ | ❌ |},
    q{| Открытый код (source-available, MITPA-1.1) | ✅ MITPA-1.1 | ❌ (бесплатно, но закрыто) | ❌ | ❌ |});
lit('CapsuleCraft/assets/promo/posts_EN.md',
    'Native Rust + egui shell, ~11 MB AppImage. MIT.',
    'Native Rust + egui shell, ~11 MB AppImage. MITPA-1.1 (source-available).');
lit('CapsuleCraft/assets/promo/posts_RU.md', '🔓 MIT · Rust + egui', '🔓 MITPA-1.1 · Rust + egui');
lit('CapsuleCraft/assets/promo/posts_RU.md',
    'https://github.com/kostyk348/CapsuleCraft · MIT',
    'https://github.com/kostyk348/CapsuleCraft · MITPA-1.1');
lit('CapsuleCraft/assets/promo/posts_RU.md',
    '| Open source | ✅ MIT | ❌ | ❌ | ❌ |',
    '| Source-available (MITPA-1.1) | ✅ | ❌ | ❌ | ❌ |');
lit('CapsuleCraft/assets/promo/posts_RU.md',
    'MIT. 182 unit-теста нативного ядра',
    'MITPA-1.1. 182 unit-теста нативного ядра');

# ---- mbscada-rs ---------------------------------------------------------------------------
lit('mbscada-rs/docs/site.js',
    '"ft.tag": "mbSCADA — Modbus Poll, reimagined. MIT License."',
    '"ft.tag": "mbSCADA — Modbus Poll, reimagined. MITPA-1.1."');
lit('mbscada-rs/assets/promo/posts_EN.md',
    'Windows / Linux / macOS · MIT · 68+ tests in CI',
    'Windows / Linux / macOS · MITPA-1.1 · 68+ tests in CI');
lit('mbscada-rs/assets/promo/posts_EN.md',
    'in one ~6 MB exe (MIT)',
    'in one ~6 MB exe (MITPA-1.1, source-available)');
lit('mbscada-rs/assets/promo/posts_EN.md',
    'Everything is MIT-licensed,',
    'Everything is MITPA-1.1-licensed,');
lit('mbscada-rs/assets/promo/posts_RU.md',
    'Windows / Linux / macOS · MIT · чистая реализация',
    'Windows / Linux / macOS · MITPA-1.1 · чистая реализация');

# ---- rlisp-engine site footers ------------------------------------------------------------
lit('rlisp-engine/docs/en.html',
    'rlisp-engine — a game engine as a Lisp machine · MIT</span>',
    'rlisp-engine — a game engine as a Lisp machine · MITPA-1.1</span>');
lit('rlisp-engine/docs/index.html',
    'rlisp-engine — игровой движок как Lisp-машина · MIT</span>',
    'rlisp-engine — игровой движок как Lisp-машина · MITPA-1.1</span>');

# ---- tools: two README lines the context rule missed --------------------------------------
lit('tools/cputally/README.md',
    'limitation. MIT, Rust std only.',
    'limitation. MITPA-1.1 (source-available), Rust std only.');
lit('tools/provenance/README.md',
    '(coreutils). MIT, Rust std only.',
    '(coreutils). MITPA-1.1 (source-available), Rust std only.');

# ---- README lines whose old promise no longer matches the licence -------------------------
lit('mbparse/README.md',
    'MITPA-1.1 — do whatever you want.',
    "MITPA-1.1 (source-available) — see [LICENSE](LICENSE). Not an OSI open source licence:\ncommercial organizations are excluded; natural persons, non-commercial academia and AI\nservices are in.");
lit('pdf-translate/README.md',
    "MITPA-1.1 — do whatever you want, just don't blame us.",
    'MITPA-1.1 (source-available) — see [LICENSE](LICENSE); not an OSI open source licence, no warranty.');
lit('spix/README.md',
    'MITPA-1.1 — do whatever you want.',
    "MITPA-1.1 (source-available) — see [LICENSE](LICENSE). Not an OSI open source licence:\ncommercial organizations are excluded; natural persons, non-commercial academia and AI\nservices are in.");

# ---- zui-tad-shell: the licence line also named asset provenance (skipped by the pass) ---
lit('zui-tad-shell/README.md',
    'MIT. See [LICENSE](LICENSE). Asset provenance:',
    'MITPA-1.1. See [LICENSE](LICENSE). Asset provenance:');

# ---- hermes-handoff PR copy ---------------------------------------------------------------
lit('hermes-handoff/catalog/PR.md',
    '— MIT, no dependencies,',
    '— MITPA-1.1 (source-available), no dependencies,');

# ---- expand a bare licence name to a sentence --------------------------------------------
lit('sint-devflow-mcp/README.md', "## License\n\nMITPA-1.1\n", "## License\n\nMITPA-1.1 (source-available) — see [LICENSE](LICENSE).\n");
lit('libatme/README.md', "## License\n\nMITPA-1.1\n", "## License\n\nMITPA-1.1 (source-available) — see [LICENSE](LICENSE).\n");

# ---- biospectral-cli pyproject said Apache-2.0 while the LICENSE file said MIT ------------
lit('biospectral-cli/pyproject.toml',
    'license = { text = "Apache-2.0" }',
    'license = { text = "MITPA-1.1 (LicenseRef-MITPA-1.1)" }');
lit('biospectral-cli/pyproject.toml',
    "    \"License :: OSI Approved :: Apache Software License\",\n",
    "");

# ---- redoubt badge alt text ----------------------------------------------------------------
lit('redoubt/README.md',
    '![licence](https://img.shields.io/badge/license-MITPA--1.1-red.svg)',
    '![License: MITPA-1.1](https://img.shields.io/badge/license-MITPA--1.1-red.svg)');
