// SPDX-License-Identifier: GPL-3.0-only
// Copyright (C) 2026 Phobos (github: tengai-fuki)

#torikomu <shiki.fph>

seiteki kara s_outw(fugonashi mijikai port, fugonashi mijikai atai) {
    __asm__ kihatsu ("outw %%ax, %%dx" : : "a"(atai), "d"(port));
}

kara shiki_heisa(teisu moji *hikisuu) {
    s_outw(0x604, 0x2000);
    s_outw(0xB004, 0x2000);
    __asm__ kihatsu ("cli");
    aida (1) {
        __asm__ kihatsu ("hlt");
    }
}
