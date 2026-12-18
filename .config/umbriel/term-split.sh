#!/bin/sh
# Abre um terminal e o empilha na coluna da esquerda (equivalente ao term-split.sh do niri).
# Terminal a usar. Pode ser sobrescrito: TERM_CMD=foot ./term-split.sh
TERM_CMD="${TERM_CMD:-foot}"

tag="dev.termsplit.t$$"

case "$TERM_CMD" in
    foot)                    "$TERM_CMD" --app-id="$tag" & ;;
    ghostty|alacritty|kitty) "$TERM_CMD" --class="$tag" & ;;
    wezterm)                 wezterm start --class "$tag" & ;;
    *) echo "Terminal não suportado: $TERM_CMD" >&2; exit 1 ;;
esac

# Confira o nome do campo com: umbriel windows --json | jq
for i in $(seq 1 20); do
    id=$(umbriel windows --json | jq -r --arg t "$tag" '.[] | select(.app_id==$t) | .id')
    [ -n "$id" ] && break
    sleep 0.05
done
[ -z "$id" ] && exit 1

umbriel msg window-focus "$id"
umbriel msg window-consume-or-expel-left
