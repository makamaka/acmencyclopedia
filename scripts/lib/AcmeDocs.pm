package AcmeDocs;

# Helpers shared by the scripts that read the docs (Markdown) of the book:
# reading files, finding code blocks, and computing GitHub heading anchors.

use strict;
use warnings;
use utf8;

use Exporter qw(import);

our $VERSION   = '0.01';
our @EXPORT_OK = qw(read_lines write_lines code_mask heading_text heading_md slug_text github_slug heading_anchors);

my $md_escape = qr/\\([!-\/:-@\[-`{-~])/;

# Lines of a UTF-8 file, without line endings.
sub read_lines {
    my $file = shift;
    open my $fh, '<:encoding(UTF-8)', $file or die "$file: $!\n";
    my @lines = <$fh>;
    close $fh;
    s/\r?\n\z// for @lines;
    return @lines;
}

sub write_lines {
    my ( $file, @lines ) = @_;
    open my $fh, '>:encoding(UTF-8)', $file or die "$file: $!\n";
    print {$fh} join( "\n", @lines ), "\n";
    close $fh or die "$file: $!\n";
}

# For each line, whether it is inside a fenced code block (fence lines included).
# A fence closes with the same character, at least as long, and nothing else on the line.
sub code_mask {
    my @mask;
    my $fence;
    for my $line ( @_ ) {
        my ( $f ) = $line =~ /^(`{3,}|~{3,})/;
        if ( !defined $fence ) {
            $fence = $f if defined $f;
            push @mask, defined $f ? 1 : 0;
            next;
        }
        push @mask, 1;
        if ( defined $f ) {
            ( my $trimmed = $line ) =~ s/^\s+|\s+$//g;
            my $ch = substr( $fence, 0, 1 );
            undef $fence if $trimmed eq $ch x length( $f ) && length( $f ) >= length( $fence );
        }
    }
    return @mask;
}

# The heading as displayed: Markdown escapes and footnote references removed
# ("## Foo\_bar[^3]" -> "Foo_bar").
sub heading_text {
    my $text = shift;
    $text =~ s/^#+\s+//;
    $text =~ s/\[\^\d+\]//g;
    $text =~ s/$md_escape/$1/g;
    $text =~ s/^\s+|\s+$//g;
    return $text;
}

# The heading as Markdown for a link text: escapes kept, footnote references removed.
sub heading_md {
    my $text = shift;
    $text =~ s/^#+\s+//;
    $text =~ s/\[\^\d+\]//g;
    $text =~ s/^\s+|\s+$//g;
    return $text;
}

# The heading text used for the anchor: footnote references keep their number,
# Markdown escapes are removed ("## Foo\_bar[^3]" -> "Foo_bar3").
sub slug_text {
    my $text = shift;
    $text =~ s/^#+\s+//;
    $text =~ s/\[\^(\d+)\]/$1/g;
    $text =~ s/$md_escape/$1/g;
    $text =~ s/^\s+|\s+$//g;
    return $text;
}

# GitHub's heading anchor: lower case, drop punctuation except "-" and "_", spaces to "-".
sub github_slug {
    my $s = lc shift;
    $s =~ s/[^\w\- ]//g;
    $s =~ tr/ /-/;
    return $s;
}

# The headings of a file outside code blocks, in order, with their anchors.
# Returns a list of [ line index, heading line, anchor ]; repeated anchors get "-1", "-2", ...
sub heading_anchors {
    my @lines = @_;
    my @code  = code_mask( @lines );
    my ( %seen, @out );
    for my $i ( 0 .. $#lines ) {
        next if $code[$i] || $lines[$i] !~ /^#{1,6} /;
        my $slug = github_slug( slug_text( $lines[$i] ) );
        my $n    = $seen{$slug}++ // 0;
        push @out, [ $i, $lines[$i], $n ? "$slug-$n" : $slug ];
    }
    return @out;
}

1;
