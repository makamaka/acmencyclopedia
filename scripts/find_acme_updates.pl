#!/usr/bin/perl

# Fetch the latest CPAN index and compare it with the Acme distributions
# described in docs (the "## Name" headings and version lines in
# docs/acme/*.md, and the module lists in docs/04-appendix.md),
# listing those that are new, updated or removed.
#
#   perl scripts/find_acme_updates.pl [--docs=docs] [--since=YYYY-MM-DD] [--refresh]
#                                     [--datadir=data/YYYYMMDD] [--packages=FILE] [--out=FILE]
#
# Run it from the top of the repository: --docs, --datadir and the CSV are relative
# to the current directory.
#
#   --docs      docs directory; reads DIR/acme/*.md (default: docs)
#   --since     report only new/updated releases on or after this date, UTC (default: no limit)
#   --refresh   download the indexes again even if they already exist
#   --datadir   where to store the indexes (default: data/<today>)
#   --packages  use this file (.gz allowed) as the latest 02packages instead of downloading it
#   --out       CSV output file (default: acme_updates_<today>.csv,
#               or acme_updates_since_YYYYMMDD.csv when --since is given)
#
# Kinds (the 区分 column):
#   新規                 an Acme distribution on CPAN with no heading in docs
#   更新                 the version on the docs version line differs from the latest on CPAN
#   更新(docs に版なし)  a heading without a version line whose distribution was released
#                        on CPAN on or after --since (only when --since is given)
#   削除                 a heading in docs that is no longer on CPAN
#
# Dates are the mtime (UTC) of the distribution file under authors/id/, as recorded in find-ls.gz.

use strict;
use warnings;
use utf8;

use HTTP::Tiny;
use IO::Uncompress::Gunzip qw($GunzipError);
use Time::Local qw(timegm);
use POSIX qw(strftime);
use File::Path qw(make_path);
use File::Basename qw(basename);
use Getopt::Long;
use version ();

our $VERSION = '0.02';

my $base    = 'https://www.cpan.org';
my $docsdir = 'docs';
my $since;
my $refresh = 0;
my $today   = strftime( '%Y%m%d', gmtime );
my $datadir = "data/$today";
my $packages;
my $outfile;

GetOptions(
    'docs=s'     => \$docsdir,
    'since=s'    => \$since,
    'refresh'    => \$refresh,
    'datadir=s'  => \$datadir,
    'packages=s' => \$packages,
    'out=s'      => \$outfile,
) or die "bad options\n";

my $since_epoch;
if ( defined $since ) {
    my ( $sy, $sm, $sd ) = $since =~ /^(\d{4})-(\d\d)-(\d\d)$/ or die "--since は YYYY-MM-DD\n";
    $since_epoch = timegm( 0, 0, 0, $sd, $sm - 1, $sy );
    ( my $since_tag = $since ) =~ s/-//g;
    $outfile ||= "acme_updates_since_$since_tag.csv";
}
$outfile ||= "acme_updates_$today.csv";

binmode STDOUT, ':encoding(UTF-8)';
binmode STDERR, ':encoding(UTF-8)';

# ---- 1. read docs ----
my $docs = parse_docs( $docsdir );

# ---- 2. download ----
make_path( $datadir );
my $pkg_gz  = $packages // fetch( "$base/modules/02packages.details.txt.gz", "$datadir/02packages.details.txt.gz" );
my $find_gz = fetch( "$base/indices/find-ls.gz", "$datadir/find-ls.gz" );

# ---- 3. parse 02packages ----
my ( $cpan, $cpan_updated ) = parse_packages( $pkg_gz, $docs );

# ---- 4. distribution file dates from find-ls ----
my %want = map { ( "authors/id/$cpan->{$_}{path}" => $_ ) } keys %$cpan;
my $gz = IO::Uncompress::Gunzip->new( $find_gz ) or die "gunzip $find_gz: $GunzipError";
while ( my $line = <$gz> ) {
    # inode blocks perm links owner group size YYYYMMDD.HHMMSS path [target]
    my @f = split ' ', $line;
    next unless @f >= 9;
    my $dist = $want{ $f[8] } or next;
    my ( $Y, $M, $D, $h, $m, $s ) = $f[7] =~ /^(\d{4})(\d\d)(\d\d)\.(\d\d)(\d\d)(\d\d)$/ or next;
    $cpan->{$dist}{epoch} = timegm( $s, $m, $h, $D, $M - 1, $Y );
}
close $gz;

# ---- 5. compare and select ----
my @rows;
my $no_date = 0;
for my $dist ( keys %$cpan ) {
    my $d   = $cpan->{$dist};
    my $doc = $docs->{$dist};
    my $kind;
    if ( !$doc ) {
        $kind = '新規';
    }
    elsif ( defined $doc->{version}
        and !same_version( $doc->{version}, $d->{version} )
        and !same_version( $doc->{version}, cpan_version($d) ) )
    {
        $kind = '更新';
    }
    elsif ( !defined $doc->{version} and defined $since_epoch ) {
        $kind = q{更新(docs に版なし)};    # cannot compare; report releases since --since
    }
    else {
        next;
    }
    unless ( defined $d->{epoch} ) { $no_date++; warn "日時不明: $dist ($d->{path})\n"; }
    if ( defined $since_epoch ) {
        next unless defined $d->{epoch} and $d->{epoch} >= $since_epoch;
    }
    push @rows, {
        dist    => $dist,
        version => cpan_version($d),
        epoch   => $d->{epoch} // 0,
        date    => defined $d->{epoch} ? strftime( '%Y-%m-%d %H:%M:%S', gmtime $d->{epoch} ) : '',
        author  => $d->{author},
        doc_ver => $doc ? $doc->{version} // '' : '',
        files   => $doc ? join( ' ', @{ $doc->{files} } ) : '',
        kind    => $kind,
    };
}
@rows = sort { $b->{epoch} <=> $a->{epoch} or $a->{dist} cmp $b->{dist} } @rows;

my @removed = sort grep { !exists $cpan->{$_} } keys %$docs;

# ---- 6. output ----
open my $out, '>:encoding(UTF-8)', $outfile or die "$outfile: $!";
print {$out} csv( 'ディスト名', '最新バージョン', '更新日時(UTC)', '著者ID', 'docs のバージョン', '区分', '掲載ファイル', 'MetaCPAN URL' );
for my $r ( @rows ) {
    print {$out} csv( $r->{dist}, $r->{version}, $r->{date}, $r->{author}, $r->{doc_ver}, $r->{kind}, $r->{files},
        metacpan_url( $r->{dist} ) );
}
for my $dist ( @removed ) {
    my $doc = $docs->{$dist};
    print {$out} csv( $dist, q{}, q{}, $doc->{author} // '', $doc->{version} // '', q{削除}, join( ' ', @{ $doc->{files} } ), q{} );
}
close $out;

my %n_kind;
$n_kind{ $_->{kind} }++ for @rows;
my $n_new = $n_kind{新規} // 0;
my $n_with_ver = grep { defined $_->{version} } values %$docs;
printf "docs の項目 (見出しと付録の一覧) : %d 件 (バージョン行あり %d)\n", scalar keys %$docs, $n_with_ver;
printf "02packages Last-Updated    : %s\n", $cpan_updated;
printf "CPAN の Acme ディスト数    : %d\n", scalar keys %$cpan;
printf "%s : %d 件 (新規 %d / 更新 %d%s)\n", defined $since ? "$since 以降の新規・更新" : "新規・更新", scalar @rows, $n_new,
    $n_kind{更新} // 0, defined $since ? sprintf( " / docs に版なし %d", $n_kind{q{更新(docs に版なし)}} // 0 ) : "";
printf "削除 (docs にあり CPAN にない) : %d 件\n", scalar @removed;
printf "日時不明                   : %d 件\n", $no_date if $no_date;
print "出力: $outfile\n----\n\n";

for my $r ( @rows ) {
    printf "%-19s  %-40s %-12s %-10s %s%s\n", $r->{date}, $r->{dist}, $r->{version}, $r->{author}, $r->{kind},
        $r->{doc_ver} ne '' ? " (docs $r->{doc_ver})" : '';
}

if ( @removed ) {
    print "\n---- 削除 (docs にあり CPAN にない) ----\n";
    print "  $_ ($docs->{$_}{files}[0])\n" for @removed;
}

exit;

# ------------------------------------------------------------

sub fetch {
    my ( $url, $file ) = @_;
    return $file if -s $file and !$refresh;
    print STDERR "fetch $url\n";
    my $res = HTTP::Tiny->new( agent => "find_acme_updates/$VERSION" )->mirror( $url, $file );
    die "$url: $res->{status} $res->{reason}\n" unless $res->{success};
    return $file;
}

# Collect the "## Name" headings in docs/acme/*.md and the version line that follows each:
#   **VERSION** ([PAUSEID](https://metacpan.org/author/PAUSEID))
# If the first non-blank line after a heading is not a version line, the entry has no version.
sub parse_docs {
    my $dir = shift;
    my @files = sort glob "$dir/acme/*.md";
    die "$dir/acme/*.md が見つからない\n" unless @files;

    my %doc;
    for my $file ( @files ) {
        open my $fh, '<:encoding(UTF-8)', $file or die "$file: $!";
        my $cur;
        while ( my $line = <$fh> ) {
            if ( $line =~ /^## (.+?)\s*$/ ) {
                ( my $name = $1 ) =~ s/\\(.)/$1/g;    # remove Markdown escapes
                $cur = $doc{$name} ||= { files => [] };
                push @{ $cur->{files} }, basename( $file );
                next;
            }
            next unless $cur;
            next if $line =~ /^\s*$/;
            if ( $line =~ /^\*\*(.+?)\*\* \(\[([^\]]+)\]/ ) {
                $cur->{version} //= $1;
                $cur->{author}  //= $2;
            }
            undef $cur;
        }
        close $fh;
    }
    # Module lists in the appendix (e.g. "YAPC::NA 2012", "果てしなく続く習作モジュール"):
    # blockquote lines that hold only a module name, such as "> Acme::MyFirstModule::MALLEN".
    # These have no version line, so they are checked for existence only.
    my $appendix = "$dir/04-appendix.md";
    if ( -f $appendix ) {
        open my $fh, '<:encoding(UTF-8)', $appendix or die "$appendix: $!";
        while ( my $line = <$fh> ) {
            next unless $line =~ /^> ([A-Za-z][\w\\]*(?:::[\w\\]+)+)\s*$/;
            ( my $name = $1 ) =~ s/\\(.)/$1/g;
            my $d = $doc{$name} ||= { files => [] };
            push @{ $d->{files} }, basename( $appendix );
        }
        close $fh;
    }
    return \%doc;
}

# Group packages by distribution, keeping those whose name contains Acme (or that have a heading in docs)
sub parse_packages {
    my ( $file, $docs ) = @_;
    my $fh;
    if ( $file =~ /\.gz$/ ) {
        $fh = IO::Uncompress::Gunzip->new( $file ) or die "gunzip $file: $GunzipError";
    }
    else {
        open $fh, '<', $file or die "$file: $!";
    }

    my $updated = '';
    while ( my $line = <$fh> ) {
        last if $line =~ /^\s*$/;
        $updated = $1 if $line =~ /^Last-Updated:\s*(.+?)\s*$/;
    }

    my %dist;
    while ( my $line = <$fh> ) {
        my ( $name, $version, $path ) = split ' ', $line;
        next unless defined $path;
        my ( $alias, $file ) = ( split m{/}, $path )[ 2, -1 ];
        my $dname = regularize( $file );
        next unless $dname =~ /Acme/ or $docs->{$dname};    # also those in docs, such as Amce::CNA
        my $d = $dist{$dname} ||= { path => $path, author => $alias, version => $version, modules => [] };
        push @{ $d->{modules} }, $name;
        # the version of the module with the same name represents the distribution
        $d->{version} = $version if $name eq $dname;
    }
    close $fh;
    return ( \%dist, $updated );
}

# same as regularize in find_acme.pl
sub regularize {
    my $path = shift;
    $path =~ s/-v?[.0-9]+\.(?:.+)$//;
    $path =~ s/-/::/g;
    return $path;
}

# When 02packages says undef, use the version in the distribution file name
sub cpan_version {
    my $d = shift;
    return $d->{version} if $d->{version} ne 'undef';
    my $file = ( split m{/}, $d->{path} )[-1];
    return $1 if $file =~ /-(v?[0-9][0-9._]*)\.(?:tar\.gz|tgz|tar\.bz2|zip|tar)$/;
    return $d->{version};
}

# Same if the strings match or version.pm compares them equal (e.g. 0.1.3 and 0.001003)
sub same_version {
    my ( $x, $y ) = @_;
    return 1 if $x eq $y;
    my $eq = eval {
        local $SIG{__WARN__} = sub { };
        version->parse( $x ) == version->parse( $y );
    };
    return $eq ? 1 : 0;
}

sub metacpan_url {
    ( my $url = shift ) =~ s/::/-/g;
    return "https://metacpan.org/dist/$url";
}

sub csv {
    join( ',', map { my $v = defined $_ ? $_ : ''; $v =~ /[",\n]/ ? do { $v =~ s/"/""/g; qq("$v") } : $v } @_ ) . "\n";
}
