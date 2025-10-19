# Git 리포지토리 설정 스크립트
# 이 스크립트는 현재 디렉토리에서 Git 리포지토리를 초기화하고 GitHub에 푸시합니다.

Write-Host "=== Git 리포지토리 설정 시작 ===" -ForegroundColor Green
Write-Host ""

# 1. Git 초기화
Write-Host "1. Git 리포지토리 초기화 중..." -ForegroundColor Cyan
git init
if ($LASTEXITCODE -eq 0) {
    Write-Host "   ✓ Git 초기화 완료" -ForegroundColor Green
} else {
    Write-Host "   ✗ Git 초기화 실패" -ForegroundColor Red
    exit 1
}
Write-Host ""

# 2. 파일 스테이징
Write-Host "2. 파일 스테이징 중..." -ForegroundColor Cyan
git add .
if ($LASTEXITCODE -eq 0) {
    Write-Host "   ✓ 파일 스테이징 완료" -ForegroundColor Green
} else {
    Write-Host "   ✗ 파일 스테이징 실패" -ForegroundColor Red
    exit 1
}
Write-Host ""

# 3. 첫 커밋
Write-Host "3. 첫 커밋 생성 중..." -ForegroundColor Cyan
git commit -m "Initial commit: Fashion Website - Vapor Collection"
if ($LASTEXITCODE -eq 0) {
    Write-Host "   ✓ 커밋 완료" -ForegroundColor Green
} else {
    Write-Host "   ✗ 커밋 실패" -ForegroundColor Red
    exit 1
}
Write-Host ""

# 4. 기본 브랜치를 main으로 변경
Write-Host "4. 기본 브랜치를 main으로 설정 중..." -ForegroundColor Cyan
git branch -M main
if ($LASTEXITCODE -eq 0) {
    Write-Host "   ✓ 브랜치 설정 완료" -ForegroundColor Green
} else {
    Write-Host "   ✗ 브랜치 설정 실패" -ForegroundColor Red
}
Write-Host ""

# 5. 원격 리포지토리 추가
Write-Host "5. 원격 리포지토리 연결 중..." -ForegroundColor Cyan
git remote add origin https://github.com/2000refresh-stack/vibe-coding-portfolio.git
if ($LASTEXITCODE -eq 0) {
    Write-Host "   ✓ 원격 리포지토리 연결 완료" -ForegroundColor Green
} else {
    Write-Host "   ✗ 원격 리포지토리 연결 실패 (이미 존재할 수 있음)" -ForegroundColor Yellow
    # 이미 존재하는 경우 URL 업데이트
    git remote set-url origin https://github.com/2000refresh-stack/vibe-coding-portfolio.git
}
Write-Host ""

# 6. GitHub에 푸시
Write-Host "6. GitHub에 푸시 중..." -ForegroundColor Cyan
Write-Host "   (GitHub 인증이 필요할 수 있습니다)" -ForegroundColor Yellow
git push -u origin main
if ($LASTEXITCODE -eq 0) {
    Write-Host "   ✓ GitHub 푸시 완료!" -ForegroundColor Green
} else {
    Write-Host "   ✗ GitHub 푸시 실패" -ForegroundColor Red
    Write-Host "   GitHub 인증 정보를 확인하거나, 아래 명령을 수동으로 실행해주세요:" -ForegroundColor Yellow
    Write-Host "   git push -u origin main" -ForegroundColor White
    exit 1
}
Write-Host ""

Write-Host "=== 모든 작업 완료! ===" -ForegroundColor Green
Write-Host "리포지토리 URL: https://github.com/2000refresh-stack/vibe-coding-portfolio" -ForegroundColor Cyan

