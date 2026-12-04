#!/usr/bin/env bash
set -e

COR_PAINEL="16,37,63" # #10253F - Azul escuro
TEMA_ORIGEM="/usr/share/plasma/desktoptheme/breeze-dark"
TEMA_ID="breeze-dark-blue"
TEMA_NOME="Breeze Dark Blue"
TEMA_DESTINO="$HOME/.local/share/plasma/desktoptheme/$TEMA_ID"

echo ">>> Instalando Estilo do Plasma: $TEMA_NOME..."
rm -rf "$TEMA_DESTINO"
mkdir -p "$HOME/.local/share/plasma/desktoptheme"
cp -r "$TEMA_ORIGEM" "$TEMA_DESTINO"

rm -f "$TEMA_DESTINO/metadata.json"
cat << META > "$TEMA_DESTINO/metadata.json"
{
    "KPackageStructure": "Plasma/Theme",
    "KPlugin": {
        "Authors": [
            {
                "Name": "Ricardo Lisboa"
            }
        ],
        "Description": "Painel azul escuro estilo Windows para KDE Plasma 6",
        "EnabledByDefault": true,
        "Id": "$TEMA_ID",
        "License": "LGPL-2.1+",
        "Name": "$TEMA_NOME",
        "Name[pt_BR]": "$TEMA_NOME",
        "Version": "1.0"
    }
}
META

sed -i "/^\[Colors:Window\]/,/^\[/ s/^BackgroundNormal=.*/BackgroundNormal=$COR_PAINEL/" "$TEMA_DESTINO/colors"

kbuildsycoca6 --noincremental
plasma-apply-desktoptheme "$TEMA_ID"
rm -f "$HOME/.cache/plasma-svgelements-"* "$HOME/.cache/plasma_theme_"*
systemctl --user restart plasma-plasmashell.service

echo "Estilo do Plasma '$TEMA_NOME' aplicado com sucesso!"
