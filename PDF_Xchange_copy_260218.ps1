$quelle1 = "\\HANNAS201\inst\##Software\PDF XChange\Pro\Ver 10\"
$ziel1 = "C:\PDF_XChange_temp"

$quelle2 = "\\HANNAS201\inst\##Software\PDF XChange\Pro\Ver 10\Lizenz"
$lizenzVault = "aBcD.xcvault"
$logName = "PDFxchangeInstallLog.txt"
$logZiel = Join-Path $ziel1 $logName



# Rekursiv jüngste Datei ermitteln
$juengsteDatei = Get-ChildItem $quelle1 -File -Recurse |
    Sort-Object LastWriteTime -Descending |
    Select-Object -First 1

if (-not $juengsteDatei) {
    Write-Host "Keine Datei gefunden."
    exit 1
}

# Ordner der Datei ermitteln
$ordner = $juengsteDatei.Directory.FullName
$ordnerName = $juengsteDatei.Directory.Name

# Zielpfad zusammensetzen
$ziel1pfad = Join-Path $ziel1 $ordnerName

$ordner
$ziel1pfad


# Ordner kopieren
robocopy $quelle2 $ziel1pfad /E /Z /R:3 /W:10

robocopy $ordner $ziel1pfad /E /Z /R:3 /W:10

Write-Host "Transfer abgeschlossen" -ForegroundColor Green
############################################# Ende des Transfervorgangs


############################################# Variablen beladen
$userName = $env:COMPUTERNAME
$organization = "Haensel Processing GmbH"
$userEmail = "mailadmin@haensel-processing.de"


$xcvaultPfad = Get-ChildItem -Path $ziel1pfad -Recurse -File -Filter "*.html" |
               Select-Object -First 1 -ExpandProperty FullName


$msiPfad = Get-ChildItem -Path $ziel1pfad -Recurse -File -Filter "*.msi" |
               Select-Object -First 1 -ExpandProperty FullName

############################################# MSIexec ausführen


## Optionen: logausgabe, silent, ohne neustart installieren
msiexec
#/i "C:\PDF_XChange_temp\ProV10.x64.msi"
/i $msiPfad
/quiet
/norestart
/l*v $logZiel


## PROPERTYS
NOUPDATER="1"
USERNAME=$env:COMPUTERNAME
ORGANIZATION=$organization
USEREMAIL=$userEmail
APP_LANG=de-DE
#APP_LANG=0x0407
#ProductLanguage=1031
DESKTOP_SHORTCUTS="0"
VIEW_IN_BROWSERS ="1"
SET_PRINTER_AS_DEFAULT="0"
KEYFILE=$xcvaultPfad

<## PDF-XChange Updater nicht installieren ?????
ADDLOCAL="
F_Viewer,
F_Plugins,
F_Plugin_SP,
F_FileOpenPlugin,
F_ReadOutLoudPlugin,
F_EOCRAPlugin,
F_AzureRMSPlugin,
F_OptimizerPlugin,
F_BookmarksPlugin,
F_PDFAPlugin,
F_SPPlugin,
F_GDPlugin,
F_OFCPlugin,
F_IdentifyFormsPlugin,
F_DBPlugin,
F_OCRPlugin,
F_MDPlugin,
F_ODPlugin,
F_BoxPlugin,
F_3DPlugin,
F_ColorPlugin,
F_CSVPlugin,
F_BrowserPlugins,
F_NPPlugin,
F_IEPlugin,
F_SanitizePlugin,
F_VLangs,
F_Tools,
F_Tools_Plugins,
F_TLangs,
F_Drivers,
F_Office2PDF,
F_OfficeAddin,
F_IEAddin,
F_Langs_Drv,
F_ShellExt,
F_KeyInstaller,
F_BrowserExts,
F_ChromeExt,
F_EdgeExt
"
#>





