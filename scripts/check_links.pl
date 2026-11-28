#!/usr/bin/perl

# Check the internal links in the docs: for every relative link in the
# Markdown files, the target file must exist, and if the link has an anchor
# (#...), the target Markdown file must have a heading or an HTML anchor
# (<a name="..."> / <a id="...">) that produces it.
#
#   perl scripts/check_links.pl [DOCSDIR]     (default: docs)
#
# Links checked: [text](target) and src="target" outside code blocks.
# Links with a scheme (https:, mailto:, ...) are skipped, except the
# unresolved cross references "ref:..." left by the conversion.
#
# Anchors follow GitHub's rules: lower case, punctuation other than "-" and
# "_" removed, spaces turned into "-", and "-1", "-2", ... appended to
# repeated headings. Footnote references in a heading keep their number
# ("### Foo[^10]" -> "foo10").
#
# Exit status: 0 if no problem is found, 1 otherwise.

use strict;
use warnings;
use utf8;

use File::Find qw(find);
use File::Basename qw(dirname);
use File::Spec;
use Cwd qw(abs_path);
use FindBin;
use lib "$FindBin::Bin/lib";
use AcmeDocs qw(read_lines code_mask heading_anchors);

our $VERSION = '0.01';

binmode STDOUT, ':encoding(UTF-8)';
binmode STDERR, ':encoding(UTF-8)';

my $docs = shift // 'docs';
die "usage: $0 [DOCSDIR]\n" if @ARGV;
die "$docs: no such directory\n" unless -d $docs;

my @files;
find( { no_chdir => 1, wanted => sub { push @files, $_ if -f $_ && /\.md\z/ } }, $docs );
@files = sort @files;

my $link_re = qr/\]\(([^)\s]+)\)|src="([^"]+)"/;
my %anchor_cache;
my @errors;

for my $file ( @files ) {
    my @lines = read_lines( $file );
    my @code  = code_mask( @lines );
    for my $i ( 0 .. $#lines ) {
        next if $code[$i];
        while ( $lines[$i] =~ /$link_re/g ) {
            my $url = $1 // $2;
            if ( $url =~ /^[a-z][a-z0-9+.-]*:/i ) {
                push @errors, "$file:" . ( $i + 1 ) . ": 未解決の相互参照 $url" if $url =~ /^ref:/;
                next;
            }
            my ( $target, $anchor ) = split /#/, $url, 2;
            my $tpath = length $target ? File::Spec->catfile( dirname( $file ), $target ) : $file;
            if ( !-e $tpath ) {
                push @errors, "$file:" . ( $i + 1 ) . ": リンク先がない $url";
            }
            elsif ( defined $anchor && length $anchor && $tpath =~ /\.md\z/ && !anchors_of( $tpath )->{$anchor} ) {
                push @errors, "$file:" . ( $i + 1 ) . ": アンカーがない $url";
            }
        }
    }
}

print "$_\n" for @errors;
printf "検査したファイル: %d / リンクエラー: %d\n", scalar @files, scalar @errors;
exit( @errors ? 1 : 0 );

# ------------------------------------------------------------

# The set of anchors a Markdown file provides.
sub anchors_of {
    my $path = shift;
    my $key  = abs_path( $path ) // $path;
    return $anchor_cache{$key} if $anchor_cache{$key};

    my @lines = read_lines( $path );
    my @code  = code_mask( @lines );
    my %out   = map { ( $_->[2] => 1 ) } heading_anchors( @lines );
    for my $i ( 0 .. $#lines ) {
        next if $code[$i];
        $out{$1} = 1 while $lines[$i] =~ /<a\s+(?:name|id)="([^"]+)"/g;
    }
    return $anchor_cache{$key} = \%out;
}
