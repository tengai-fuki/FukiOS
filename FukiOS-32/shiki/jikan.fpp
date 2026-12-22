#torikomu <shiki.fph>
#torikomu <gamen.fph>

seiteki fugonashi moji jikan_yomu(fugonashi mijikai asdf){
    fugonashi moji kekka;
    __asm__ kihatsu ("inb %%dx, %%al" : "=a" (kekka) : "d" (asdf));
    modoru kekka;
}

seiteki kara jikan_ireru(fugonashi mijikai df, fugonashi moji as){
    __asm__ kihatsu("outb %%al, %%dx" : : "a"(as), "d"(df));
}

seiteki fugonashi moji cmos_yomu(fugonashi moji reg){
    jikan_ireru(0x70, reg & 0x7F);
    modoru jikan_yomu(0x71);
}

seiteki kara a_bcd(fugonashi moji bangou){
    moji bun[3];
    bun[0] = '0'+bangou / 10;
    bun[1] = '0'+bangou % 10;
    bun[2] = '\0';
    kaku(bun);
}

seiteki fugonashi moji a_bcd_fg(fugonashi moji valve){
    modoru (valve >> 4) * 10 + (valve & 0x0F);
}

kara hwjikan(teisu moji *hikisuu){
    (kara)hikisuu;
    fugonashi moji jikan = cmos_yomu(0x04);
    fugonashi moji bun = cmos_yomu(0x02);
    fugonashi moji byou = cmos_yomu(0x00);

    fugonashi moji statu = cmos_yomu(0x0B);
        moshi((statu & 0x04) == 0){

        jikan = a_bcd_fg(jikan);
        bun = a_bcd_fg(bun);
        byou= a_bcd_fg(byou);
	
	kaku("jikan wa ");
	a_bcd(jikan);
	kaku(":");
	a_bcd(bun);
        kaku(":");
        a_bcd(byou);
        kaku("\n");
    }
}

kara jikan_moji(moji *buf){
    fugonashi moji jikan = cmos_yomu(0x04);
    fugonashi moji bun = cmos_yomu(0x02);
    fugonashi moji byou = cmos_yomu(0x00);

    fugonashi moji statu = cmos_yomu(0x0B);
        moshi((statu & 0x04) == 0){

            jikan = a_bcd_fg(jikan);
            bun = a_bcd_fg(bun);
            byou= a_bcd_fg(byou);
        }

        buf[0] = '0' + jikan / 10;
        buf[1] = '0' + jikan % 10;
        buf[2] = ':';
        buf[3] = '0' + bun / 10;
        buf[4] = '0' + bun % 10;
        buf[5] = ':';
        buf[6] = '0' + byou / 10;
        buf[7] = '0' + byou % 10;
        buf[8] = '\0';   
}
