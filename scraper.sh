#!/bin/bash

# --- COLORES ---
RED='\033[0;31m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
NC='\033[0m'

# Banner estético
echo -e "${RED}"
echo "  🌐 OSINT CONTACT RECON v1.0"
echo "  ---------------------------"
echo -e "${NC}"

# Entrada de usuario
read -p "Introduce el dominio a investigar (ej: uleam.edu.ec): " DOMAIN

# Validamos que el dominio no esté vacío
if [ -z "$DOMAIN" ]; then
    echo -e "${RED}[!] Error: Debes ingresar un dominio.${NC}"
    exit 1
fi

URL="https://$DOMAIN"

echo -e "\n${CYAN}[*] Iniciando escaneo en: $URL...${NC}"
echo -e "${CYAN}[*] Esto puede tardar unos segundos dependiendo del sitio.${NC}\n"

# 1. Búsqueda de Correos Electrónicos
# Usamos un Regex estándar para correos corporativos
echo -e "${YELLOW}[+] Posibles correos electrónicos detectados:${NC}"
curl -sL "$URL" | grep -Eoi "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,6}" | sort -u | sed 's/^/  - /'

# 2. Búsqueda de Redes Sociales
# Filtramos enlaces a las plataformas más comunes
echo -e "\n${YELLOW}[+] Enlaces de redes sociales encontrados:${NC}"
curl -sL "$URL" | grep -Eo "(facebook|twitter|instagram|linkedin|github)\.com/[A-Za-z0-9._-]+" | sort -u | sed 's/^/  - /'

echo -e "\n${GREEN}[OK] Análisis finalizado.${NC}"
