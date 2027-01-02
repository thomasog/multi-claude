# Shared by the installer, CLI and tests. No additional runtime dependencies.
$references = @('System.Drawing')
if ($PSVersionTable.PSVersion.Major -ge 6) {
    # Explicit references replace Add-Type's defaults on modern .NET. Keep its reference assemblies
    # (including collections and the registry), then add the drawing implementation shipped with pwsh.
    $references = @(Get-ChildItem (Join-Path $PSHOME 'ref') -Filter '*.dll' | ForEach-Object FullName)
    $drawing = [Drawing.Bitmap].Assembly
    $references += $drawing.Location
    # .NET 10 exposes drawing signatures through these extra assemblies. Resolve the dependencies
    # from the installed drawing assembly so older PowerShell 7/.NET versions need no special case.
    $references += $drawing.GetReferencedAssemblies() |
        Where-Object Name -like 'System.Private.Windows.*' |
        ForEach-Object { [Reflection.Assembly]::Load($_).Location }
}
# Windows PowerShell's compiler can't write under a folder named outside the system's code page (a Cyrillic or
# Polish user name on an English Windows): for those, a folder of our own in ProgramData that only this user opens.
$saved = $env:TEMP, $env:TMP; $own = $null
if ($PSVersionTable.PSVersion.Major -lt 6 -and [IO.Path]::GetTempPath() -match '[^\x00-\x7F]') {
    $acl = New-Object Security.AccessControl.DirectorySecurity
    $acl.SetSecurityDescriptorSddlForm("D:P(A;OICI;FA;;;$([Security.Principal.WindowsIdentity]::GetCurrent().User))")
    $own = Join-Path $env:ProgramData "multi-claude-$([guid]::NewGuid())"
    [IO.Directory]::CreateDirectory($own, $acl) | Out-Null
    $env:TEMP = $env:TMP = $own
}
try { Add-Type -Path (Join-Path $PSScriptRoot 'MultiClaude.cs') -ReferencedAssemblies $references }
finally {
    $env:TEMP, $env:TMP = $saved
    if ($own) { Remove-Item -LiteralPath $own -Recurse -Force -ErrorAction SilentlyContinue }
}
