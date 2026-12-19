Add-Type -AssemblyName System.Drawing
$src = [System.Drawing.Image]::FromFile("C:\royama_beauty\assets\icon\logo_full.png")
$jobs = @(
  @{p="icons\Icon-192.png"; s=192; k=1.0},
  @{p="icons\Icon-512.png"; s=512; k=1.0},
  @{p="icons\Icon-maskable-192.png"; s=192; k=0.8},
  @{p="icons\Icon-maskable-512.png"; s=512; k=0.8},
  @{p="favicon.png"; s=64; k=1.0}
)
foreach ($j in $jobs) {
  $bmp = [System.Drawing.Bitmap]::new($j.s, $j.s)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
  $g.Clear([System.Drawing.ColorTranslator]::FromHtml('#F8E4E3'))
  $inner = [int]($j.s * $j.k)
  $off = [int](($j.s - $inner) / 2)
  $g.DrawImage($src, $off, $off, $inner, $inner)
  $g.Dispose()
  $bmp.Save("C:\royama_beauty\web\" + $j.p, [System.Drawing.Imaging.ImageFormat]::Png)
  $bmp.Dispose()
}
$src.Dispose()
(Get-Content C:\royama_beauty\web\manifest.json) -replace '"background_color": "#0175C2"','"background_color": "#F8E4E3"' -replace '"theme_color": "#0175C2"','"theme_color": "#8B4A52"' | Set-Content C:\royama_beauty\web\manifest.json