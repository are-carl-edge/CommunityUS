NE
<img width="713" height="392" alt="image" src="https://github.com/user-attachments/assets/a2fd28e6-553b-4fec-8205-df8d3777238f" />
SW:Echad's Framework Guard the ID, so O'R Pass is updated OPEN
 <img width="1776" height="1296" alt="image" src="https://github.com/user-attachments/assets/73557b50-561e-4836-b3b3-094edf05bdc3" />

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
