#!/usr/bin/env bash
set -e

COR_DESTAQUE="35,78,130" # #234E82 - Azul royal
ESQUEMA_ORIGEM="/usr/share/color-schemes/BreezeLight.colors"
ESQUEMA_ID="BreezeDarkBlue"
ESQUEMA_NOME="Breeze Dark Blue"
ESQUEMA_DESTINO="$HOME/.local/share/color-schemes/${ESQUEMA_ID}.colors"

echo ">>> Instalando Esquema de Cores: $ESQUEMA_NOME..."
mkdir -p "$HOME/.local/share/color-schemes"
rm -f "$ESQUEMA_DESTINO"
cp "$ESQUEMA_ORIGEM" "$ESQUEMA_DESTINO"

sed -i "s/^ColorScheme=.*/ColorScheme=$ESQUEMA_ID/" "$ESQUEMA_DESTINO"
sed -i "s/^Name=.*/Name=$ESQUEMA_NOME/" "$ESQUEMA_DESTINO"
sed -i '/^Name\[/d' "$ESQUEMA_DESTINO"

# Seleções ativas, inativas (barra lateral do Dolphin) e emblemas das pastas
sed -i "/^\[Colors:Selection\]/,/^\[/ s/^BackgroundNormal=.*/BackgroundNormal=$COR_DESTAQUE/" "$ESQUEMA_DESTINO"
sed -i "/^\[Colors:Selection\]\[Inactive\]/,/^\[/ s/^BackgroundNormal=.*/BackgroundNormal=$COR_DESTAQUE/" "$ESQUEMA_DESTINO"
sed -i "/^\[Colors:Selection\]\[Inactive\]/,/^\[/ s/^ForegroundNormal=.*/ForegroundNormal=255,255,255/" "$ESQUEMA_DESTINO"

plasma-apply-colorscheme "$ESQUEMA_ID"
rm -f "$HOME/.cache/icon-cache.kcache"

echo "Esquema de Cores '$ESQUEMA_NOME' aplicado com sucesso!"
