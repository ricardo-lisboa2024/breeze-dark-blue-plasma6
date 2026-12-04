#!/usr/bin/env bash
set -e

# ==============================================================================
# Script Unificado: Breeze Dark Blue (Painel Azul Escuro + Títulos Neutros)
# Compatível com KDE Plasma 6 (sobre base Breeze Twilight / Breeze Light)
# ==============================================================================

# Definições de cores em RGB
COR_PAINEL="16,37,63"            # #10253F - Azul escuro (Apenas painel e pop-ups da barra)
COR_DESTAQUE_PASTAS="35,78,130"  # #234E82 - Azul royal (Seleções e ícones de pastas)

# Caminhos e identificadores
TEMA_ORIGEM="/usr/share/plasma/desktoptheme/breeze-dark"
TEMA_ID="breeze-azul-painel"
TEMA_NOME="Breeze Dark Blue"
TEMA_DESTINO="$HOME/.local/share/plasma/desktoptheme/$TEMA_ID"

ESQUEMA_ORIGEM="/usr/share/color-schemes/BreezeLight.colors"
ESQUEMA_ID="BreezeDarkBlue"
ESQUEMA_NOME="Breeze Dark Blue"
ESQUEMA_DESTINO="$HOME/.local/share/color-schemes/${ESQUEMA_ID}.colors"

echo ">>> [1/5] Criando Estilo do Plasma (painel azul escuro)..."
rm -rf "$TEMA_DESTINO"
mkdir -p "$HOME/.local/share/plasma/desktoptheme"
cp -r "$TEMA_ORIGEM" "$TEMA_DESTINO"

rm -f "$TEMA_DESTINO/metadata.json"
cat << EOF > "$TEMA_DESTINO/metadata.json"
{
    "KPackageStructure": "Plasma/Theme",
    "KPlugin": {
        "Authors": [
            {
                "Name": "$USER"
            }
        ],
        "Description": "Painel azul escuro estilo Windows com janelas neutras",
        "EnabledByDefault": true,
        "Id": "$TEMA_ID",
        "License": "LGPL-2.1+",
        "Name": "$TEMA_NOME",
        "Name[pt_BR]": "$TEMA_NOME",
        "Version": "1.0"
    }
}
EOF

sed -i "/^\[Colors:Window\]/,/^\[/ s/^BackgroundNormal=.*/BackgroundNormal=$COR_PAINEL/" "$TEMA_DESTINO/colors"

echo ">>> [2/5] Criando Esquema de Cores ($ESQUEMA_NOME com títulos neutros)..."
mkdir -p "$HOME/.local/share/color-schemes"
rm -f "$ESQUEMA_DESTINO"
cp "$ESQUEMA_ORIGEM" "$ESQUEMA_DESTINO"

sed -i "s/^ColorScheme=.*/ColorScheme=$ESQUEMA_ID/" "$ESQUEMA_DESTINO"
sed -i "s/^Name=.*/Name=$ESQUEMA_NOME/" "$ESQUEMA_DESTINO"
sed -i '/^Name\[/d' "$ESQUEMA_DESTINO"

# Cor de seleção e emblemas visíveis nas pastas (mantendo barra de título neutra)
sed -i "/^\[Colors:Selection\]/,/^\[/ s/^BackgroundNormal=.*/BackgroundNormal=$COR_DESTAQUE_PASTAS/" "$ESQUEMA_DESTINO"

# Cor de seleção e emblemas visíveis nas pastas (ativa e inativa)
sed -i "/^\[Colors:Selection\]/,/^\[/ s/^BackgroundNormal=.*/BackgroundNormal=$COR_DESTAQUE_PASTAS/" "$ESQUEMA_DESTINO"
sed -i "/^\[Colors:Selection\]\[Inactive\]/,/^\[/ s/^BackgroundNormal=.*/BackgroundNormal=$COR_DESTAQUE_PASTAS/" "$ESQUEMA_DESTINO"
sed -i "/^\[Colors:Selection\]\[Inactive\]/,/^\[/ s/^ForegroundNormal=.*/ForegroundNormal=255,255,255/" "$ESQUEMA_DESTINO"


echo ">>> [3/5] Atualizando banco de dados do KDE..."
kbuildsycoca6 --noincremental

echo ">>> [4/5] Aplicando Estilo do Plasma e Esquema de Cores..."
plasma-apply-desktoptheme "$TEMA_ID"
plasma-apply-colorscheme "$ESQUEMA_ID"

echo ">>> [5/5] Limpando caches visuais e reiniciando o painel..."
rm -f "$HOME/.cache/plasma-svgelements-"* "$HOME/.cache/plasma_theme_"* "$HOME/.cache/icon-cache.kcache"
systemctl --user restart plasma-plasmashell.service

echo "=============================================================================="
echo "Instalação concluída! Painel azul escuro e janelas neutras ativados."
echo "=============================================================================="
