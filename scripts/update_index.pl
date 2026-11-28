#!/usr/bin/perl

# Regenerate the generated parts of the docs from the docs themselves, after
# entries have been added, removed or renamed:
#
#   README.md              the table of contents ("## 目次" to the end)
#   01-chapter1.md         the index of the ### items, right after the "# " title
#   02-chapter2.md         the index of chapter 2 ("## 索引" to the end)
#   acme/*.md              the title line and the navigation lines at the top and
#                          at the bottom (before the footnotes)
#
#   perl scripts/update_index.pl [--check] [DOCSDIR]     (default: docs)
#
#   --check   do not write; list the files that are not up to date and exit with 1
#
# Everything else in the files is left as it is. A new file under acme/ (for
# example acme/Q.md) only needs a "## " heading for each entry; the title and
# navigation lines are added. The order of the files is 0-9, A..Z, others.
#
# It also warns about chapter 2 entries placed in a file that does not match
# their name (the file is chosen by the first letter after "Acme::").
#
# Exit status: 0 on success (with --check: if everything is up to date), 1 otherwise.

use strict;
use warnings;
use utf8;

use Getopt::Long;
use File::Basename qw(basename);
use FindBin;
use lib "$FindBin::Bin/lib";
use AcmeDocs qw(read_lines write_lines code_mask heading_text heading_md heading_anchors);

our $VERSION = '0.01';

binmode STDOUT, ':encoding(UTF-8)';
binmode STDERR, ':encoding(UTF-8)';

my $check = 0;
GetOptions( 'check' => \$check ) or die "usage: $0 [--check] [DOCSDIR]\n";
my $docs = shift // 'docs';
die "usage: $0 [--check] [DOCSDIR]\n" if @ARGV;
die "$docs: no such directory\n" unless -d $docs;

# Kept in step with tools/split.py, which generated these parts first.
my $readme       = 'README.md';
my $chapter1     = '01-chapter1.md';
my $chapter2     = '02-chapter2.md';
my $acme_dir     = 'acme';
my $index_anchor = 'chapter1-index';

my ( @changed, $warnings );

# ---- acme/*.md ----
my @keys = sort { key_order($a) <=> key_order($b) or $a cmp $b }
    map { basename( $_, '.md' ) } glob "$docs/$acme_dir/*.md";
die "$docs/$acme_dir/*.md not found\n" unless @keys;

my ($chapter2_title) = map { heading_text($_) } grep { /^# / } read_lines("$docs/$chapter2");
die "$docs/$chapter2: no \"# \" title\n" unless defined $chapter2_title;

my %entries;    # key => [ [ name, anchor ], ... ]
for my $i ( 0 .. $#keys ) {
    my $k    = $keys[$i];
    my $file = "$docs/$acme_dir/$k.md";
    my @lines = read_lines($file);

    my @nav = ("[凡例・索引](../$chapter2)");
    unshift @nav, "[← $keys[$i - 1]]($keys[$i - 1].md)" if $i > 0;
    push @nav, "[$keys[$i + 1] →]($keys[$i + 1].md)" if $i < $#keys;
    my $navline = join ' | ', @nav;

    update( $file, \@lines, acme_page( \@lines, "# $chapter2_title：$k", $navline ) );

    for my $h ( heading_anchors(@lines) ) {
        my ( undef, $line, $anchor ) = @$h;
        next unless $line =~ /^## /;
        my $name = heading_text($line);
        push @{ $entries{$k} }, [ $name, $anchor ];
        my $want = acme_key($name);
        if ( $want ne $k ) {
            warn "$file: \"$name\" は $want.md に置く名前\n";
            $warnings++;
        }
    }
}

# ---- 02-chapter2.md ----
{
    my $file  = "$docs/$chapter2";
    my @lines = read_lines($file);
    my @index = ( '## 索引', '' );
    for my $k (@keys) {
        push @index, "### [$k]($acme_dir/$k.md)", '';
        push @index, join( ' · ', map { my $n = $_->[0] =~ s/_/\\_/gr; "[$n]($acme_dir/$k.md#$_->[1])" } @{ $entries{$k} || [] } ), '';
    }
    pop @index;
    update( $file, \@lines, replace_tail( $file, \@lines, '## 索引', @index ) );
}

# ---- 01-chapter1.md ----
{
    my $file    = "$docs/$chapter1";
    my @lines   = read_lines($file);
    my @code    = code_mask(@lines);
    my @entries = map { "[" . heading_md( $_->[1] ) . "](#$_->[2])" } grep { $_->[1] =~ /^### / } heading_anchors(@lines);
    my $head    = qq{<a name="$index_anchor"></a>**索引**（} . scalar(@entries) . '項目）';
    my @new     = @lines;
    my ($at)    = grep { !$code[$_] && $lines[$_] =~ /^<a name="\Q$index_anchor\E"><\/a>/ } 0 .. $#lines;
    if ( defined $at ) {
        splice @new, $at, 3, $head, '', join( ' · ', @entries );
    }
    else {
        my ($title) = grep { !$code[$_] && $lines[$_] =~ /^# / } 0 .. $#lines;
        die "$file: no \"# \" title\n" unless defined $title;
        splice @new, $title + 1, 0, '', $head, '', join( ' · ', @entries );
    }
    update( $file, \@lines, \@new );
}

# ---- README.md ----
{
    my $file  = "$docs/$readme";
    my @lines = read_lines($file);
    my @toc   = ( '## 目次', '' );
    for my $path ( sort map { basename($_) } grep { basename($_) ne $readme } glob "$docs/*.md" ) {
        my ($title) = map { heading_text($_) } grep { /^# / } read_lines("$docs/$path");
        push @toc, "- [" . ( $title // $path ) . "]($path)";
        push @toc, "  - [索引]($path#$index_anchor)" if $path eq $chapter1;
        push @toc, '  - ' . join( ' · ', map { "[$_]($acme_dir/$_.md)" } @keys ) if $path eq $chapter2;
    }
    update( $file, \@lines, replace_tail( $file, \@lines, '## 目次', @toc ) );
}

if ($check) {
    print "更新が必要: $_\n" for @changed;
    printf "%s\n", @changed ? "更新が必要なファイル: " . @changed : '自動生成部分は最新';
}
else {
    print "更新: $_\n" for @changed;
    printf "更新したファイル: %d\n", scalar @changed;
}
printf "警告: %d\n", $warnings if $warnings;
exit( ( $check && @changed ) || $warnings ? 1 : 0 );

# ------------------------------------------------------------

# Write the new lines if they differ (or, with --check, just record the file).
sub update {
    my ( $file, $old, $new ) = @_;
    return if join( "\n", @$old ) eq join( "\n", @$new );
    push @changed, $file;
    write_lines( $file, @$new ) unless $check;
}

# Replace everything from the heading line to the end of the file.
sub replace_tail {
    my ( $file, $lines, $heading, @tail ) = @_;
    my @code = code_mask(@$lines);
    my ($at) = grep { !$code[$_] && $lines->[$_] eq $heading } 0 .. $#$lines;
    my @head = defined $at ? @$lines[ 0 .. $at - 1 ] : ( @$lines, '' );
    pop @head while @head && $head[-1] !~ /\S/;
    return [ @head, '', @tail ];
}

# A page of chapter 2: title, navigation, entries, "---", navigation, footnotes.
sub acme_page {
    my ( $lines, $title, $navline ) = @_;
    my @code = code_mask(@$lines);
    my $is_nav = qr/^(?:\[← [^\]]*\]\([^)]*\) \| )?\[凡例・索引\]\([^)]*\)(?: \| \[[^\]]* →\]\([^)]*\))?$/;

    # split off the footnote definitions at the end
    my ($fn) = grep { !$code[$_] && $lines->[$_] =~ /^\[\^\d+\]:/ } 0 .. $#$lines;
    my @body  = defined $fn ? @$lines[ 0 .. $fn - 1 ] : @$lines;
    my @notes = defined $fn ? @$lines[ $fn .. $#$lines ] : ();

    # drop the old title and navigation lines, and the "---" before the bottom one
    my @bcode = code_mask(@body);
    my @keep;
    for my $i ( 0 .. $#body ) {
        next if !$bcode[$i] && ( $body[$i] =~ $is_nav || ( !@keep && $body[$i] =~ /^# / ) );
        push @keep, $body[$i];
    }
    pop @keep while @keep && $keep[-1] !~ /\S/;
    if ( @keep && $keep[-1] eq '---' ) {
        pop @keep;
        pop @keep while @keep && $keep[-1] !~ /\S/;
    }
    shift @keep while @keep && $keep[0] !~ /\S/;

    my @page = ( $title, '', $navline, '', @keep, '', '---', '', $navline );
    push @page, '', '', @notes if @notes;
    return \@page;
}

# The file for a chapter 2 entry: 0-9, A..Z or others (same as acme_key in tools/split.py).
sub acme_key {
    my $name = shift;
    return '0-9' if $name eq 'Acme';
    return 'others' unless $name =~ /^Acme::/;
    ( my $rest = substr( $name, 6 ) ) =~ s/^:+//;
    $rest =~ s/^\s+//;
    return '0-9' if $rest eq '' || $rest =~ /^[0-9]/;
    my $c = uc substr( $rest, 0, 1 );
    return $c =~ /^[A-Z]$/ ? $c : 'others';
}

sub key_order {
    my $k = shift;
    return $k eq '0-9' ? 0 : $k eq 'others' ? 2 : 1;
}
