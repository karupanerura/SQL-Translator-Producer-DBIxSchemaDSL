package TestUtil;
use strict;
use warnings;

use SQL::Translator;
use Exporter 'import';

our @EXPORT_OK = qw/expected_for/;

# SQL::Translator 1.64 or later stores how SQLite declares an auto increment
# column (e.g. AUTOINCREMENT keyword => 'monotonic') into the field's extra.
# The producer outputs it as `extra => {...}`, so adjust the expected source.
my $HAS_AUTO_INCREMENT_TYPE = eval { SQL::Translator->VERSION('1.64'); 1 };

sub expected_for {
    my ($type, $expected) = @_;
    if ($type eq 'sqlite' && $HAS_AUTO_INCREMENT_TYPE) {
        $expected =~ s/\bauto_increment;/auto_increment, extra => {auto_increment_type => 'monotonic'};/g;
    }
    return $expected;
}

1;
