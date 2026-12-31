# Run from this folder: powershell -ExecutionPolicy Bypass -File .\deploy.ps1
flutter build web --release --base-href /bluelife-site/
Remove-Item docs -Recurse -Force -ErrorAction SilentlyContinue
Copy-Item build\web docs -Recurse
Copy-Item docs\index.html docs\404.html
New-Item docs\.nojekyll -ItemType File -Force | Out-Null
git add .
git commit -m "Update Blue Life site"
git push
