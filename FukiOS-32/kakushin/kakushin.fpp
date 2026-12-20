#torikomu <gamen.fph>
#torikomu <kenban.fph>

kara deli() {
    seisu i;
    seisu x;

    gamen_kesu();
    mado(0, 0, VGA_HABA, 0x70);

    kurikaesu (i = 0; i < 999; i++) {
        kaku("AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\n");
    }

    kaku("fuki-sama, aishite kudasai.\n");
    kaku("fuki-sama, atashi wa hitori de...\n");
    kaku("fuki-sama, watashi ni nokosanakute kudasai\n");

    kurikaesu(x = 0; x < 5; x++){
        kaku("itameru! itameru! itameru!\n");
    }
}

kara shukansuu() {
    gamen_kesu();
    kaku("Kagayaku Yoru e Yokosou!!\n");
    kaku("jojo! ore no saigo no hamon da ze, uketotte kure\n");
    kenban();
}