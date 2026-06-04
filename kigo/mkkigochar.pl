#!/usr/bin/perl

use utf8;
use Encode;
use MisaoKigo;

$src_file = 'kigo.csv';
$html_doc = 'henkan.html';

open(HTML, ">>$html_doc");
print HTML Encode::encode('euc-jp', mkhtml_tablehead("記号"));

open(SRC, "<$src_file");
while(<SRC>)
{
    $_ = Encode::decode('euc-jp', $_);
    chomp $_;
    $_ =~ s/[\"\ ]//g;
    @line = split(/,/, $_);
    $html = mkhtml_tableline('kigo', @line);
    $kigo = shift @line;
#    print Encode::encode('euc-jp', $kigo);
    $yomi = join(',', @line);
    @yomi = split(/,/, $yomi);

    # HTML 出力
    print HTML Encode::encode('euc-jp', $html) . "\n";

    foreach my $y(@yomi)
    {
        printf("@%s %s %s\n", Encode::encode('euc-jp', $y), "#KJ",
               Encode::encode('euc-jp', $kigo));
        printf("%s%s %s %s\n", Encode::encode('euc-jp', "＠"),
               Encode::encode('euc-jp', $y), "#KJ",
               Encode::encode('euc-jp', $kigo));
    }

}
print HTML Encode::encode('euc-jp', mkhtml_tablefoot());

