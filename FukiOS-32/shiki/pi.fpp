//evet, git gide ai slop'a kaydiginin farkindayim ama hizli ilerlemek istiyorum.
//gercekten calisir bir seyler gormek istiyorum.
//gercekten, kafam bu koca kodlari su anda kaldiramiyor. /21 aralik 2026

#torikomu <gamen.fph>
#torikomu <shiki.fph>

#teigi MAX_KETA 1200
#teigi MAX_LIMBS 306

seiteki fugonashi mijikai g_pi[MAX_LIMBS];
seiteki fugonashi mijikai g_term[MAX_LIMBS];
seiteki fugonashi mijikai g_quot[MAX_LIMBS];

seiteki kara s_div_small(fugonashi mijikai *a, seisu d, seisu limbs) {
    seisu rem = 0;
    seisu i;

    kurikaesu (i = 0; i < limbs; i++) {
        seisu cur = rem * 10000 + (seisu)a[i];
        a[i] = (fugonashi mijikai)(cur / d);
        rem = cur % d;
    }
}

seiteki seisu s_div_to(fugonashi mijikai *src, fugonashi mijikai *dst, seisu d, seisu limbs) {
    seisu rem = 0;
    seisu nonzero = 0;
    seisu i;

    kurikaesu (i = 0; i < limbs; i++) {
        seisu cur = rem * 10000 + (seisu)src[i];
        seisu q = cur / d;
        dst[i] = (fugonashi mijikai)q;
        rem = cur % d;
        moshi (q != 0) {
            nonzero = 1;
        }
    }
    modoru nonzero;
}

seiteki kara s_add_to(fugonashi mijikai *pi, fugonashi mijikai *q, seisu limbs) {
    seisu carry = 0;
    seisu i;

    kurikaesu (i = limbs - 1; i >= 0; i--) {
        seisu s = (seisu)pi[i] + (seisu)q[i] + carry;
        moshi (s >= 10000) {
            pi[i] = (fugonashi mijikai)(s - 10000);
            carry = 1;
        } soreigai {
            pi[i] = (fugonashi mijikai)s;
            carry = 0;
        }
    }
}

seiteki kara s_sub_from(fugonashi mijikai *pi, fugonashi mijikai *q, seisu limbs) {
    seisu borrow = 0;
    seisu i;

    kurikaesu (i = limbs - 1; i >= 0; i--) {
        seisu s = (seisu)pi[i] - (seisu)q[i] - borrow;
        moshi (s < 0) {
            pi[i] = (fugonashi mijikai)(s + 10000);
            borrow = 1;
        } soreigai {
            pi[i] = (fugonashi mijikai)s;
            borrow = 0;
        }
    }
}

seiteki kara s_atan_keisan(seisu mult, seisu x, seisu x2, seisu sign, seisu limbs) {
    seisu i, k, ok;

    kurikaesu (i = 0; i < limbs; i++) {
        g_term[i] = 0;
    }
    g_term[0] = (fugonashi mijikai)mult;
    s_div_small(g_term, x, limbs);

    k = 1;
    aida (1) {
        ok = s_div_to(g_term, g_quot, k, limbs);
        moshi (!ok) {
            nukeru;
        }
        moshi (sign > 0) {
            s_add_to(g_pi, g_quot, limbs);
        } soreigai {
            s_sub_from(g_pi, g_quot, limbs);
        }
        sign = -sign;
        k += 2;
        s_div_small(g_term, x2, limbs);
    }
}

seiteki seisu s_keta_oku(teisu moji *s) {
    seisu atai = 0;
    seisu i = 0;

    aida (s[i] == ' ') {
        i++;
    }
    moshi (s[i] < '0' || s[i] > '9') {
        modoru -1;
    }
    aida (s[i] >= '0' && s[i] <= '9') {
        atai = atai * 10 + (seisu)(s[i] - '0');
        moshi (atai > MAX_KETA) {
            modoru MAX_KETA + 1;
        }
        i++;
    }
    aida (s[i] == ' ') {
        i++;
    }
    moshi (s[i] != '\0') {
        modoru -1;
    }
    modoru atai;
}

seiteki kara s_kazu_kaku(seisu atai) {
    moji tmp[12];
    moji out[12];
    seisu n = 0;
    seisu i;

    moshi (atai == 0) {
        kaku("0");
        modoru;
    }
    aida (atai > 0) {
        tmp[n++] = (moji)('0' + (atai % 10));
        atai /= 10;
    }
    kurikaesu (i = 0; i < n; i++) {
        out[i] = tmp[n - 1 - i];
    }
    out[n] = '\0';
    kaku(out);
}

seiteki kara s_chunk_kaku(moji *buf, seisu *pos, moji ch) {
    buf[*pos] = ch;
    (*pos)++;
    moshi (*pos >= 64) {
        buf[*pos] = '\0';
        kaku(buf);
        *pos = 0;
    }
}

kara shiki_pi(teisu moji *hikisuu) {
    seisu keta, limbs, i, printed, pos, v, rem_d;
    moji buf[68];

    pos = 0;
    aida (hikisuu[pos] == ' ') {
        pos++;
    }
    moshi (hikisuu[pos] == '\0') {
        kaku("Kullanim: pi <keta> (1 - 1200)\n");
        kaku("Ornek: pi 100 / pi 1000\n");
        modoru;
    }

    keta = s_keta_oku(hikisuu + pos);
    moshi (keta < 1 || keta > MAX_KETA) {
        kaku("Era: 1 - 1200 arasi bir sayi gir.\n");
        modoru;
    }

    limbs = (keta / 4) + 6;
    kurikaesu (i = 0; i < limbs; i++) {
        g_pi[i] = 0;
        g_term[i] = 0;
        g_quot[i] = 0;
    }

    s_atan_keisan(16, 5, 25, 1, limbs);
    s_atan_keisan(4, 239, 57121, -1, limbs);

    kaku("Pi [");
    s_kazu_kaku(keta);
    kaku(" keta] =\n");
    s_kazu_kaku((seisu)g_pi[0]);
    kaku(".");

    printed = 0;
    pos = 0;
    kurikaesu (i = 1; i < limbs && printed < keta; i++) {
        v = (seisu)g_pi[i];
        rem_d = keta - printed;
        moshi (rem_d >= 1) {
            s_chunk_kaku(buf, &pos, (moji)('0' + ((v / 1000) % 10)));
            printed++;
        }
        moshi (rem_d >= 2) {
            s_chunk_kaku(buf, &pos, (moji)('0' + ((v / 100) % 10)));
            printed++;
        }
        moshi (rem_d >= 3) {
            s_chunk_kaku(buf, &pos, (moji)('0' + ((v / 10) % 10)));
            printed++;
        }
        moshi (rem_d >= 4) {
            s_chunk_kaku(buf, &pos, (moji)('0' + (v % 10)));
            printed++;
        }
    }
    moshi (pos > 0) {
        buf[pos] = '\0';
        kaku(buf);
    }
    kaku("\n");
}
