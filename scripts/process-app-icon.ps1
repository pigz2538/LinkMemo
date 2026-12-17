Add-Type -AssemblyName System.Drawing

$root = Split-Path $PSScriptRoot -Parent
$sourcePath = Join-Path $root "docs\app-icon-chat-journal.png"
$src = [System.Drawing.Image]::FromFile($sourcePath)

function Save-RoundedIcon([int]$size, [string]$outPath) {
  $bmp = New-Object System.Drawing.Bitmap($size, $size, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
  $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
  $g.CompositingQuality = [System.Drawing.Drawing2D.CompositingQuality]::HighQuality
  $g.Clear([System.Drawing.Color]::Transparent)

  $radius = [single]($size * 250 / 1254)
  $d = $radius * 2
  $path = New-Object System.Drawing.Drawing2D.GraphicsPath
  $path.AddArc(0, 0, $d, $d, 180, 90)
  $path.AddArc($size - $d, 0, $d, $d, 270, 90)
  $path.AddArc($size - $d, $size - $d, $d, $d, 0, 90)
  $path.AddArc(0, $size - $d, $d, $d, 90, 90)
  $path.CloseFigure()

  $g.SetClip($path)
  $g.DrawImage($src, 0, 0, $size, $size)
  $g.ResetClip()

  $bmp.Save($outPath, [System.Drawing.Imaging.ImageFormat]::Png)
  $path.Dispose()
  $g.Dispose()
  $bmp.Dispose()
}

$docs144 = Join-Path $root "docs\app-icon-chat-journal-144.png"
$app256 = Join-Path $root "miniprogram\assets\images\app-icon.png"
New-Item -ItemType Directory -Force -Path (Split-Path $app256) | Out-Null

Save-RoundedIcon 144 $docs144
Save-RoundedIcon 256 $app256

$src.Dispose()
Write-Output $docs144
Write-Output $app256
