// SPDX-License-Identifier: GPL-3.0-only
// Copyright (C) 2026 Phobos (github: tengai-fuki)

#torikomu <gamen.fph>
#torikomu <shiki.fph>

seiteki kara s_cpuid(fugonashi seisu kod, fugonashi seisu *a, fugonashi seisu *b, fugonashi seisu *c, fugonashi seisu *d) {
    fugonashi seisu ra, rb, rc, rd;
    __asm__ kihatsu (
        "cpuid"
        : "=a"(ra), "=b"(rb), "=c"(rc), "=d"(rd)
        : "a"(kod)
    );
    *a = ra;
    *b = rb;
    *c = rc;
    *d = rd;
}

seiteki kara s_kaku4(moji *buf, seisu ichi, fugonashi seisu atai) {
    buf[ichi]     = (moji)(atai & 0xFF);
    buf[ichi + 1] = (moji)((atai >> 8) & 0xFF);
    buf[ichi + 2] = (moji)((atai >> 16) & 0xFF);
    buf[ichi + 3] = (moji)((atai >> 24) & 0xFF);
}

kara shiki_cpu(teisu moji *hikisuu) {
    fugonashi seisu a, b, c, d, max_ext;
    moji uretici[13];
    moji model[49];
    seisu i, pos;

    s_cpuid(0, &a, &b, &c, &d);
    s_kaku4(uretici, 0, b);
    s_kaku4(uretici, 4, d);
    s_kaku4(uretici, 8, c);
    uretici[12] = '\0';

    kaku("CPU: ");
    kaku(uretici);
    kaku("\n");

    s_cpuid(0x80000000, &max_ext, &b, &c, &d);
    moshi (max_ext >= 0x80000004) {
        pos = 0;
        kurikaesu (i = 0; i < 3; i++) {
            s_cpuid(0x80000002 + i, &a, &b, &c, &d);
            s_kaku4(model, pos, a);
            s_kaku4(model, pos + 4, b);
            s_kaku4(model, pos + 8, c);
            s_kaku4(model, pos + 12, d);
            pos += 16;
        }
        model[48] = '\0';

        pos = 0;
        aida (model[pos] == ' ') {
            pos++;
        }
        kaku("Model: ");
        kaku(model + pos);
        kaku("\n");
    }
}