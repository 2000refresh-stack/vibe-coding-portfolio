@echo off
chcp 65001 >nul
echo.
echo === Git 리포지토리 설정 시작 ===
echo.

REM 1. Git 초기화
echo 1. Git 리포지토리 초기화 중...
git init
if errorlevel 1 (
    echo    [실패] Git 초기화 실패
    pause
    exit /b 1
)
echo    [완료] Git 초기화 완료
echo.

REM 2. 파일 스테이징
echo 2. 파일 스테이징 중...
git add .
if errorlevel 1 (
    echo    [실패] 파일 스테이징 실패
    pause
    exit /b 1
)
echo    [완료] 파일 스테이징 완료
echo.

REM 3. 첫 커밋
echo 3. 첫 커밋 생성 중...
git commit -m "Initial commit: Fashion Website - Vapor Collection"
if errorlevel 1 (
    echo    [실패] 커밋 실패
    pause
    exit /b 1
)
echo    [완료] 커밋 완료
echo.

REM 4. 기본 브랜치를 main으로 변경
echo 4. 기본 브랜치를 main으로 설정 중...
git branch -M main
if errorlevel 1 (
    echo    [경고] 브랜치 설정 실패 (무시 가능)
) else (
    echo    [완료] 브랜치 설정 완료
)
echo.

REM 5. 원격 리포지토리 추가
echo 5. 원격 리포지토리 연결 중...
git remote add origin https://github.com/2000refresh-stack/vibe-coding-portfolio.git
if errorlevel 1 (
    echo    [경고] 원격 리포지토리 연결 실패 (이미 존재할 수 있음)
    git remote set-url origin https://github.com/2000refresh-stack/vibe-coding-portfolio.git
) else (
    echo    [완료] 원격 리포지토리 연결 완료
)
echo.

REM 6. GitHub에 푸시
echo 6. GitHub에 푸시 중...
echo    (GitHub 인증이 필요할 수 있습니다)
git push -u origin main
if errorlevel 1 (
    echo    [실패] GitHub 푸시 실패
    echo    GitHub 인증 정보를 확인하거나, 아래 명령을 수동으로 실행해주세요:
    echo    git push -u origin main
    pause
    exit /b 1
)
echo    [완료] GitHub 푸시 완료!
echo.

echo === 모든 작업 완료! ===
echo 리포지토리 URL: https://github.com/2000refresh-stack/vibe-coding-portfolio
echo.
pause

