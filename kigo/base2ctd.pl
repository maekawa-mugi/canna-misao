#!/usr/bin/perl

use utf8;
use Encode;

@prefix = ("@", "＠");

open(SRC, "<$ARGV[0]");
while(<SRC>)
  {
#      $src = Encode::decode('euc-jp', $_);
      $src = $_;
      next if ( $src =~ /^\#/ );

      foreach my $prefix(@prefix)
        {
            $result = $prefix . $src;
            printf("%s%s", Encode::encode('euc-jp', $prefix), $src);
        }
  }

close(SRC);
