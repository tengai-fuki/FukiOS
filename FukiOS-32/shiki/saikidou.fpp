// SPDX-License-Identifier: GPL-3.0-only
// Copyright (C) 2026 Phobos (github: tengai-fuki)

#torikomu <shiki.fph>

seiteki fugonashi moji s_inb(fugonashi mijikai port) {
    fugonashi moji kekka;
    __asm__ kihatsu ("inb %%dx, %%al" : "=a"(kekka) : "d"(port));
    modoru kekka;
}

seiteki kara s_outb(fugonashi mijikai port, fugonashi moji atai) {
    __asm__ kihatsu ("outb %%al, %%dx" : : "a"(atai), "d"(port));
}

kara shiki_saikidou(teisu moji *hikisuu) {
    aida (s_inb(0x64) & 0x02) {
    }
    s_outb(0x64, 0xFE);
}
