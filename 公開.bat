@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

cd /d "%~dp0"

echo ======================================
echo   サイト公開ツール
echo ======================================
echo.
echo 作業フォルダ: %cd%
echo.

if not exist ".git" (
  echo ⚠️  ここはgitリポジトリではないようです。
  echo     このファイルは client-sites フォルダの中に置いてください。
  echo.
  echo （何かキーを押すと閉じます）
  pause >nul
  exit /b 1
)

for /f %%i in ('git status --porcelain') do set HASCHANGE=1

if not defined HASCHANGE (
  echo 📭 新しい変更はありません。
  echo     （アップロードするファイルが追加・変更されていません）
  echo.
  echo （何かキーを押すと閉じます）
  pause >nul
  exit /b 0
)

echo 📂 以下の変更を公開します：
echo --------------------------------------
git status --short
echo --------------------------------------
echo.

set MSG=サイト更新 %date% %time%

echo ⏳ GitHubにアップロード中...
echo.

git add -A
git commit -m "%MSG%"
if errorlevel 1 (
  echo.
  echo ❌ コミットに失敗しました。上記のメッセージを確認してください。
  echo    お名前・メールアドレスの設定が必要な場合、以下を実行してください：
  echo    git config --global user.email "あなたのメールアドレス"
  echo    git config --global user.name "あなたの名前"
  echo.
  echo （何かキーを押すと閉じます）
  pause >nul
  exit /b 1
)

git push
if errorlevel 1 (
  echo.
  echo ❌ アップロード（push）に失敗しました。
  echo    ネット接続、またはGitHubのログイン設定を確認してください。
  echo    解決しない場合は、この画面をスクショして相談してください。
  echo.
  echo （何かキーを押すと閉じます）
  pause >nul
  exit /b 1
)

echo.
echo ======================================
echo ✅ 公開が完了しました！
echo ======================================
echo.
echo 数分後、以下の形のURLで見られるようになります：
echo   https://kumistudio.github.io/client-sites/（フォルダ名）/（ファイル名）
echo.
echo ※ 反映に5〜10分かかることがあります。404の場合は少し待って再読み込みしてください。

echo.
echo （何かキーを押すと閉じます）
pause >nul