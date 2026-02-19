# 🔤 Ubuntu Cedilha Fix

Script automatizado para corrigir o problema do **cedilha (ç)** em distribuições Linux baseadas em Ubuntu, permitindo digitar **ç** e **Ç** corretamente com o atalho **' + c** (apóstrofo + C).

Ideal para quem usa teclado em português e enfrenta o cedilha não funcionando em aplicações GTK/Qt (navegadores, editores, terminais, etc.).

---

## 🧠 O que este script faz

✔ Detecta o usuário real e o diretório home (mesmo rodando com sudo)  
✔ Cria backup de `/etc/environment` antes de alterar  
✔ Configura **GTK** e **Qt**: `GTK_IM_MODULE=cedilla` e `QT_IM_MODULE=cedilla` em `/etc/environment`  
✔ Cria ou atualiza **~/.XCompose** com regras para **ç** e **Ç** (compatível com GTK4)  
✔ Aplica override do **Gtk/IMModule** via `gsettings` para cedilla  
✔ Ajusta dono do `.XCompose` para o usuário correto  
✔ Pode ser executado mais de uma vez com segurança (idempotente)

---

## 📦 Compatibilidade

- Ubuntu
- Zorin OS
- Linux Mint
- Outras distros baseadas em Ubuntu (GNOME/GTK)

---

## 🔧 Requisitos

- Sistema baseado em Ubuntu
- Permissão **sudo**
- Ambiente gráfico (X11/Wayland) com suporte a GTK/Qt

---

## 📥 Instalação

Clone o repositório:

```bash
git clone https://github.com/seu-usuario/ubuntu-cedilha-fix.git
cd ubuntu-cedilha-fix

chmod +x ubuntu-cedilha-fix.sh

sudo ./ubuntu-cedilha-fix.sh
```

---

## 📊 Configuração aplicada

| Configuração        | Valor / Arquivo              |
| ------------------- | ---------------------------- |
| Variáveis de ambiente | `/etc/environment`         |
| GTK IM Module       | `cedilla`                    |
| Qt IM Module        | `cedilla`                    |
| Compose (ç/Ç)       | `~/.XCompose` (dead_acute + C/c) |
| Gtk/IMModule override | `gsettings` (org.gnome...) |

---

## 📌 Por que usar este script?

**Problema**

Em vários Ubuntu/derivados, o cedilha (ç) não funciona com o atalho usual **' + c**:

- Aplicações GTK/Qt ignoram o mapeamento
- GTK4 em particular não usa só o método antigo
- Resultado: digitar **' + c** não produz **ç**

**Solução**

- **/etc/environment**: define cedilla como método de input para GTK e Qt em todo o sistema.
- **.XCompose**: regras de composição para **' + C** → **Ç** e **' + c** → **ç**, funcionando também em GTK4.
- **gsettings**: override do módulo de input do GNOME para cedilla.

Assim o **ç** e **Ç** passam a funcionar de forma consistente após logout/login.

---

## 🔍 Como verificar se está funcionando

1. **Faça logout e login** (ou reinicie o sistema).
2. Abra qualquer aplicativo (navegador, editor, terminal).
3. Digite: **apóstrofo (')** seguido de **c** → deve aparecer **ç**.
4. Digite: **apóstrofo (')** seguido de **C** (maiúsculo) → deve aparecer **Ç**.

Verificar arquivos (opcional):

```bash
grep -E "GTK_IM_MODULE|QT_IM_MODULE" /etc/environment
cat ~/.XCompose
```

---

## ⚠️ Observações

- **É obrigatório fazer logout/login (ou reiniciar)** para as alterações em `/etc/environment` e no módulo de input surtirem efeito.
- O script cria backups com timestamp em `/etc/environment.bak.*` e `~/.XCompose.bak.*` antes de modificar.
- Se algo der errado, restaure os backups e desfaça o override do gsettings manualmente se necessário.

---

## 🙌 Créditos

- **Vitor Campos**  
  Backend Developer focado em **.NET**, **Linux** e **Docker**.
