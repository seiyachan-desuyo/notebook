$ErrorActionPreference = 'Stop'

$repoPath = 'C:\Users\seiya\Desktop\大三下'
$logPath = Join-Path $repoPath '.git-autosync.log'
$mutexName = 'Global\DaSanXiaNotebookGitAutoSync'
$debounceSeconds = 8

$mutex = New-Object System.Threading.Mutex($false, $mutexName)
if (-not $mutex.WaitOne(0, $false)) {
    exit 0
}

function Write-Log {
    param([string]$Message)

    $timestamp = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
    Add-Content -Path $logPath -Value "[$timestamp] $Message"
}

function Test-IgnoredPath {
    param([string]$Path)

    if ([string]::IsNullOrWhiteSpace($Path)) {
        return $true
    }

    $normalized = $Path.Replace('/', '\')
    $ignoredFragments = @(
        '\.git\',
        '\.vs\',
        '\.vscode\',
        '\node_modules\'
    )

    foreach ($fragment in $ignoredFragments) {
        if ($normalized.Contains($fragment)) {
            return $true
        }
    }

    $fileName = [System.IO.Path]::GetFileName($normalized)
    if ($fileName -in @('.git-autosync.log', '.git-autosync.ps1')) {
        return $true
    }

    if ($fileName.StartsWith('~$') -or $fileName.EndsWith('.tmp') -or $fileName.EndsWith('.swp')) {
        return $true
    }

    return $false
}

function Invoke-GitSync {
    try {
        Set-Location $repoPath
        $statusOutput = git status --porcelain
        if ([string]::IsNullOrWhiteSpace(($statusOutput | Out-String))) {
            return
        }

        git add -A
        $postAddStatus = git status --porcelain
        if ([string]::IsNullOrWhiteSpace(($postAddStatus | Out-String))) {
            return
        }

        $commitMessage = 'auto-sync ' + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')
        git commit -m $commitMessage | Out-Null
        git push | Out-Null
        Write-Log "同步成功: $commitMessage"
    }
    catch {
        Write-Log ("同步失败: " + $_.Exception.Message)
    }
}

try {
    Set-Location $repoPath
    Write-Log '监听已启动'

    $watcher = New-Object System.IO.FileSystemWatcher
    $watcher.Path = $repoPath
    $watcher.IncludeSubdirectories = $true
    $watcher.EnableRaisingEvents = $true
    $watcher.NotifyFilter = [System.IO.NotifyFilters]'FileName, DirectoryName, LastWrite, CreationTime'

    $script:lastEventTime = Get-Date '2000-01-01'

    $action = {
        $fullPath = $Event.SourceEventArgs.FullPath
        if (Test-IgnoredPath -Path $fullPath) {
            return
        }

        $now = Get-Date
        if (($now - $script:lastEventTime).TotalSeconds -lt $debounceSeconds) {
            return
        }

        $script:lastEventTime = $now
        Start-Sleep -Seconds $debounceSeconds
        Invoke-GitSync
    }

    $created = Register-ObjectEvent -InputObject $watcher -EventName Created -Action $action
    $changed = Register-ObjectEvent -InputObject $watcher -EventName Changed -Action $action
    $deleted = Register-ObjectEvent -InputObject $watcher -EventName Deleted -Action $action
    $renamed = Register-ObjectEvent -InputObject $watcher -EventName Renamed -Action $action

    while ($true) {
        Wait-Event -Timeout 5 | Out-Null
    }
}
finally {
    Get-EventSubscriber | Where-Object { $_.SourceObject -is [System.IO.FileSystemWatcher] } | Unregister-Event
    if ($watcher) {
        $watcher.Dispose()
    }
    $mutex.ReleaseMutex() | Out-Null
    $mutex.Dispose()
}