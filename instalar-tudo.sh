#!/usr/bin/env bash
set -e

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bash "$DIR/instalar-esquema-cores.sh"
bash "$DIR/instalar-estilo-plasma.sh"
