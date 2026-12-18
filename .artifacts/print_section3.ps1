[xml]$xml = Get-Content "C:\Users\Dieu\AndroidStudioProjects\A11_231A290074\.artifacts\extract\word\document.xml" -Encoding UTF8
$ns = New-Object System.Xml.XmlNamespaceManager($xml.NameTable)
$ns.AddNamespace("w", "http://schemas.openxmlformats.org/wordprocessingml/2006/main")
$paragraphs = $xml.SelectNodes("//w:p", $ns)
$capture = $false
foreach ($p in $paragraphs) {
    $text = ""
    foreach ($t in $p.SelectNodes(".//w:t", $ns)) { $text += $t.InnerText }
    if ($text -match "3.2\.") { $capture = $true }
    if ($text -match "Phần 4\. MainActivity") { $capture = $false }
    if ($capture) { $text }
}
