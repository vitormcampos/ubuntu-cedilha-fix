#!/usr/bin/env bash
set -e

echo "🔧 Corrigindo problema do cedilha (ç) no Ubuntu..."

# Detecta usuário real (caso esteja rodando com sudo)
REAL_USER=${SUDO_USER:-$USER}
REAL_HOME=$(eval echo "~$REAL_USER")

if [ "$EUID" -ne 0 ]; then
  echo "⚠️ Execute com sudo."
  exit 1
fi

echo "👤 Usuário detectado: $REAL_USER"
echo "🏠 Home: $REAL_HOME"

############################################
# 1️⃣ Configuração GTK / QT (Sistema)
############################################

ENV_FILE="/etc/environment"

echo "💾 Criando backup de /etc/environment..."
cp "$ENV_FILE" "${ENV_FILE}.bak.$(date +%s)"

echo "✏️ Aplicando variáveis de ambiente..."

grep -q "GTK_IM_MODULE=cedilla" "$ENV_FILE" || echo "GTK_IM_MODULE=cedilla" >> "$ENV_FILE"
grep -q "QT_IM_MODULE=cedilla" "$ENV_FILE" || echo "QT_IM_MODULE=cedilla" >> "$ENV_FILE"

############################################
# 2️⃣ Correção GTK4 via .XCompose
############################################

XCOMPOSE_FILE="$REAL_HOME/.XCompose"

echo "📝 Configurando .XCompose para GTK4..."

if [ -f "$XCOMPOSE_FILE" ]; then
  cp "$XCOMPOSE_FILE" "${XCOMPOSE_FILE}.bak.$(date +%s)"
fi

cat > "$XCOMPOSE_FILE" <<EOF
include "%L"

<dead_acute> <C> : "Ç" "Ccedilla"
<dead_acute> <c> : "ç" "ccedilla"
EOF

chown "$REAL_USER":"$REAL_USER" "$XCOMPOSE_FILE"

############################################
# 3️⃣ Override GTK IMModule
############################################

echo "⚙️ Aplicando override do Gtk/IMModule..."

sudo -u "$REAL_USER" gsettings set org.gnome.settings-daemon.plugins.xsettings overrides "{'Gtk/IMModule': <'cedilla'>}" || true

############################################
# Finalização
############################################

echo ""
echo "✅ Configuração concluída!"
echo ""
echo "🔁 IMPORTANTE: Faça logout/login ou reinicie o sistema."
echo "🧪 Teste digitando: ' + c"
echo ""

exit 0
