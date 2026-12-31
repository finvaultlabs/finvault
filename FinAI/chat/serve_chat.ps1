param([int]$Port = 8011)

$ErrorActionPreference = 'Stop'

$page = Join-Path $PSScriptRoot 'index.html'
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$Port/")
$listener.Start()
Start-Process "http://localhost:$Port/"
Write-Host "FinAI chat: http://localhost:$Port/"
Write-Host 'Close this window to stop.'

while ($listener.IsListening) {
    $context = $listener.GetContext()
    try {
        if ($context.Request.Url.AbsolutePath -eq '/') {
            $body = [System.IO.File]::ReadAllBytes($page)
            $context.Response.ContentType = 'text/html; charset=utf-8'
            $context.Response.OutputStream.Write($body, 0, $body.Length)
        } else {
            $context.Response.StatusCode = 404
        }
    } catch {
        Write-Warning $_.Exception.Message
    } finally {
        $context.Response.Close()
    }
}
