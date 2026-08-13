param(
    [string]$RepositoryRoot = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = 'Stop'
$culture = [Globalization.CultureInfo]::InvariantCulture

function Read-Curve([string]$Path) {
    $points = foreach ($line in Get-Content -LiteralPath $Path) {
        $value = $line.Trim()
        if (-not $value -or $value.StartsWith('%') -or $value -match '^[A-Za-z]') { continue }
        $columns = $value -split '\s+'
        if ($columns.Count -lt 2) { continue }
        $x = 0.0; $y = 0.0
        if ([double]::TryParse($columns[0], [Globalization.NumberStyles]::Float, $culture, [ref]$x) -and
            [double]::TryParse($columns[1], [Globalization.NumberStyles]::Float, $culture, [ref]$y)) {
            [pscustomobject]@{ X = $x; Y = $y }
        }
    }
    return @($points)
}

function To-Polyline($Points, [double]$Left, [double]$Top, [double]$Width, [double]$Height, [double]$MinX, [double]$MaxX, [double]$MinY, [double]$MaxY) {
    $coords = foreach ($point in $Points) {
        $x = $Left + (($point.X - $MinX) / ($MaxX - $MinX)) * $Width
        $y = $Top + $Height - (($point.Y - $MinY) / ($MaxY - $MinY)) * $Height
        '{0:N2},{1:N2}' -f $x, $y
    }
    return ($coords -join ' ')
}

$data = Join-Path $RepositoryRoot 'data\reference-curves'
$output = Join-Path $RepositoryRoot 'docs\figures\results-overview.svg'
$shear = @(
    @{ Label = 'continuum-side data'; Color = '#1E88E5'; Points = Read-Curve (Join-Path $data '3-1.txt') },
    @{ Label = 'free-molecular-side data'; Color = '#E15759'; Points = Read-Curve (Join-Path $data '3-2.txt') }
)
$velocityColors = @('#003F5C', '#2F4B7C', '#665191', '#A05195', '#D45087', '#F95D6A')
$velocity = for ($index = 1; $index -le 6; $index++) {
    @{ Label = "curve $index"; Color = $velocityColors[$index - 1]; Points = Read-Curve (Join-Path $data "4-$index.txt") }
}

$allShear = @($shear | ForEach-Object { $_.Points })
$allVelocity = @($velocity | ForEach-Object { $_.Points })
$sx0 = ($allShear.X | Measure-Object -Minimum).Minimum; $sx1 = ($allShear.X | Measure-Object -Maximum).Maximum
$sy0 = ($allShear.Y | Measure-Object -Minimum).Minimum; $sy1 = ($allShear.Y | Measure-Object -Maximum).Maximum
$vx0 = ($allVelocity.X | Measure-Object -Minimum).Minimum; $vx1 = ($allVelocity.X | Measure-Object -Maximum).Maximum
$vy0 = ($allVelocity.Y | Measure-Object -Minimum).Minimum; $vy1 = ($allVelocity.Y | Measure-Object -Maximum).Maximum

$paths = @()
foreach ($series in $shear) {
    $polyline = To-Polyline $series.Points 90 125 430 300 $sx0 $sx1 $sy0 $sy1
    $paths += "<polyline points='$polyline' fill='none' stroke='$($series.Color)' stroke-width='4' stroke-linecap='round' stroke-linejoin='round'/>"
}
foreach ($series in $velocity) {
    $polyline = To-Polyline $series.Points 680 125 430 300 $vx0 $vx1 $vy0 $vy1
    $paths += "<polyline points='$polyline' fill='none' stroke='$($series.Color)' stroke-width='3' stroke-linecap='round' stroke-linejoin='round' opacity='0.92'/>"
}

$svg = @"
<svg xmlns='http://www.w3.org/2000/svg' width='1200' height='520' viewBox='0 0 1200 520' role='img' aria-labelledby='title desc'>
  <title id='title'>Rarefied Couette flow result overview</title>
  <desc id='desc'>Benchmark shear-stress data across Knudsen regimes and normalized velocity profiles from the included parameter sweep.</desc>
  <defs><linearGradient id='bg' x1='0' y1='0' x2='1' y2='1'><stop stop-color='#081B33'/><stop offset='1' stop-color='#123D5A'/></linearGradient></defs>
  <rect width='1200' height='520' rx='24' fill='url(#bg)'/>
  <text x='60' y='58' fill='#FFFFFF' font-family='Segoe UI,Arial,sans-serif' font-size='27' font-weight='700'>Rarefied Couette flow · reproducibility overview</text>
  <text x='60' y='88' fill='#B9D8EA' font-family='Segoe UI,Arial,sans-serif' font-size='16'>Analytical comparisons and parameter-sweep records included with the Mathematica notebooks</text>
  <rect x='55' y='103' width='500' height='360' rx='16' fill='#FFFFFF'/>
  <rect x='645' y='103' width='500' height='360' rx='16' fill='#FFFFFF'/>
  <text x='90' y='145' fill='#17324D' font-family='Segoe UI,Arial,sans-serif' font-size='20' font-weight='700'>Asymptotic shear-stress comparisons</text>
  <text x='680' y='145' fill='#17324D' font-family='Segoe UI,Arial,sans-serif' font-size='20' font-weight='700'>Normalized velocity profiles</text>
  <line x1='90' y1='425' x2='520' y2='425' stroke='#9DAFBC'/><line x1='90' y1='125' x2='90' y2='425' stroke='#9DAFBC'/>
  <line x1='680' y1='425' x2='1110' y2='425' stroke='#9DAFBC'/><line x1='680' y1='125' x2='680' y2='425' stroke='#9DAFBC'/>
  $($paths -join "`n  ")
  <text x='305' y='453' text-anchor='middle' fill='#536878' font-family='Segoe UI,Arial,sans-serif' font-size='14'>Knudsen number</text>
  <text x='895' y='453' text-anchor='middle' fill='#536878' font-family='Segoe UI,Arial,sans-serif' font-size='14'>Normalized transverse coordinate</text>
</svg>
"@

[IO.File]::WriteAllText($output, $svg, [Text.UTF8Encoding]::new($false))
Write-Output "Wrote $output"
