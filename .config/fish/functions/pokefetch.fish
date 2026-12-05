function pokefetch
    set -l pokemon_list \
    vaporeon jolteon flareon espeon umbreon leafeon glaceon sylveon
    set -l fetcher fastfetch --logo none

    set -l extra_padding_h 0
    set -l extra_padding_w 0

    # Espaço reservado para o sprite
    set -l width 40

    set -l fetcher_height ($fetcher | count)

    # Sorteia e pega o sprite (string collect mantém tudo como uma string só)
    set -l sprite (pokeget (random choice $pokemon_list) --hide-name | string collect)

    set -l height (printf '%s\n' $sprite | count)

    # Padding vertical para centralizar
    set -l pad_top (math "max(0, floor(($fetcher_height - $height) / 2) + $extra_padding_h)")

    # Largura real do sprite, sem os códigos de cor ANSI
    set -l sprite_width (printf '%s\n' $sprite \
        | string replace -ra '\e\[[0-9;]*m' '' \
        | string length \
        | sort -n | tail -n 1)

    # Padding lateral
    set -l pad_left (math "max(0, floor(($width - $sprite_width) / 2) + $extra_padding_w)")
    set -l pad_right (math "max(0, floor(($width - $sprite_width + 1) / 2) + $extra_padding_w)")

    printf '%s\n' $sprite | $fetcher --file-raw - \
        --logo-padding-top $pad_top \
        --logo-padding-left $pad_left \
        --logo-padding-right $pad_right
end
