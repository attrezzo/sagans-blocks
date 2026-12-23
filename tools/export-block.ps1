# Export one piece for the slicer, on Windows, without Python.
# Usage: save your choices in the .scad file, then drag it onto "Export block for slicer.bat", or:
#   powershell -ExecutionPolicy Bypass -File tools\export-block.ps1 path\to\piece.scad
# It works with every piece of the set. It runs OpenSCAD once for each name in the file's "part" menu, with the
# settings as saved in the file, and writes into export\<file name>\ next to it:
#   shell.3mf, top_lid.3mf, color.3mf, ...   a part of several colors, each color its own body and filament
#   lid.stl, magnet_cap.stl, ...             the parts that print in one color (the STL of each color is kept too)
# OpenSCAD's own colored 3MF is one mesh with painted faces, and the slicer then guesses how deep
# each color goes. This writes one object with separate bodies instead.
# License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).
param([string]$Scad, [string]$OpenSCAD)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

if (-not $Scad) { $Scad = Read-Host 'Path of the .scad file to export' }
$Scad = $Scad.Trim('"')
if (-not (Test-Path $Scad)) { Write-Host "Not found: $Scad"; exit 1 }
$scadFile = Get-Item $Scad
$name = [IO.Path]::GetFileNameWithoutExtension($scadFile.Name)

# Find OpenSCAD: -OpenSCAD, the OPENSCAD variable, the PATH, then the usual install folders
$exe = $OpenSCAD
if (-not $exe) { $exe = $env:OPENSCAD }
if (-not $exe) { $c = Get-Command openscad -ErrorAction SilentlyContinue; if ($c) { $exe = $c.Source } }
if (-not $exe) {
  foreach ($root in @($env:ProgramFiles, ${env:ProgramFiles(x86)}, $env:LOCALAPPDATA)) {
    if ($root) {
      $hit = Get-ChildItem -Path $root -Filter 'openscad*.exe' -Recurse -Depth 3 -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1
      if ($hit) { $exe = $hit.FullName; break }
    }
  }
}
if (-not $exe) { Write-Host 'OpenSCAD not found. Install it, or set the OPENSCAD variable to openscad.exe.'; exit 1 }
Write-Host "OpenSCAD: $exe"

$out = Join-Path $scadFile.DirectoryName (Join-Path 'export' $name)
New-Item -ItemType Directory -Force -Path $out | Out-Null

# One part = one run. The part name goes in a small wrapper file, which avoids command-line quoting.
# A color or part that the piece does not have gives no file, and that is fine. An error in the file stops the script.
function Invoke-Scad([string[]]$options) {
  $old = $ErrorActionPreference; $ErrorActionPreference = 'Continue'
  $log = (& $exe @options 2>&1 | ForEach-Object { "$_" }) -join "`n"
  $ErrorActionPreference = $old
  return $log
}
function Export-Part([string]$part) {
  $wrap = Join-Path $scadFile.DirectoryName 'zz-export.scad'
  $file = $part; if (-not $file) { $file = $name }
  $target = Join-Path $out ($file + '.stl')
  $text = 'include <' + $scadFile.Name + '>'
  if ($part) { $text += "`npart = `"" + $part + "`";" }
  Set-Content -Path $wrap -Encoding ASCII -Value $text
  try {
    $log = Invoke-Scad @('--backend=manifold', '-o', $target, $wrap)                     # fast renderer
    if ($log -match 'nrecogni[sz]ed option') { $log = Invoke-Scad @('-o', $target, $wrap) }   # older OpenSCAD: slow, same result
  } finally { Remove-Item $wrap -ErrorAction SilentlyContinue }
  if ($log -cmatch 'ERROR: (?!Current top level object is empty)') { Write-Host "OpenSCAD could not make ${file}:"; Write-Host $log; exit 1 }
  if ((Test-Path $target) -and ((Get-Item $target).Length -gt 0)) { Write-Host "  $file"; $script:made++; return $target }
  if (Test-Path $target) { Remove-Item $target }
  $script:lastLog = $log
  return $null
}

# Read an STL (text or binary) and return its vertices and triangles as 3MF text
function Read-Mesh([string]$path) {
  $bytes = [IO.File]::ReadAllBytes($path)
  $pts = New-Object 'System.Collections.Generic.List[string]'
  $head = [Text.Encoding]::ASCII.GetString($bytes, 0, [Math]::Min(400, $bytes.Length))
  if ($head.StartsWith('solid') -and $head.Contains('facet')) {
    $text = [Text.Encoding]::ASCII.GetString($bytes)
    foreach ($mt in [regex]::Matches($text, 'vertex\s+(\S+)\s+(\S+)\s+(\S+)')) {
      $pts.Add($mt.Groups[1].Value + ' ' + $mt.Groups[2].Value + ' ' + $mt.Groups[3].Value)
    }
  } else {
    $n = [BitConverter]::ToUInt32($bytes, 80)
    $inv = [Globalization.CultureInfo]::InvariantCulture
    for ($i = 0; $i -lt $n; $i++) {
      $o = 84 + 50 * $i + 12
      for ($k = 0; $k -lt 3; $k++) {
        $x = [BitConverter]::ToSingle($bytes, $o + 12 * $k); $y = [BitConverter]::ToSingle($bytes, $o + 12 * $k + 4); $z = [BitConverter]::ToSingle($bytes, $o + 12 * $k + 8)
        $pts.Add($x.ToString('R', $inv) + ' ' + $y.ToString('R', $inv) + ' ' + $z.ToString('R', $inv))
      }
    }
  }
  $index = @{}
  $v = New-Object Text.StringBuilder
  $t = New-Object Text.StringBuilder
  [void]$v.AppendLine('<vertices>'); [void]$t.AppendLine('<triangles>')
  $count = 0; $tris = 0
  for ($i = 0; $i + 2 -lt $pts.Count; $i += 3) {
    $ids = @()
    foreach ($p in @($pts[$i], $pts[$i + 1], $pts[$i + 2])) {
      if (-not $index.ContainsKey($p)) {
        $index[$p] = $count; $count++
        $c = $p.Split(' ')
        [void]$v.AppendLine('<vertex x="' + $c[0] + '" y="' + $c[1] + '" z="' + $c[2] + '"/>')
      }
      $ids += $index[$p]
    }
    if ($ids[0] -ne $ids[1] -and $ids[1] -ne $ids[2] -and $ids[0] -ne $ids[2]) {
      [void]$t.AppendLine('<triangle v1="' + $ids[0] + '" v2="' + $ids[1] + '" v3="' + $ids[2] + '"/>'); $tris++
    }
  }
  [void]$v.Append('</vertices>'); [void]$t.Append('</triangles>')
  if ($tris -eq 0) { return $null }
  return @{ V = $v.ToString(); T = $t.ToString() }
}

# Write one 3MF object made of bodies, each with its filament
function Write-3mf([string]$target, [string]$title, $bodies) {
  $ident = '1 0 0 0 1 0 0 0 1 0 0 0'
  $m = New-Object Text.StringBuilder
  [void]$m.AppendLine('<?xml version="1.0" encoding="UTF-8"?>')
  [void]$m.AppendLine('<model unit="millimeter" xml:lang="en-US" xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2015/02" xmlns:BambuStudio="http://schemas.bambulab.com/package/2021">')
  [void]$m.AppendLine(' <metadata name="BambuStudio:3mfVersion">1</metadata>')
  [void]$m.AppendLine(" <metadata name=`"Title`">$title</metadata>")
  [void]$m.AppendLine(' <resources>')
  $c = New-Object Text.StringBuilder
  $top = $bodies.Count + 1
  [void]$c.AppendLine('<?xml version="1.0" encoding="UTF-8"?>')
  [void]$c.AppendLine('<config>')
  [void]$c.AppendLine(" <object id=`"$top`">")
  [void]$c.AppendLine("  <metadata key=`"name`" value=`"$title`"/>")
  [void]$c.AppendLine("  <metadata key=`"extruder`" value=`"$($bodies[0].Filament)`"/>")
  $i = 0
  foreach ($b in $bodies) {
    $i++
    [void]$m.AppendLine("  <object id=`"$i`" type=`"model`"><mesh>")
    [void]$m.AppendLine($b.Mesh.V); [void]$m.AppendLine($b.Mesh.T)
    [void]$m.AppendLine('  </mesh></object>')
    [void]$c.AppendLine("  <part id=`"$i`" subtype=`"normal_part`">")
    [void]$c.AppendLine("   <metadata key=`"name`" value=`"$($b.Name)`"/>")
    [void]$c.AppendLine('   <metadata key="matrix" value="1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1"/>')
    [void]$c.AppendLine("   <metadata key=`"extruder`" value=`"$($b.Filament)`"/>")
    [void]$c.AppendLine('  </part>')
  }
  [void]$m.AppendLine("  <object id=`"$top`" type=`"model`"><components>")
  for ($k = 1; $k -lt $top; $k++) { [void]$m.AppendLine("   <component objectid=`"$k`" transform=`"$ident`"/>") }
  [void]$m.AppendLine('  </components></object>')
  [void]$m.AppendLine(' </resources>')
  [void]$m.AppendLine(" <build><item objectid=`"$top`" transform=`"$ident`" printable=`"1`"/></build>")
  [void]$m.AppendLine('</model>')
  [void]$c.AppendLine(' </object>'); [void]$c.AppendLine('</config>')
  $types = '<?xml version="1.0" encoding="UTF-8"?><Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types"><Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/><Default Extension="model" ContentType="application/vnd.ms-package.3dmanufacturing-3dmodel+xml"/><Default Extension="config" ContentType="text/xml"/></Types>'
  $rels = '<?xml version="1.0" encoding="UTF-8"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Target="/3D/3dmodel.model" Id="rel-1" Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/></Relationships>'
  if (Test-Path $target) { Remove-Item $target }
  $fs = [IO.File]::Open($target, [IO.FileMode]::Create)
  $zip = New-Object IO.Compression.ZipArchive($fs, [IO.Compression.ZipArchiveMode]::Create)
  $utf8 = New-Object Text.UTF8Encoding($false)
  foreach ($pair in @(@('[Content_Types].xml', $types), @('_rels/.rels', $rels), @('3D/3dmodel.model', $m.ToString()), @('Metadata/model_settings.config', $c.ToString()))) {
    $e = $zip.CreateEntry($pair[0])
    $w = New-Object IO.StreamWriter($e.Open(), $utf8)
    $w.Write($pair[1]); $w.Close()
  }
  $zip.Dispose(); $fs.Dispose()
}

# Join the color files of one part. "shell" stands for shell_color_1 to shell_color_4, "" for color_1 to color_4
function Join-Colors([string]$prefix, [string[]]$parts) {
  $bodies = @()
  foreach ($p in $parts) {
    $k = [int]$p.Substring($p.Length - 1)
    $f = Export-Part $p
    if ($f) {
      $mesh = Read-Mesh $f
      if ($mesh) { $bodies += @{ Name = $p; Filament = $k; Mesh = $mesh } }
    }
  }
  if ($bodies.Count -gt 0) {
    $title = $name; if ($prefix) { $title += ' ' + $prefix.Replace('_', ' ') }
    $file = $prefix; if (-not $file) { $file = 'color' }
    $target = Join-Path $out ($file + '.3mf')
    Write-3mf $target $title $bodies
    Write-Host ("  -> " + $target + "  (" + (($bodies | ForEach-Object { $_.Name + ' = filament ' + $_.Filament }) -join ', ') + ")")
  }
}

# The part menu of the file: part = "..."; // [name, name, ...]
$menu = @()
$line = Get-Content $scadFile.FullName | Where-Object { $_ -match '^part = "[^"]*";\s*//\s*\[(.*)\]' } | Select-Object -First 1
if ($line -and $line -match '//\s*\[(.*)\]') { $menu = @($Matches[1].Split(',') | ForEach-Object { $_.Trim() }) }
$views = @('all', 'assembled', 'exploded', 'section', 'port_section', 'magnet_section', 'fit', 'scene', 'solid', 'back', 'leg_assembled')
if ($menu -contains 'exploded') { $views += 'plate' }                                # there "plate" shows all parts side by side
if ($menu -contains 'scene') { $views += 'shell' }

Write-Host "Exporting $($scadFile.Name) ..."
$script:made = 0; $script:lastLog = ''
Get-ChildItem -Path $out -File | Where-Object { $_.Extension -eq '.stl' -or $_.Extension -eq '.3mf' } | Remove-Item     # from an earlier run
if ($menu.Count -eq 0) { [void](Export-Part '') }
$groups = [ordered]@{}
foreach ($p in $menu) { if ($p -match '^(.*?)_?color_[1-4]$') { if (-not $groups.Contains($Matches[1])) { $groups[$Matches[1]] = @() }; $groups[$Matches[1]] += $p } }
foreach ($g in @($groups.Keys)) { Join-Colors $g $groups[$g] }
foreach ($p in $menu) { if ($p -notmatch 'color_[1-4]$' -and $views -notcontains $p -and -not $groups.Contains($p)) { [void](Export-Part $p) } }
if ($script:made -eq 0) { Write-Host 'Nothing came out. OpenSCAD said:'; Write-Host $script:lastLog; exit 1 }
Write-Host "Done. Files are in $out"
