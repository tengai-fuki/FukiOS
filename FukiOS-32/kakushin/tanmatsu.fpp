// SPDX-License-Identifier: GPL-3.0-only
// Copyright (C) 2026 Phobos (github: tengai-fuki)

#torikomu <shiki.fph>
#torikomu <gamen.fph>
#torikomu <kenban.fph>
#torikomu <tanmatsu.fph>

seisu onaji(teisu moji *a, teisu moji *b) {
    seisu i = 0;

    aida (a[i] != '\0' && b[i] != '\0') {
        moshi (a[i] != b[i]) {
            modoru 0;
        }
        i++;
    }

    modoru a[i] == b[i];
}

seisu hajime(teisu moji *bun, teisu moji *mae) {
    seisu i = 0;

    aida (mae[i] != '\0') {
        moshi (bun[i] != mae[i]) {
            modoru 0;
        }
        i++;
    }

    modoru 1;
}

kara meirei_jikkou(teisu moji *bun) {
    moshi (onaji(bun, "kesu")){
        shiki_kesu("");
    } 

    soreigai moshi (onaji(bun, "saikidou")){
        shiki_saikidou("");
    }

    soreigai moshi (onaji(bun, "heisa")){
        shiki_heisa("");
    }

    soreigai moshi (onaji(bun, "cpu")){
        shiki_cpu("");
    }

    soreigai moshi (onaji(bun, "miram")) {
        shiki_miru("");
    }

    soreigai moshi (hajime(bun, "miram ")) {
        shiki_miru(bun + 5);
    }

    soreigai moshi (onaji(bun, "hebi")){
        shiki_hebi("");
    }

    soreigai moshi (onaji(bun, "jikan")){
	hwjikan("");
    }

    soreigai moshi (onaji(bun, "pi")) {
        shiki_pi("");
    } soreigai moshi (hajime(bun, "pi ")) {
        shiki_pi(bun + 3);
    }

    soreigai{
        kaku("fukios:");
        kaku(bun);
        kaku("\n");
    }
}

kara tanmatsu(kara) {
    u8 kod;
    moji harf;
    moji hitomoji[2];
    moji satir[72];
    seisu uzunluk = 0;
    seisu i;

    aida (1) {
        kod = kii_yomu();
        moshi (kod == 0x0E) {
            moshi (uzunluk > 0) {
                uzunluk--;
                kaku_ichi(VGA_TAKASA - 1, 7 + uzunluk, " ", genzai_iro);
                shimeshi((VGA_TAKASA - 1) * VGA_HABA + 7 + uzunluk);
            }
        } 
        soreigai {
            harf = kii_henkan(kod);
            moshi (harf == '\n') {
                satir[uzunluk] = '\0';
                meirei_jikkou(satir);

                kurikaesu (i = 0; i < uzunluk; i++) {
                    kaku_ichi(VGA_TAKASA - 1, 7 + i, " ", genzai_iro);
                }
                uzunluk = 0;
                shimeshi((VGA_TAKASA - 1) * VGA_HABA + 7);
            } 
            soreigai {
                moshi (harf != 0 && uzunluk < 71) {
                    satir[uzunluk] = harf;
                    hitomoji[0] = harf;
                    hitomoji[1] = '\0';
                    kaku_ichi(VGA_TAKASA - 1, 7 + uzunluk, hitomoji, genzai_iro);
                    uzunluk++;
                    shimeshi((VGA_TAKASA - 1) * VGA_HABA + 7 + uzunluk);
                }
            }
        }
    }
}
