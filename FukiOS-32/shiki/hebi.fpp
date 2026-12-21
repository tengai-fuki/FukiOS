//durust olayim; bunu okumakla ugrsamam bile amk.
//ai falan ama calisiyor lan iste

#torikomu <gamen.fph>
#torikomu <shiki.fph>

#teigi HABA 28
#teigi TAKASA 20
#teigi MAX_LEN 500
#teigi OFF_X 12
#teigi OFF_Y 2

seiteki fugonashi moji g_hx[MAX_LEN];
seiteki fugonashi moji g_hy[MAX_LEN];
seiteki fugonashi seisu g_tane = 0xF1F02026;

seiteki fugonashi moji s_inb(fugonashi mijikai port) {
    fugonashi moji kekka;
    __asm__ kihatsu ("inb %%dx, %%al" : "=a"(kekka) : "d"(port));
    modoru kekka;
}

seiteki kara s_outb(fugonashi mijikai port, fugonashi moji atai) {
    __asm__ kihatsu ("outb %%al, %%dx" : : "a"(atai), "d"(port));
}

seiteki fugonashi seisu s_rdtsc(kara) {
    fugonashi seisu lo, hi;
    __asm__ kihatsu ("rdtsc" : "=a"(lo), "=d"(hi));
    modoru lo ^ hi;
}

seiteki fugonashi seisu s_eflags_oku(kara) {
    fugonashi seisu f;
    __asm__ kihatsu ("pushfl\n\tpopl %0" : "=r"(f));
    modoru f;
}

seiteki fugonashi seisu s_ransu(kara) {
    g_tane = g_tane * 1103515245 + 12345;
    modoru (g_tane >> 16) & 0x7FFF;
}

seiteki kara s_matsu_1ms(kara) {
    fugonashi moji p61 = s_inb(0x61);
    fugonashi seisu guard = 0;

    s_outb(0x61, (fugonashi moji)(p61 & 0xFC));
    s_outb(0x43, 0xB0);
    s_outb(0x42, 0xA9);
    s_outb(0x42, 0x04);
    s_outb(0x61, (fugonashi moji)((p61 & 0xFC) | 0x01));

    aida ((s_inb(0x61) & 0x20) == 0 && guard < 500000) {
        guard++;
    }
    s_outb(0x61, (fugonashi moji)(p61 & 0xFC));
}

seiteki fugonashi moji s_cursor_kakusu(kara) {
    fugonashi moji mae;
    s_outb(0x3D4, 0x0A);
    mae = s_inb(0x3D5);
    s_outb(0x3D4, 0x0A);
    s_outb(0x3D5, (fugonashi moji)(mae | 0x20));
    modoru mae;
}

seiteki kara s_cursor_modosu(fugonashi moji mae) {
    s_outb(0x3D4, 0x0A);
    s_outb(0x3D5, mae);
}

seiteki kara s_koy(seisu gy, seisu kt, fugonashi moji ch, fugonashi moji iro) {
    fugonashi mijikai kihatsu *vram = (fugonashi mijikai kihatsu *)0xB8000;
    vram[gy * 80 + kt] = (fugonashi mijikai)(((fugonashi mijikai)iro << 8) | (fugonashi mijikai)ch);
}

seiteki kara s_gamen_kuriya(kara) {
    fugonashi mijikai kihatsu *vram = (fugonashi mijikai kihatsu *)0xB8000;
    seisu i;
    kurikaesu (i = 0; i < 80 * 25; i++) {
        vram[i] = 0x0720;
    }
}

seiteki kara s_hucre(seisu x, seisu y, fugonashi moji c1, fugonashi moji c2, fugonashi moji iro) {
    seisu gx = OFF_X + x * 2;
    seisu gy = OFF_Y + y;
    s_koy(gy, gx, c1, iro);
    s_koy(gy, gx + 1, c2, iro);
}

seiteki seisu s_vram_bun(seisu gy, seisu kt, teisu moji *s, fugonashi moji iro) {
    seisu i = 0;
    aida (s[i] != '\0') {
        s_koy(gy, kt++, (fugonashi moji)s[i], iro);
        i++;
    }
    modoru kt;
}

seiteki kara s_kazu_moji(seisu atai, moji *out) {
    moji tmp[12];
    seisu n = 0;
    seisu p = 0;
    seisu i;

    moshi (atai == 0) {
        out[0] = '0';
        out[1] = '\0';
        modoru;
    }
    moshi (atai < 0) {
        out[p++] = '-';
        atai = -atai;
    }
    aida (atai > 0) {
        tmp[n++] = (moji)('0' + (atai % 10));
        atai /= 10;
    }
    kurikaesu (i = n - 1; i >= 0; i--) {
        out[p++] = tmp[i];
    }
    out[p] = '\0';
}

seiteki seisu s_vram_kazu(seisu gy, seisu kt, seisu atai, fugonashi moji iro) {
    moji buf[12];
    s_kazu_moji(atai, buf);
    modoru s_vram_bun(gy, kt, buf, iro);
}

seiteki seisu s_key_yomu(seisu *e0) {
    fugonashi moji st = s_inb(0x64);
    fugonashi moji sc;

    moshi (!(st & 0x01)) {
        modoru 0;
    }
    sc = s_inb(0x60);
    moshi (st & 0x20) {
        modoru 0;
    }
    moshi (sc == 0xE0) {
        *e0 = 1;
        modoru 0;
    }
    moshi (*e0) {
        *e0 = 0;
        moshi (sc >= 0x80) {
            modoru 0;
        }
        modoru (seisu)(0x100 | sc);
    }
    moshi (sc >= 0x80) {
        modoru 0;
    }
    modoru (seisu)sc;
}

seiteki kara s_key_flush(kara) {
    aida (s_inb(0x64) & 0x01) {
        s_inb(0x60);
    }
}

seiteki seisu s_atari(seisu len, seisu x, seisu y) {
    seisu i;
    kurikaesu (i = 0; i < len; i++) {
        moshi ((seisu)g_hx[i] == x && (seisu)g_hy[i] == y) {
            modoru 1;
        }
    }
    modoru 0;
}

seiteki kara s_esa_oku(seisu len, seisu *ex, seisu *ey) {
    seisu t, rx, ry;
    kurikaesu (t = 0; t < 1000; t++) {
        rx = 1 + (seisu)(s_ransu() % (HABA - 2));
        ry = 1 + (seisu)(s_ransu() % (TAKASA - 2));
        moshi (!s_atari(len, rx, ry)) {
            *ex = rx;
            *ey = ry;
            modoru;
        }
    }
    kurikaesu (ry = 1; ry < TAKASA - 1; ry++) {
        kurikaesu (rx = 1; rx < HABA - 1; rx++) {
            moshi (!s_atari(len, rx, ry)) {
                *ex = rx;
                *ey = ry;
                modoru;
            }
        }
    }
}

seiteki kara s_kabe_kaku(kara) {
    seisu x, y;
    s_gamen_kuriya();
    kurikaesu (y = 0; y < TAKASA; y++) {
        kurikaesu (x = 0; x < HABA; x++) {
            moshi (y == 0 || y == TAKASA - 1 || x == 0 || x == HABA - 1) {
                s_hucre(x, y, 0xDB, 0xDB, 0x05);
            }
        }
    }
    s_vram_bun(23, 19, "WASD / Yajirushi: Ugoku | Q / ESC: Shuryo", 0x0D);
}

seiteki kara s_header_kaku(seisu tokuten, seisu len) {
    seisu kt;
    kurikaesu (kt = OFF_X; kt < OFF_X + HABA * 2; kt++) {
        s_koy(0, kt, ' ', 0x00);
    }
    kt = s_vram_bun(0, OFF_X, "F++ Hebi | Tokuten: ", 0x0E);
    kt = s_vram_kazu(0, kt, tokuten, 0x0F);
    kt = s_vram_bun(0, kt, " | Nagasa: ", 0x0E);
    s_vram_kazu(0, kt, len, 0x0F);
}

seiteki kara s_ba_kaku(seisu len, seisu esa_x, seisu esa_y) {
    seisu x, y;
    kurikaesu (y = 1; y < TAKASA - 1; y++) {
        kurikaesu (x = 1; x < HABA - 1; x++) {
            moshi (x == (seisu)g_hx[0] && y == (seisu)g_hy[0]) {
                s_hucre(x, y, 0xDB, 0xDB, 0x0A);
            } soreigai moshi (x == esa_x && y == esa_y) {
                s_hucre(x, y, 0xDB, 0xDB, 0x0C);
            } soreigai moshi (s_atari(len, x, y)) {
                s_hucre(x, y, 0xDB, 0xDB, 0x02);
            } soreigai {
                s_hucre(x, y, ' ', ' ', 0x00);
            }
        }
    }
}

seiteki kara s_owari_hako(seisu tokuten, seisu win) {
    seisu bx = OFF_X + 9;
    seisu i, kt;
    s_vram_bun(10, bx, "+------------------------------------+", 0x0D);
    kurikaesu (i = 1; i <= 36; i++) {
        s_koy(11, bx + i, ' ', 0x00);
        s_koy(12, bx + i, ' ', 0x00);
    }
    s_koy(11, bx, '|', 0x0D);
    s_koy(11, bx + 37, '|', 0x0D);
    s_koy(12, bx, '|', 0x0D);
    s_koy(12, bx + 37, '|', 0x0D);
    s_vram_bun(13, bx, "+------------------------------------+", 0x0D);

    moshi (win) {
        kt = s_vram_bun(11, bx + 2, "KANZEN KURIYA! Tokuten: ", 0x0A);
    } soreigai {
        kt = s_vram_bun(11, bx + 2, "Gemu Oba!  Tokuten: ", 0x0C);
    }
    s_vram_kazu(11, kt, tokuten, 0x0F);
    s_vram_bun(12, bx + 2, "[R/Enter]: Replay  [Q/ESC]: Shuryo", 0x0E);
}

kara shiki_hebi(teisu moji *hikisuu) {
    seisu warikomi_ari = (s_eflags_oku() & 0x200) != 0;
    fugonashi moji old_cursor;
    seisu replay = 1;
    seisu tokuten = 0;
    moji score_buf[12];

    (kara)hikisuu;
    __asm__ kihatsu ("cli");
    old_cursor = s_cursor_kakusu();
    g_tane = s_rdtsc() ^ 0xF1F02026;
    s_key_flush();

    aida (replay) {
        seisu len = 4;
        seisu dir = 1;
        seisu next_dir = 1;
        seisu esa_x = 18;
        seisu esa_y = 10;
        seisu e0 = 0;
        seisu owari = 0;
        seisu win = 0;
        seisu i, t, key, delay_ms, nx, ny, tabeta;

        tokuten = 0;
        kurikaesu (i = 0; i < len; i++) {
            g_hx[i] = (fugonashi moji)(10 - i);
            g_hy[i] = 10;
        }
        s_esa_oku(len, &esa_x, &esa_y);
        s_kabe_kaku();
        s_header_kaku(tokuten, len);
        s_ba_kaku(len, esa_x, esa_y);

        aida (!owari) {
            delay_ms = 105 - (tokuten * 35) / 100;
            moshi (delay_ms < 40) {
                delay_ms = 40;
            }

            next_dir = dir;
            kurikaesu (t = 0; t < delay_ms; t++) {
                key = s_key_yomu(&e0);
                moshi (key == 0x11 || key == 0x148) {
                    moshi (dir != 2) { next_dir = 0; }
                } soreigai moshi (key == 0x20 || key == 0x14D) {
                    moshi (dir != 3) { next_dir = 1; }
                } soreigai moshi (key == 0x1F || key == 0x150) {
                    moshi (dir != 0) { next_dir = 2; }
                } soreigai moshi (key == 0x1E || key == 0x14B) {
                    moshi (dir != 1) { next_dir = 3; }
                } soreigai moshi (key == 0x10 || key == 0x01) {
                    owari = 1;
                    nukeru;
                }
                s_matsu_1ms();
            }
            moshi (owari) {
                nukeru;
            }
            dir = next_dir;

            nx = (seisu)g_hx[0];
            ny = (seisu)g_hy[0];
            moshi (dir == 0) {
                ny--;
            } soreigai moshi (dir == 1) {
                nx++;
            } soreigai moshi (dir == 2) {
                ny++;
            } soreigai {
                nx--;
            }

            moshi (nx <= 0 || nx >= HABA - 1 || ny <= 0 || ny >= TAKASA - 1 || s_atari(len - 1, nx, ny)) {
                nukeru;
            }

            tabeta = (nx == esa_x && ny == esa_y);
            moshi (tabeta && len < MAX_LEN) {
                len++;
                tokuten += 10;
                g_tane ^= s_rdtsc();
            }

            kurikaesu (i = len - 1; i > 0; i--) {
                g_hx[i] = g_hx[i - 1];
                g_hy[i] = g_hy[i - 1];
            }
            g_hx[0] = (fugonashi moji)nx;
            g_hy[0] = (fugonashi moji)ny;

            moshi (tabeta) {
                moshi (len >= (HABA - 2) * (TAKASA - 2)) {
                    win = 1;
                    s_header_kaku(tokuten, len);
                    s_ba_kaku(len, -1, -1);
                    nukeru;
                }
                s_esa_oku(len, &esa_x, &esa_y);
            }

            s_header_kaku(tokuten, len);
            s_ba_kaku(len, esa_x, esa_y);
        }

        moshi (owari) {
            replay = 0;
            nukeru;
        }

        s_owari_hako(tokuten, win);
        s_key_flush();
        kurikaesu (t = 0; t < 250; t++) {
            s_matsu_1ms();
        }
        s_key_flush();
        e0 = 0;

        aida (1) {
            key = s_key_yomu(&e0);
            moshi (key == 0x13 || key == 0x1C) {
                replay = 1;
                nukeru;
            } soreigai moshi (key == 0x10 || key == 0x01) {
                replay = 0;
                nukeru;
            }
            s_matsu_1ms();
        }
    }

    s_cursor_modosu(old_cursor);
    moshi (warikomi_ari) {
        __asm__ kihatsu ("sti");
    }
    shiki_kesu("");
    s_kazu_moji(tokuten, score_buf);
    kaku("F++ Hebi Saishu Tokuten: ");
    kaku(score_buf);
    kaku("\n");
}
