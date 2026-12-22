// SPDX-License-Identifier: GPL-3.0-only
// Copyright (C) 2026 Phobos (github: tengai-fuki)

#torikomu <gamen.fph>
#torikomu <shiki.fph>

seisu gyou = 0;
seisu retsu = 0;
seisu joubu_obi = 1; 

kara dasu(u16 kuchi, u8 atai){
    __asm__ kihatsu ("outb %%al, %%dx" : : "a"(atai), "d"(kuchi));
}

u8 ireru(u16 kuchi) {
    u8 atai;
    __asm__ kihatsu ("inb %%dx, %%al" : "=a"(atai) : "d"(kuchi));
    modoru atai;
}

kara shimeshi(seisu masu){
    dasu(0x3D4, 0x0F);
    dasu(0x3D5, (u8)(masu & 0xFF));
    dasu(0x3D4, 0x0E);
    dasu(0x3D5, (u8)((masu >> 8) & 0xFF));
}

kara gamen_kesu(kara) {
    u16 kuuhaku = ((u16)genzai_iro << 8) | ' ';
    seisu i;

    kurikaesu (i = joubu_obi * VGA_HABA; i < VGA_HABA * VGA_TAKASA; i++) {
        VGA[i] = kuuhaku;
    }

    obi_egaku();

    kaku_ichi(VGA_TAKASA - 1, 0, "fukios>", genzai_iro);

    gyou = joubu_obi; //idk how is working but its working. so, dinna touch it.
    retsu = 0;
    shimeshi(24 * VGA_HABA + 7);
}

kara gamen_okuru(kara) {
    u16 kuuhaku = ((u16)genzai_iro << 8) | ' ';
    seisu i;

    kurikaesu (i = joubu_obi * VGA_HABA; i < (VGA_TAKASA - 2) * VGA_HABA; i++) {
        VGA[i] = VGA[i + VGA_HABA];
    }

    kurikaesu (i = (VGA_TAKASA - 2) * VGA_HABA; i < (VGA_TAKASA - 1) * VGA_HABA; i++) {
        VGA[i] = kuuhaku;
    }

    gyou = VGA_TAKASA - 2;
}

kara kaku(teisu moji *bun) {
    seisu i = 0;

    aida (bun[i] != '\0') {
        moshi (gyou >= VGA_TAKASA - 1) {
            gamen_okuru();
        }

        moshi (bun[i] == '\n') {
            retsu = 0;
            gyou++;
        }

        soreigai {
            VGA[gyou * VGA_HABA + retsu] = ((u16)genzai_iro << 8) | (u8)bun[i];
            retsu++;

            moshi(retsu >= VGA_HABA) {
                retsu = 0;
                gyou++;
            }
        }
        i++;
    }
}

kara kaku_ichi(seisu gyou, seisu retsu, teisu moji *bun, u8 iro) {
    seisu i = 0;

    aida (bun[i] != '\0') {
        VGA[gyou * VGA_HABA + retsu + i] = ((u16)iro << 8) | (u8)bun[i];
        i++;
    }
}

kara mado(seisu gyou, seisu retsu, seisu haba, u8 iro){
    u16 kuuhaku = ((u16)iro << 8) | ' ';
    seisu x;

    kurikaesu (x = 0; x < haba; x++) {
        VGA[gyou * VGA_HABA + retsu + x] = kuuhaku;
    }
}

kara hitomoji_kesu(kara) {
    moshi (retsu > 0) {
        moshi (gyou >= joubu_obi) {
            retsu--;
            VGA[gyou * VGA_HABA + retsu] = ((u16)genzai_iro << 8) | ' ';
            shimeshi(gyou * VGA_HABA + retsu);
        }
    } soreigai {
        moshi (gyou > joubu_obi) {
            gyou--;
            retsu = VGA_HABA - 1;
            VGA[gyou * VGA_HABA + retsu] = ((u16)genzai_iro << 8) | ' ';
            shimeshi(gyou * VGA_HABA + retsu);
        }
    }
}

kara obi_egaku(kara){
    moshi(joubu_obi != 1)
    modoru;

    seisu i;
    seisu s;

    /*kurikaesu (i = 0; i < VGA_HABA; i += 2) {
        mado(0, i, 1, 0xD0);
    }

    kurikaesu (s = 79; s >= 0; s -= 2) {
        mado(0, i, 1, 0x07); //this is top bar. even c is japanese, why am i speaking enlgish? dinna question me
    }*/

    mado(0, 0, VGA_HABA, 0xD0);
    kaku_ichi(0, 1, "FukiOS-32", 0x50);
    moji jikan[9];
    jikan_moji(jikan);
    kaku_ichi(0, VGA_HABA - 9, jikan, 0x50);    
}