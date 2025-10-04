# Script para criar um pacote portável do OPL PC Tools
Write-Host "Criando pacote portável do OPL PC Tools para Windows ARM64..."

# Criar diretório do pacote
$packageDir = "OPL-PC-Tools-ARM64-Portable"
if (Test-Path $packageDir) {
    Remove-Item $packageDir -Recurse -Force
}
New-Item -ItemType Directory -Path $packageDir -Force

# Copiar executável
Copy-Item "build\Release\oplpctools.exe" "$packageDir\"

# Copiar DLLs do Qt
$qtBinDir = "C:\Qt\6.9.3\msvc2022_arm64\bin"
Copy-Item "$qtBinDir\*.dll" "$packageDir\" -Force

# Copiar plugins
$qtPluginsDir = "C:\Qt\6.9.3\msvc2022_arm64\plugins"
Copy-Item "$qtPluginsDir\platforms" "$packageDir\" -Recurse -Force
Copy-Item "$qtPluginsDir\imageformats" "$packageDir\" -Recurse -Force
Copy-Item "$qtPluginsDir\styles" "$packageDir\" -Recurse -Force
Copy-Item "$qtPluginsDir\iconengines" "$packageDir\" -Recurse -Force

# Copiar arquivos de tradução
Copy-Item "build\Release\*.qm" "$packageDir\" -Force

# Criar arquivo de inicialização
$launcherScript = @"
@echo off
echo Iniciando OPL PC Tools para Windows ARM64...
echo.
echo Certifique-se de que este diretório contenha todas as DLLs necessárias.
echo.
oplpctools.exe
pause
"@

$launcherScript | Out-File -FilePath "$packageDir\Run-OPL-PC-Tools.bat" -Encoding ASCII

# Criar README
$readmeContent = @"
OPL PC Tools para Windows ARM64
================================

Este é um pacote portável do OPL PC Tools compilado para Windows ARM64.

COMO USAR:
1. Execute "Run-OPL-PC-Tools.bat" para iniciar o aplicativo
2. Ou execute diretamente "oplpctools.exe"

REQUISITOS:
- Windows 11 ARM64
- Visual C++ Redistributable 2022 ARM64 (se necessário)

ARQUIVOS INCLUÍDOS:
- oplpctools.exe: Executável principal
- Qt6*.dll: Bibliotecas Qt6 necessárias
- platforms/: Plugins de plataforma Qt
- imageformats/: Plugins de formato de imagem
- styles/: Plugins de estilo Qt
- iconengines/: Plugins de engine de ícones
- *.qm: Arquivos de tradução

PROBLEMAS COMUNS:
- Se aparecer erro de DLL ausente, certifique-se de que o Visual C++ Redistributable 2022 ARM64 está instalado
- Para melhor compatibilidade, execute como administrador

Versão compilada em: $(Get-Date -Format "dd/MM/yyyy HH:mm:ss")
"@

$readmeContent | Out-File -FilePath "$packageDir\README.txt" -Encoding UTF8

Write-Host "Pacote criado com sucesso em: $packageDir"
Write-Host "Arquivos copiados:"
Get-ChildItem $packageDir -Recurse | Measure-Object | Select-Object Count

