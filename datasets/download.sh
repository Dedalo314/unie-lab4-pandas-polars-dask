#!/bin/bash

# --- 1. Colors & Symbols ---
readonly RED='\033[0;31m'
readonly GREEN='\033[0;32m'
readonly BLUE='\033[0;34m'
readonly NC='\033[0m'
readonly CHECKMARK="✔"
readonly CROSS="✘"

# --- 2. Professional Logger ---
log_status() {
    local color=$1
    local symbol=$2
    local message=$3
    echo -e "${color}${symbol} ${message}${NC}"
}

# --- 3. The Download Function ---
download_file() {
    local url=$1
    local dest=$2

    log_status "$BLUE" "ℹ" "Fetching: $url"

    # --show-progress: Forces the bar even in non-interactive shells
    # --progress=bar:force: Ensures a clean linear bar
    # -q: Hides the noisy header/metadata text
    wget -q --show-progress --progress=bar:force --output-document="$dest" "$url"

    if [[ $? -eq 0 ]]; then
        echo "" # Add a newline after the progress bar finishes
        log_status "$GREEN" "$CHECKMARK" "Download Complete: $dest"
        return 0
    else
        echo ""
        log_status "$RED" "$CROSS" "Error: Could not download file."
        return 1
    fi
}

for i in {150..151}; do
    download_file https://datos.madrid.es/egob/catalogo/208627-$i-transporte-ptomedida-historico.zip 208627-$i-transporte-ptomedida-historico.zip;
    unzip 208627-$i-transporte-ptomedida-historico.zip;
done

download_file https://datos.madrid.es/egob/catalogo/202468-278-intensidad-trafico.csv 202468-278-intensidad-trafico.csv

# Optional: Exit script with the status of the download
exit $?