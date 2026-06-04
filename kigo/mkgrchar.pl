#!/usr/bin/perl

use utf8;
use Encode;
use MisaoKigo;

@src_file = ( 'greece.csv', 'russia.csv' );
$html_doc = 'henkan.html';

open(HTML, ">>$html_doc");

foreach my $file(@src_file)
{
    $name = "ギリシャ文字" if ( $file eq 'greece.csv' );
    $name = "ロシア文字" if ( $file eq 'russia.csv' );

    print HTML Encode::encode('euc-jp', mkhtml_tablehead($name));

    open(SRC, "<$file");
    while(<SRC>)
    {
        $_ = Encode::decode('euc-jp', $_);
        chomp $_;
        $_ =~ s/[\"\ ]//g;
        @line = split(/,/, $_);
        $html = mkhtml_tableline('greece', @line);
        $small = shift @line;
        $capital = shift @line;
        $yomi = join(',', @line);
        @yomi = split(/,/, $yomi);

        # HTML出力
        print HTML Encode::encode('euc-jp', $html) . "\n";

        foreach my $y(@yomi)
        {
            printf("@%s %s %s %s\n", Encode::encode('euc-jp', $y), "#KJ",
                   Encode::encode('euc-jp', $small),
                   Encode::encode('euc-jp', $capital));
            printf("%s%s %s %s %s\n", Encode::encode('euc-jp', "＠"),
                   Encode::encode('euc-jp', $y), "#KJ",
                   Encode::encode('euc-jp', $small),
                   Encode::encode('euc-jp', $capital));
        }
    }
    print HTML Encode::encode('euc-jp', mkhtml_tablefoot());
}
