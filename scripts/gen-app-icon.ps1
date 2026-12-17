Add-Type -AssemblyName System.Drawing

$size = 144
$outDir = Join-Path $PSScriptRoot "..\docs"
New-Item -ItemType Directory -Force -Path $outDir | Out-Null
$outFile = Join-Path $outDir "app-icon-chat-journal-144.png"

$bmp = New-Object System.Drawing.Bitmap($size, $size)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
$g.CompositingQuality = [System.Drawing.Drawing2D.CompositingQuality]::HighQuality
$g.Clear([System.Drawing.Color]::Transparent)

$rect = New-Object System.Drawing.Rectangle(0, 0, $size, $size)
$bg = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
  $rect,
  [System.Drawing.ColorTranslator]::FromHtml("#3BB273"),
  [System.Drawing.ColorTranslator]::FromHtml("#217A45"),
  45
)
$g.FillRectangle($bg, $rect)

$glow = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(28, 255, 255, 255))
$g.FillEllipse($glow, -28, -32, 132, 132)
$dark = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(20, 0, 60, 30))
$g.FillEllipse($dark, 82, 78, 100, 100)

function New-RoundedPath([single]$x, [single]$y, [single]$w, [single]$h, [single]$r) {
  $path = New-Object System.Drawing.Drawing2D.GraphicsPath
  $d = $r * 2
  $path.AddArc($x, $y, $d, $d, 180, 90)
  $path.AddArc($x + $w - $d, $y, $d, $d, 270, 90)
  $path.AddArc($x + $w - $d, $y + $h - $d, $d, $d, 0, 90)
  $path.AddArc($x, $y + $h - $d, $d, $d, 90, 90)
  $path.CloseFigure()
  return $path
}

$shadowBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(34, 0, 40, 20))
$shadow = New-RoundedPath 31 39 84 66 20
$g.FillPath($shadowBrush, $shadow)

$bubbleBrush = New-Object System.Drawing.SolidBrush([System.Drawing.ColorTranslator]::FromHtml("#F9FFFB"))
$bubble = New-RoundedPath 30 36 84 66 20
$g.FillPath($bubbleBrush, $bubble)

$tail = New-Object System.Drawing.Drawing2D.GraphicsPath
$tail.AddPolygon(@(
  [System.Drawing.PointF]::new(45, 96),
  [System.Drawing.PointF]::new(64, 96),
  [System.Drawing.PointF]::new(44, 117)
))
$g.FillPath($bubbleBrush, $tail)

$lineBrush = New-Object System.Drawing.SolidBrush([System.Drawing.ColorTranslator]::FromHtml("#2E9E5B"))
$bar1 = New-RoundedPath 44 52 38 6 3
$bar2 = New-RoundedPath 44 68 52 6 3
$bar3 = New-RoundedPath 44 84 30 6 3
$g.FillPath($lineBrush, $bar1)
$g.FillPath($lineBrush, $bar2)
$g.FillPath($lineBrush, $bar3)

$dotBrush = New-Object System.Drawing.SolidBrush([System.Drawing.ColorTranslator]::FromHtml("#7ED6A3"))
$g.FillEllipse($dotBrush, 100, 84, 8, 8)

$g.Dispose()
$bmp.Save($outFile, [System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()

$bg.Dispose(); $glow.Dispose(); $dark.Dispose()
$shadowBrush.Dispose(); $bubbleBrush.Dispose(); $lineBrush.Dispose(); $dotBrush.Dispose()
$shadow.Dispose(); $bubble.Dispose(); $tail.Dispose()
$bar1.Dispose(); $bar2.Dispose(); $bar3.Dispose()

Write-Output $outFile

