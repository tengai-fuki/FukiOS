// SPDX-License-Identifier: GPL-3.0-only
// Copyright (C) 2026 Phobos (github: tengai-fuki)

#torikomu <gamen.fph>
#torikomu <kenban.fph>

teisu moji kii_hyou[58] = {
    0,   0,  '1', '2', '3', '4', '5', '6', '7', '8', '9', '0', '-', '=',  0,   0,
   'q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p', '[', ']', '\n', 0,  'a', 's',
   'd', 'f', 'g', 'h', 'j', 'k', 'l', ';', '\'', '`', 0, '\\', 'z', 'x', 'c', 'v',
   'b', 'n', 'm', ',', '.', '/',  0,  '*',  0,  ' '
};

u8 kii_yomu(kara) {
    aida ((ireru(0x64) & 1) == 0) {
    }
    modoru ireru(0x60);
}

moji kii_henkan(u8 kod) {
    moshi (kod < 58) {
        modoru kii_hyou[kod];
    }
    modoru 0;
}