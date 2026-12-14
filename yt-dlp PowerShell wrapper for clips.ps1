 # yt-dlp PowerShell wrapper for Twitch clips
 param(
     ]$ClipUrls,          # array of clip URLs or IDs
     $OutputFolder = "$PSScriptRoot\Clips"
)

 # Ensure output folder exists
 if (-not (Test-Path $OutputFolder)) {
     New-Item -ItemType Directory -Path $OutputFolder | Out-Null
}

 # Loop through each clip URL
 foreach ($url in $ClipUrls) {
     # Build the yt-dlp command
     $ytDlpCmd = "yt-dlp -o `"$OutputFolder\%(title)s.%(ext)s`" $url"

     # Execute the command
     Write-Host "Downloading $url ..."
     Invoke-Expression $ytDlpCmd
 }
