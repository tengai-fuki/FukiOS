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

/*kara kenban(kara) {
    u8 kod;
    moji harf;
    moji hitomoji[2];

    aida (1) {
        kod = kii_yomu();
        moshi (kod == 0x0E) {
            hitomoji_kesu();
        } 

        soreigai {
            harf = kii_henkan(kod);
            moshi (harf != 0) {
                hitomoji[0] = harf;
                hitomoji[1] = '\0';
                kaku(hitomoji);
            }
        }
    }
}*/

kara kenban(kara) {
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
                kaku("fukios> ");
                kaku(satir);
                kaku("\n");

                kurikaesu (i = 0; i < uzunluk; i++) {
                    kaku_ichi(VGA_TAKASA - 1, 7 + i, " ", genzai_iro);
                }
                uzunluk = 0;
                shimeshi((VGA_TAKASA - 1) * VGA_HABA + 7);
            } soreigai {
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