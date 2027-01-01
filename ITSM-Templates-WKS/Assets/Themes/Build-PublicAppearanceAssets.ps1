#requires -Version 5.1
[CmdletBinding()]
param([string]$OutputDirectory=(Join-Path $env:TEMP ('ITSM-WKS-Appearance-'+[guid]::NewGuid().ToString('N'))))
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot '..\Scripts\Common\ITSM-Templates-WKS.psm1') -Force
if (Test-Path -LiteralPath $OutputDirectory) { throw 'Choose a new output directory.' }
$root=(New-Item -ItemType Directory -Path $OutputDirectory).FullName
$images=Join-Path $root 'CustomImages'
foreach ($name in 'wallpaperDefault.jpg','backgroundDefault.jpg') { New-WksBrandImage -Path (Join-Path $images $name) -Kind Wallpaper }
New-WksBrandImage -Path (Join-Path $images 'oemlogo.bmp') -Kind Logo -Size 160
foreach ($size in 32,40,48,192,448) {
    $name=if ($size -eq 448) {'user.png'} else {"user-$size.png"}
    New-WksBrandImage -Path (Join-Path $images $name) -Kind Account -Size $size
}
$theme=Join-Path $root 'ITSM-Templates-WKS.theme'
$content=(Get-Content -LiteralPath (Join-Path $PSScriptRoot 'ITSM-Templates-WKS.theme') -Raw) -replace '(?m)^Wallpaper=.*$','Wallpaper=DesktopBackground\wallpaperDefault.jpg'
[IO.File]::WriteAllText($theme,$content,[Text.Encoding]::ASCII)
$ddf=Join-Path $root 'theme.ddf'
@(
    '.OPTION EXPLICIT'
    '.Set Cabinet=ON'
    '.Set Compress=ON'
    '.Set CompressionType=MSZIP'
    '.Set CabinetNameTemplate=ITSM-Templates-WKS.deskthemepack'
    ('.Set DiskDirectoryTemplate="'+$root+'"')
    ('"'+$theme+'"')
    '.Set DestinationDir=DesktopBackground'
    ('"'+(Join-Path $images 'wallpaperDefault.jpg')+'"')
) | Set-Content -LiteralPath $ddf -Encoding ASCII
Push-Location $root
try { & makecab.exe /F $ddf; if ($LASTEXITCODE -ne 0) { throw 'Theme cabinet build failed.' } } finally { Pop-Location }
$pack=Join-Path $root 'ITSM-Templates-WKS.deskthemepack'
$stream=[IO.File]::OpenRead($pack)
try { $header=New-Object byte[] 4; if ($stream.Read($header,0,4) -ne 4 -or [Text.Encoding]::ASCII.GetString($header) -ne 'MSCF') { throw 'Invalid cabinet header.' } } finally { $stream.Dispose() }
Get-ChildItem -LiteralPath $root -File -Recurse | Get-FileHash -Algorithm SHA256
Write-Host "Appearance package built in $root. Validate theme import on a pilot; no theme was applied."
