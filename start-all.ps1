# ============================================================
# Script de demarrage de tous les microservices
# ============================================================
# Ordre : 1) Eureka  2) Microservices  3) Gateway
# ============================================================

$root = Split-Path -Parent $MyInvocation.MyCommand.Path

function Start-Service {
    param(
        [string]$Name,
        [string]$Path
    )
    Write-Host "  Demarrage de $Name..." -ForegroundColor Cyan
    Start-Process powershell -ArgumentList "-NoExit", "-Command", `
        "Set-Location '$Path'; Write-Host '=== $Name ===' -ForegroundColor Green; .\mvnw.cmd spring-boot:run"
}

Write-Host ""
Write-Host "============================================" -ForegroundColor Yellow
Write-Host "  TALLER MECANICO - Demarrage des services" -ForegroundColor Yellow
Write-Host "============================================" -ForegroundColor Yellow
Write-Host ""

# ── 1. Eureka Server ────────────────────────────────────────
Write-Host "[1/3] Eureka Server (port 8761)" -ForegroundColor Magenta
Start-Service -Name "Eureka-Server" -Path "$root\Eureka-Server\Eureka-Server"

Write-Host "      Attente de 20 secondes pour qu'Eureka demarre..." -ForegroundColor Gray
Start-Sleep -Seconds 20

# ── 2. Microservices ────────────────────────────────────────
Write-Host ""
Write-Host "[2/3] Microservices" -ForegroundColor Magenta

$ms = @(
    @{ Name = "ClienteMS    (8080)"; Path = "$root\TALLERMECANICO3\ClienteMS"     },
    @{ Name = "VehiculoMS   (8081)"; Path = "$root\TALLERMECANICO3\VehiculoMS"    },
    @{ Name = "EmpleadoMS   (8082)"; Path = "$root\TALLERMECANICO3\EmpleadoMS"    },
    @{ Name = "OrdenTrabajoMS(8083)";Path = "$root\TALLERMECANICO3\OrdenTrabajoMS"},
    @{ Name = "DiagnosticoMS(8084)"; Path = "$root\TALLERMECANICO3\DiagnosticoMS" },
    @{ Name = "RepuestoMS   (8085)"; Path = "$root\TALLERMECANICO3\RepuestoMS"    },
    @{ Name = "ReparacionMS (8086)"; Path = "$root\TALLERMECANICO3\ReparacionMS"  },
    @{ Name = "PagosMS      (8087)"; Path = "$root\TALLERMECANICO3\PagosMS"       }
)

foreach ($svc in $ms) {
    Start-Service -Name $svc.Name -Path $svc.Path
    Start-Sleep -Seconds 2
}

Write-Host "      Attente de 30 secondes pour que les microservices demarrent..." -ForegroundColor Gray
Start-Sleep -Seconds 30

# ── 3. Gateway ──────────────────────────────────────────────
Write-Host ""
Write-Host "[3/3] Gateway (port 8088)" -ForegroundColor Magenta
Start-Service -Name "Gateway" -Path "$root\gateway\gateway"

Write-Host ""
Write-Host "============================================" -ForegroundColor Green
Write-Host "  Tous les services ont ete lances !" -ForegroundColor Green
Write-Host ""
Write-Host "  Eureka   : http://localhost:8761"
Write-Host "  Gateway  : http://localhost:8088"
Write-Host "  ClienteMS: http://localhost:8080/swagger-ui.html"
Write-Host "============================================" -ForegroundColor Green
Write-Host ""
