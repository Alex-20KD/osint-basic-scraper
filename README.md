# 🔍 OSINT Basic Scraper

Herramienta de reconocimiento pasivo desarrollada en Bash para la recolección de inteligencia de fuentes abiertas (OSINT). Ideal para fases iniciales de Pentesting y auditorías de seguridad web.

## 🚀 Funcionalidades
* **Email Scraping:** Extrae direcciones de correo electrónico corporativas e institucionales.
* **Social Media Recon:** Detecta enlaces a perfiles de redes sociales (Facebook, LinkedIn, GitHub, etc.).
* **Limpieza de Datos:** Filtra resultados duplicados y los organiza automáticamente.

## 🛠️ Requisitos
* Sistema operativo Linux (Probado en **Fedora**).
* `curl` instalado.
* Permisos de ejecución en el script.

## 📖 Modo de Uso
1. Clona este repositorio.
2. Da permisos al script:
   ```bash
   chmod +x scraper.sh
3. Ejecuta la herramienta:
   ./scraper.sh
4. Introduce el dominio (ejemplo: uleam.edu.ec).\
⚠️ Limitaciones (v1.0)
Esta versión utiliza curl, por lo que solo es efectiva en sitios con HTML estático. No detecta información en aplicaciones que requieren renderizado de JavaScript (como Angular o React) en su versión básica.

Desarrollado por Alex-20KD | Domingo de Proyectos de Ciberseguridad.