#ifndef NAMES_TRANSLATIONS_H
#define NAMES_TRANSLATIONS_H

#include "names_ar.h"

#ifdef __cplusplus
extern "C" {
#endif

struct name_translation {
    const char *source_name;
    const char *latin_atbash;
    const char *dog_rgb;
    const char *reversed_name;
    const char *reverse_binary_key_hex;
    const char *reverse_xor_hex;
    int heat_temperature_identity;
};

static const struct name_translation name_translations[] = {
    {"Barack Obama", "Yzizxp Lyznz", "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)", "amabO kcaraB", "65706172", "27111313061b413d07110c13", 0},
    {"Jeff Bezos", "Qvuu Yvalh", "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)", "sozeB ffeJ", "65706172", "2f150714453204080a03", 0},
    {"Elon Musk", "Volm Nfhp", "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)", "ksuM nolE", "65706172", "201c0e1c453d14010e", 0},
    {"Jessica Watkins", "Qvhhrxz Dzgprmh", "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)", "sniktaW acisseJ", "65706172", "2f1512010c130052321115190c1e12", 0},
    {"Luke Delaney", "Ofpv Wvozmvb", "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)", "yenaleD ekuL", "65706172", "29050a174534041e041e040b", 0},
    {"Joshua Kutryk", "Qlhsfz Pfgibp", "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)", "kyrtuK auhsoJ", "65706172", "2f1f121a101141391004130b0e", 0},
    {"Sergey Teteryatnikov", "Hvitvb Gvgvibzgmrplz", "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)", "vokintayreteT yegreS", "65706172", "3615131500094126000404001c11151c0c1b0e04", 0},
    {"Jessica Meir", "Qvhhrxz Nvri", "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)", "rieM acisseJ", "65706172", "2f1512010c13005228150800", 0},
    {"Jack Hathaway", "Qzxp Szgszdzb", "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)", "yawahtaH kcaJ", "65706172", "2f110219453800060d1116131c", 0},
    {"Sophie Adenot", "Hlksrv Zwvmlg", "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)", "tonedA eihpoS", "65706172", "361f111a0c15413301150f1d11", 0},
    {"Andrey Fedyaev", "Zmwivb Uvwbzvz", "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)", "veaydeF yerdnA", "65706172", "241e050000094134001418130006", 0},
    {"Kayla Barron", "Pzboz Yziilm", "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)", "norraB alyaK", "65706172", "2e11181e0450231317020e1c", 0},
    {"Chris Birch", "Xsirh Yrixs", "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)", "hcriB sirhC", "65706172", "2618131b1650231b171309", 0},
    {"Makoto Suwa", "Nzplgl Hfdz", "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)", "awuS otokaM", "65706172", "28110a1d111f4121100700", 0},
    {"Arutyun Kiviryan", "Zifgbfm Przribzm", "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)", "nayriviK nuyturA", "65706172", "240214061c050f522e19171b1709001c", 0},
    {"Jesus Christ", "Qvhfh Xsirhg", "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)", "tsirhC suseJ", "65706172", "2f1512071650221a17191206", 0},
};

#define NAME_TRANSLATION_COUNT 16

#ifdef __cplusplus
}
#endif

#endif
