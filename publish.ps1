# 构建和发布包到PyPI的PowerShell脚本

# 清理旧的构建文件
Remove-Item -Path "dist/*" -Recurse -Force -ErrorAction SilentlyContinue

# 构建包
Write-Host "构建包..." -ForegroundColor Green
python -m build

# 从环境变量获取PyPI令牌，或提示用户输入
if (-not $env:PYPI_TOKEN) {
    $env:PYPI_TOKEN = Read-Host -Prompt "请输入PyPI令牌" -AsSecureString | ConvertFrom-SecureString -AsPlainText
    if (-not $env:PYPI_TOKEN) {
        Write-Host "未提供PyPI令牌，无法上传" -ForegroundColor Red
        exit 1
    }
}

# 上传到PyPI
Write-Host "上传到PyPI..." -ForegroundColor Green
python -m twine upload --username __token__ --password $env:PYPI_TOKEN dist/*

Write-Host "完成！" -ForegroundColor Green
