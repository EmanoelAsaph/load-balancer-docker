Write-Host "Sending 10 requests to the NGINX Load Balancer (http://localhost:80)..."
Write-Host "---"

for ($i = 1; $i -le 10; $i++) {
    $response = (Invoke-WebRequest -Uri "http://localhost:80" -UseBasicParsing).Content
    
    
    $match = [regex]::Match($response, "Handled by: \*\*app[12]\*\*")
    $containerName = $match.Value
    
    Write-Host "Request ${i}: " $containerName
    
    Start-Sleep -Milliseconds 100
}

Write-Host "---"
Write-Host "Testing finished."