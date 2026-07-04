# Generates images/icon.png (128x128) — a midnight rounded tile with a cyan "L".
# Run from the Lumina folder:  pwsh ./scripts/make-icon.ps1
Add-Type -AssemblyName System.Drawing

$root   = Split-Path -Parent $PSScriptRoot
$outDir = Join-Path $root 'images'
if (-not (Test-Path $outDir)) { New-Item -ItemType Directory -Path $outDir | Out-Null }
$outPath = Join-Path $outDir 'icon.png'

$size = 128
$bmp  = New-Object System.Drawing.Bitmap($size, $size)
$g    = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode     = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
$g.Clear([System.Drawing.Color]::Transparent)

function New-RoundRect([single]$x, [single]$y, [single]$w, [single]$h, [single]$r) {
  $p = New-Object System.Drawing.Drawing2D.GraphicsPath
  $d = $r * 2
  $p.AddArc($x,        $y,        $d, $d, 180, 90)
  $p.AddArc($x+$w-$d,  $y,        $d, $d, 270, 90)
  $p.AddArc($x+$w-$d,  $y+$h-$d,  $d, $d, 0,   90)
  $p.AddArc($x,        $y+$h-$d,  $d, $d, 90,  90)
  $p.CloseFigure()
  return $p
}

# Midnight rounded tile
$tile = New-RoundRect 6 6 116 116 26
$bg   = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 14, 20, 32))
$g.FillPath($bg, $tile)

# Subtle cyan border
$penCol = [System.Drawing.Color]::FromArgb(90, 34, 211, 238)
$pen    = New-Object System.Drawing.Pen($penCol, 2)
$g.DrawPath($pen, $tile)

# Cyan "L" with a vertical gradient
$rectF = New-Object System.Drawing.RectangleF(0, 20, 128, 90)
$grad  = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
  $rectF,
  [System.Drawing.Color]::FromArgb(255, 34, 211, 238),
  [System.Drawing.Color]::FromArgb(255, 56, 220, 240),
  [System.Drawing.Drawing2D.LinearGradientMode]::Vertical)

$font = New-Object System.Drawing.Font('Segoe UI', 74, [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Pixel)
$fmt  = New-Object System.Drawing.StringFormat
$fmt.Alignment     = [System.Drawing.StringAlignment]::Center
$fmt.LineAlignment = [System.Drawing.StringAlignment]::Center
$g.DrawString('L', $font, $grad, (New-Object System.Drawing.RectangleF(0, 4, 128, 128)), $fmt)

# Accent dot (top-right) — the "light" of Lumina
$dot = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 34, 211, 238))
$g.FillEllipse($dot, 84, 30, 14, 14)

$bmp.Save($outPath, [System.Drawing.Imaging.ImageFormat]::Png)

$g.Dispose(); $bmp.Dispose(); $bg.Dispose(); $pen.Dispose(); $grad.Dispose(); $font.Dispose(); $dot.Dispose()
Write-Host "Wrote $outPath"
