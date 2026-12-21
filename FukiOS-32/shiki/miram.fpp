// SPDX-License-Identifier: GPL-3.0-only
// Copyright (C) 2026 Phobos (github: tengai-fuki)

#torikomu <gamen.fph>
#torikomu <shiki.fph>

seiteki fugonashi seisu s_hex_oku(teisu moji *s) {
    fugonashi seisu atai = 0;
    seisu i = 0;

    aida (s[i] == ' ') {
        i++;
    }
    moshi (s[i] == '0' && (s[i + 1] == 'x' || s[i + 1] == 'X')) {
        i += 2;
    }

    aida (s[i] != '\0') {
        moji c = s[i];
        moshi (c >= '0' && c <= '9') {
            atai = (atai << 4) | (fugonashi seisu)(c - '0');
        } soreigai moshi (c >= 'a' && c <= 'f') {
            atai = (atai << 4) | (fugonashi seisu)(c - 'a' + 10);
        } soreigai moshi (c >= 'A' && c <= 'F') {
            atai = (atai << 4) | (fugonashi seisu)(c - 'A' + 10);
        } soreigai {
            nukeru;
        }
        i++;
    }

    modoru atai;
}

kara shiki_miru(teisu moji *hikisuu) {
    teisu moji *hex = "0123456789ABCDEF";
    fugonashi seisu adres;
    fugonashi moji kihatsu *ram;
    moji satir[80];
    seisu g, i, pos;

    pos = 0;
    aida (hikisuu[pos] == ' ') {
        pos++;
    }
    moshi (hikisuu[pos] == '\0') {
        kaku("Kullanim: miru <hex>\n");
        kaku("Ornek: miru 0x7DF0 / miru 0xB80A0\n");
        modoru;
    }

    adres = s_hex_oku(hikisuu + pos);
    ram = (fugonashi moji kihatsu *)adres;

    kurikaesu (g = 0; g < 8; g++) {
        fugonashi seisu satir_adres = adres + (fugonashi seisu)(g * 16);
        pos = 0;

        kurikaesu (i = 7; i >= 0; i--) {
            satir[pos] = hex[(satir_adres >> (i * 4)) & 0xF];
            pos++;
        }
        satir[pos++] = ':';
        satir[pos++] = ' ';

        kurikaesu (i = 0; i < 16; i++) {
            fugonashi moji b = ram[g * 16 + i];
            satir[pos++] = hex[(b >> 4) & 0xF];
            satir[pos++] = hex[b & 0xF];
            satir[pos++] = ' ';
            moshi (i == 7) {
                satir[pos++] = ' ';
            }
        }

        satir[pos++] = '|';
        kurikaesu (i = 0; i < 16; i++) {
            fugonashi moji b = ram[g * 16 + i];
            moshi (b >= 32 && b <= 126) {
                satir[pos++] = (moji)b;
            } soreigai {
                satir[pos++] = '.';
            }
        }
        satir[pos++] = '|';
        satir[pos++] = '\n';
        satir[pos] = '\0';

        kaku(satir);
    }
}
