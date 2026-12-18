[xml]$xml = Get-Content "C:\Users\Dieu\AndroidStudioProjects\A11_231A290074\.artifacts\extract\word\document.xml" -Encoding UTF8
$ns = New-Object System.Xml.XmlNamespaceManager($xml.NameTable)
$ns.AddNamespace("w", "http://schemas.openxmlformats.org/wordprocessingml/2006/main")
foreach ($p in $xml.SelectNodes("//w:p", $ns)) {
    $text = ""
    foreach ($t in $p.SelectNodes(".//w:t", $ns)) { $text += $t.InnerText }
    if ($text -match "dialog_mon_an|MonAn|strings.xml|edtTen") {
        $text
        "----------------------------------------"
    }
}
