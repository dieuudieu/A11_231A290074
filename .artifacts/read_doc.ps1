$xml = [xml](Get-Content "C:\Users\Dieu\AndroidStudioProjects\A11_231A290074\.artifacts\extract\word\document.xml" -Encoding UTF8)
foreach ($node in $xml.SelectNodes("//*[local-name()='t']")) {
    $node.InnerText
}
