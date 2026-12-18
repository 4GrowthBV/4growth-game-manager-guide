<#
  HiHaHo-toegang instellen (Windows)

  Opent een venster waarin de game manager zijn HiHaHo-token en mapnummer plakt.
  Slaat beide op als gebruikersinstelling (HIHAHO_TOKEN en HIHAHO_FOLDER) en test
  meteen of de toegang werkt. Het token wordt nooit getoond, gelogd of in een
  bestand gezet. Claude ziet alleen de uitkomst.

  Gebruik (Claude start dit voor je):
    powershell -NoProfile -ExecutionPolicy Bypass -File toegang-instellen.ps1
  Alleen controleren, zonder venster:
    powershell -NoProfile -ExecutionPolicy Bypass -File toegang-instellen.ps1 -Controleer

  Getest op Windows 11. Niet getest op Mac (daar werkt dit script niet).
#>
param(
    [switch]$Controleer,
    [string]$TokenNaam = "HIHAHO_TOKEN",
    [string]$MapNaam = "HIHAHO_FOLDER"
)

$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$Api = "https://api.hihaho.com/v2"

function Test-Toegang([string]$token, [int]$map) {
    $headers = @{ Authorization = "Bearer $token"; Accept = "application/json" }
    $mappen = @()
    $url = "$Api/video-container"
    try {
        for ($i = 0; $url -and $i -lt 20; $i++) {
            $res = Invoke-RestMethod -Uri $url -Headers $headers -Method Get
            $mappen += $res.data
            $url = $res.links.next
        }
    } catch {
        $code = $null
        if ($_.Exception.Response) { $code = [int]$_.Exception.Response.StatusCode }
        if ($code -eq 401) { return "MISLUKT: HiHaHo herkent dit token niet. Maak in de Studio een nieuw token en probeer opnieuw." }
        if ($code) { return "MISLUKT: HiHaHo gaf foutcode $code. Probeer het later opnieuw of vraag hulp." }
        return "MISLUKT: geen verbinding met HiHaHo. Controleer je internet en probeer opnieuw."
    }
    $eigen = $mappen | Where-Object { $_.id -eq $map } | Select-Object -First 1
    if (-not $eigen) {
        return "MISLUKT: het token werkt, maar map $map is met deze toegang niet te zien. Controleer het mapnummer."
    }
    $tekst = "GELUKT: je toegang werkt. Je assistent werkt in map $map ($($eigen.name))."
    if ($mappen.Count -gt 1) {
        $tekst += " Let op: met deze toegang zijn $($mappen.Count) mappen te zien. Het script schrijft alleen in jouw map."
    }
    return $tekst
}

if ($Controleer) {
    $t = [Environment]::GetEnvironmentVariable($TokenNaam, "Process")
    if (-not $t) { $t = [Environment]::GetEnvironmentVariable($TokenNaam, "User") }
    $m = [Environment]::GetEnvironmentVariable($MapNaam, "Process")
    if (-not $m) { $m = [Environment]::GetEnvironmentVariable($MapNaam, "User") }
    if (-not $t) { Write-Output "MISLUKT: er staat nog geen $TokenNaam op deze computer."; exit 1 }
    if (-not ($m -match '^\d+$')) { Write-Output "MISLUKT: er staat nog geen geldig mapnummer ($MapNaam) op deze computer."; exit 1 }
    $uit = Test-Toegang $t.Trim() ([int]$m)
    Write-Output $uit
    if ($uit -like "GELUKT*") { exit 0 } else { exit 1 }
}

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()

$groen = [System.Drawing.Color]::FromArgb(46, 158, 79)
$form = New-Object System.Windows.Forms.Form
$form.Text = "HiHaHo-toegang instellen"
$form.Size = New-Object System.Drawing.Size(480, 330)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.MinimizeBox = $false
$form.TopMost = $true
$form.Font = New-Object System.Drawing.Font("Segoe UI", 10)

$uitleg = New-Object System.Windows.Forms.Label
$uitleg.Text = "Plak hieronder je HiHaHo-token. Je ziet alleen puntjes; dat hoort zo.`r`nHet token wordt alleen op deze computer bewaard."
$uitleg.Location = New-Object System.Drawing.Point(20, 15)
$uitleg.Size = New-Object System.Drawing.Size(430, 45)
$form.Controls.Add($uitleg)

$lblT = New-Object System.Windows.Forms.Label
$lblT.Text = "1. Token (plakken met Ctrl+V)"
$lblT.Location = New-Object System.Drawing.Point(20, 70)
$lblT.Size = New-Object System.Drawing.Size(430, 22)
$form.Controls.Add($lblT)

$txtT = New-Object System.Windows.Forms.TextBox
$txtT.Location = New-Object System.Drawing.Point(20, 94)
$txtT.Size = New-Object System.Drawing.Size(425, 26)
$txtT.UseSystemPasswordChar = $true
$form.Controls.Add($txtT)

$lblM = New-Object System.Windows.Forms.Label
$lblM.Text = "2. Mapnummer (krijg je van 4Growth)"
$lblM.Location = New-Object System.Drawing.Point(20, 135)
$lblM.Size = New-Object System.Drawing.Size(430, 22)
$form.Controls.Add($lblM)

$txtM = New-Object System.Windows.Forms.TextBox
$txtM.Location = New-Object System.Drawing.Point(20, 159)
$txtM.Size = New-Object System.Drawing.Size(150, 26)
$bestaand = [Environment]::GetEnvironmentVariable($MapNaam, "User")
if ($bestaand) { $txtM.Text = $bestaand }
$form.Controls.Add($txtM)

$melding = New-Object System.Windows.Forms.Label
$melding.Location = New-Object System.Drawing.Point(20, 195)
$melding.Size = New-Object System.Drawing.Size(430, 40)
$melding.ForeColor = [System.Drawing.Color]::FromArgb(180, 0, 0)
$form.Controls.Add($melding)

$ok = New-Object System.Windows.Forms.Button
$ok.Text = "Opslaan en testen"
$ok.Location = New-Object System.Drawing.Point(20, 240)
$ok.Size = New-Object System.Drawing.Size(170, 34)
$ok.BackColor = $groen
$ok.ForeColor = [System.Drawing.Color]::White
$ok.FlatStyle = "Flat"
$form.Controls.Add($ok)
$form.AcceptButton = $ok

$annuleer = New-Object System.Windows.Forms.Button
$annuleer.Text = "Annuleren"
$annuleer.Location = New-Object System.Drawing.Point(200, 240)
$annuleer.Size = New-Object System.Drawing.Size(110, 34)
$annuleer.DialogResult = [System.Windows.Forms.DialogResult]::Cancel
$form.Controls.Add($annuleer)
$form.CancelButton = $annuleer

$script:uitkomst = $null
$ok.Add_Click({
    $t = ($txtT.Text -replace '^\s*Bearer\s+', '').Trim()
    $m = $txtM.Text.Trim()
    if ($t.Length -lt 20) { $melding.Text = "Plak eerst je token. Het is een lange code."; return }
    if ($m -notmatch '^\d+$') { $melding.Text = "Vul het mapnummer in, alleen cijfers."; return }
    $melding.ForeColor = [System.Drawing.Color]::FromArgb(60, 60, 60)
    $melding.Text = "Bezig met testen bij HiHaHo..."
    $form.Refresh()
    $uit = Test-Toegang $t ([int]$m)
    if ($uit -like "GELUKT*") {
        [Environment]::SetEnvironmentVariable($TokenNaam, $t, "User")
        [Environment]::SetEnvironmentVariable($MapNaam, $m, "User")
        $script:uitkomst = $uit
        $form.Close()
    } else {
        $melding.ForeColor = [System.Drawing.Color]::FromArgb(180, 0, 0)
        $melding.Text = ($uit -replace '^MISLUKT: ', '')
    }
})

[void]$form.ShowDialog()
$txtT.Text = ""

if ($script:uitkomst) {
    Write-Output $script:uitkomst
    Write-Output "Opgeslagen op deze computer. Je hoeft niets te herstarten."
    exit 0
} else {
    Write-Output "GESTOPT: er is niets opgeslagen."
    exit 1
}
