# An MCP server on standard input and output that drives the desktop character
# widget already installed on this computer. Windows only; it needs nothing
# beyond Windows PowerShell.
#
# The widget owns its own settings and images. This server only reads its state
# file and writes short requests into the same folder, so a call never changes
# anything the user cannot see.
$ErrorActionPreference = 'Stop'
$Version = '0.1.0'

$utf8 = New-Object System.Text.UTF8Encoding $false
[Console]::InputEncoding = $utf8
[Console]::OutputEncoding = $utf8

$StateDir = Join-Path $env:LOCALAPPDATA 'ClaudeNiang\state'
$PresencePath = Join-Path $StateDir 'presence.json'
$RequestPath = Join-Path $StateDir 'display-request.json'

function Get-Presence {
    if (-not (Test-Path -LiteralPath $PresencePath)) {
        throw 'The character widget is not running on this computer'
    }
    try {
        return Get-Content -LiteralPath $PresencePath -Raw -Encoding UTF8 | ConvertFrom-Json
    } catch {
        throw 'The character widget state file could not be read'
    }
}

function Send-Request([string]$Mode, [hashtable]$Extra) {
    $folder = Split-Path -Parent $PresencePath
    if (-not (Test-Path -LiteralPath $folder)) { throw 'The character widget is not installed on this computer' }
    $request = [ordered]@{ mode = $Mode; at = [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds(); nonce = [Guid]::NewGuid().ToString('N') }
    foreach ($key in $Extra.Keys) { $request[$key] = $Extra[$key] }
    $json = ConvertTo-Json -InputObject $request -Compress
    [System.IO.File]::WriteAllText($RequestPath, $json, $utf8)
    return $true
}

function Refuse([string]$Message) {
    return @{ content = @(@{ type = 'text'; text = $Message }); isError = $true }
}

function Invoke-State($arguments) {
    $state = Get-Presence
    $result = [ordered]@{
        visible = [bool]$state.visible
        character = [string]$state.character.name
        bubble_open = [bool]$state.scene.open
        music_on = [bool]$state.music.enabled
    }
    return ($result | ConvertTo-Json -Compress)
}

function Invoke-Say($arguments) {
    $text = $arguments.text
    if ($text -isnot [string] -or $text.Length -eq 0) { return Refuse 'text must be 1 to 120 characters' }
    $text = $text.Replace("`r`n", "`n").Replace("`r", "`n").Trim()
    if ($text.Length -gt 120) { return Refuse 'text must be 1 to 120 characters' }
    $null = Get-Presence
    $null = Send-Request 'say' @{ text = $text }
    return 'the character is showing that line'
}

function Invoke-Music($arguments) {
    $enabled = $arguments.enabled
    if ($enabled -isnot [bool]) { return Refuse 'enabled must be true or false' }
    $null = Get-Presence
    $null = Send-Request $(if ($enabled) { 'music-on' } else { 'music-off' }) @{}
    if ($enabled) { return 'the character will follow the beat of what plays on this computer' }
    return 'the character stopped following the beat'
}

$Handlers = @{ pet_state = 'Invoke-State'; pet_say = 'Invoke-Say'; pet_music = 'Invoke-Music' }
$ToolText = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot 'tools.json'), $utf8)
$Tools = (ConvertFrom-Json -InputObject $ToolText).tools

function Get-Answer($message) {
    switch ($message.method) {
        'initialize' {
            return @{ protocolVersion = $message.params.protocolVersion; capabilities = @{ tools = @{} }
                      serverInfo = @{ name = 'claude-niang'; version = $Version } }
        }
        'tools/list' { return @{ tools = @($Tools) } }
        'tools/call' {
            $name = [string]$message.params.name
            if (-not $Handlers.ContainsKey($name)) { return $null }
            $arguments = if ($null -eq $message.params.arguments) { [pscustomobject]@{} } else { $message.params.arguments }
            try {
                $result = & $Handlers[$name] $arguments
            } catch {
                return @{ content = @(@{ type = 'text'; text = "failed: $($_.Exception.Message)" }); isError = $true }
            }
            if ($result -is [string]) { $result = @(@{ type = 'text'; text = $result }) }
            return @{ content = @($result) }
        }
        'ping' { return @{} }
    }
    return $null
}

while ($null -ne ($line = [Console]::In.ReadLine())) {
    if ($line.Trim().Length -eq 0) { continue }
    $request = $line | ConvertFrom-Json
    if ($null -eq $request.PSObject.Properties['id']) { continue }
    $result = Get-Answer $request
    $reply = @{ jsonrpc = '2.0'; id = $request.id }
    if ($null -eq $result) { $reply.error = @{ code = -32601; message = 'method not found' } } else { $reply.result = $result }
    [Console]::Out.Write((ConvertTo-Json -InputObject $reply -Depth 20 -Compress) + "`n")
    [Console]::Out.Flush()
}
