Param()

Write-Host "Publishing EmployeeManagementSystem (Release)..."
dotnet publish -c Release -o ./publish
if ($LASTEXITCODE -eq 0) {
    Write-Host "Publish complete. Output folder: ./publish"
} else {
    Write-Host "Publish failed with exit code $LASTEXITCODE" -ForegroundColor Red
    exit $LASTEXITCODE
}
