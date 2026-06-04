use utf8;

sub mkhtml_tablehead($)
{
    my $title = shift @_;
    my $html = ();

    $html = '<h2>' . $title . '</h2>' . "\n";
    $html .= '<table summary="記号等のかな漢字変換テーブル" ';
    $html .= 'border="1">' . "\n";

    if ( $title eq '記号' )
    {
        $html .= '<tr><th>記号</th><th>読み</th></tr>' . "\n";
    }
    else
    {
        $html .= '<tr><th colspan="2">文字</th><th>読み</th></tr>' . "\n";
    }
    return $html;

};

sub mkhtml_tablefoot()
{
    return "</table>\n";
}

sub mkhtml_tableline($@)
{
    my $mode = shift @_;
    my @data = @_;
    my $head = '<tr>';
    my $foot = "</tr>\n";
    my $html = ();

    $html = $head;

    if ( $mode eq 'kigo' )
    {
        $html .= sprintf("<th>%s</th>", shift @data);
    }
    else
    {
        $html .= sprintf("<th>%s</th>", shift @data);
        $html .= sprintf("<th>%s</th>", shift @data);
    }

    $html .= sprintf("<td>%s</td>", join("、", @data));
    $html .= $foot;

    return $html;
};

return 1;
