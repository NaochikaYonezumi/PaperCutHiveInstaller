# PowerShell Script to install PaperCut Hive print client and edge node via GPO

# JSON設定ファイルの読み込み
$configPath = Join-Path $PSScriptRoot "config.json"
$config = Get-Content -Path $configPath -Raw | ConvertFrom-Json

# インストーラーのパス（スクリプトと同じフォルダ）
$networkInstallerPath = Join-Path $PSScriptRoot "papercut-hive.exe"

# Print Client用変数（環境変数を展開）
$clientInstallFolder = [Environment]::ExpandEnvironmentVariables($config.printClient.installFolder)
$userKey = $config.printClient.userKey
$orgId = $config.printClient.orgId

# Edge Node用変数
$edgeNodeInstallFolder = $config.edgeNode.installFolder
$systemKey = $config.edgeNode.systemKey

# Print Clientのインストール済みチェック
if (-not (Test-Path -Path $clientInstallFolder)) {
    Start-Process -FilePath $networkInstallerPath `
        -ArgumentList "/VERYSILENT /CURRENTUSER /userkey=`"$userKey`" /orgId=`"$orgId`""
}

# Edge Nodeのインストール済みチェック
if (-not (Test-Path -Path $edgeNodeInstallFolder)) {
    Start-Process -FilePath $networkInstallerPath `
        -ArgumentList "/VERYSILENT /systemKey=`"$systemKey`""
}