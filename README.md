# IŞLE — Türkmenistanyň freelance hyzmatlar bazary

**Wersiýa: 0.1 (synag prototipi)**

IŞLE — sargytçylary we işi ýerine ýetirýän özbaşdak hünärmenleri birleşdirýän türkmen dilindäki sanly platforma. Bu wersiýa sargyt, taýýar hyzmat we hünärmen saýlamak modellerini birleşdirýär.

## Esasy mümkinçilikler

- Baş sahypa we kategoriýalar boýunça gözleg.
- Sargyt ýerleşdirmek, býujet we möhlet kesgitlemek.
- Sargytlara teklip bermek, teklipleri deňeşdirmek we ýerine ýetirijini saýlamak.
- Taýýar hyzmatlaryň katalogy, hünärmenleriň profilleri.
- Müşderi we özbaşdak hünärmen üçin aýratyn kabinetler.
- Synag habarlaşmasy, işi kabul etmek we baha bermek.
- Administrator paneli: sargytlary ýapmak, hünärmenleri çäklendirmek we hyzmatlary aýyrmak.
- Telefon, planşet we kompýuter ekranlaryna uýgunlaşýan dizaýn.

## Faýllaryň gurluşy

| Faýl | Mazmuny |
|---|---|
| `index.html` | Programma sahypasynyň esasy gurluşy |
| `style.css` | Dizaýn, ýerleşiş we ekrana uýgunlaşma |
| `app.js` | Iş logikasy, synag maglumatlary we ulanyjy amallary |
| `README.md` | Taslamany işletmek boýunça gollanma |

## Kompýuterde işletmek

1. Repozitoriýanyň nusgasyny göçüriň.
2. `index.html` faýlyny brauzerde açyň.
3. Ýa-da Python gurnalan bolsa, taslamanyň bukjasynda şu buýrugy işlediň:

```bash
python -m http.server 8000
```

4. Brauzerde `http://localhost:8000` salgysyny açyň.

Taslama üçin goşmaça paketleri gurnamak zerur däl. HTML, CSS we JavaScript ulanylýar.

## Synagdan geçirmek

1. Müşderi roluny saýlaň we täze sargyt ýerleşdiriň.
2. Özbaşdak hünärmen roluna geçiň we açyk sargytlaryň birine teklip beriň.
3. Müşderi kabinetindäki öňünden taýýarlanan sargydyň tekliplerinden birini saýlaň.
4. Işi kabul ediň we baha beriň.
5. Hyzmatlar katalogyndan hyzmat sargyt ediň.
6. Habarlaşma bölüminde synag habaryny ýazyň.
7. Administrator panelinde sargytlaryň we hünärmenleriň ýagdaýyny üýtgediň.

## Çäklendirmeler

- Maglumatlar diňe häzirki brauzeriň ýerli ýadynda (`localStorage`) saklanýar.
- Ulanyjylar, rollar, reýtingler we başlangyç sargytlar demonstrasion maksat üçin ulanylýar.
- Hakyky registrasiýa, merkezi maglumat binýady we dürli enjamlaryň arasynda habarlaşma bu wersiýada ýok.
- Hakyky töleg, bank integrasiýasy we goragly geleşik ulgamy goşulmady.
- Administrator roly synag üçin açyk; önümçilik howpsuzlygy hökmünde ulanmaly däl.
- Başlangyç maglumatlary gaýtarmak üçin menýudaky «Synag maglumatlaryny täzele» düwmesini ulanyň. Şol brauzerde goşulan synag maglumatlary aýrylar.

## Geljekki ösüş

- Ulanyjylaryň hakyky hasaba alnyşy we ygtybarly şahsyýet barlagy.
- Serwer, merkezi maglumat binýady we ygtyýarlyk dolandyryşy.
- Hakyky wagtlaýyn habarlaşma we faýl alyşmak.
- Hukuk we bank talaplary barlanandan soň töleg ulgamynyň integrasiýasy.

Bu wersiýa işewürlik konsepsiýasyny synagdan geçirmek üçin niýetlenendir.

## Bölümler boýunça funksiýalar

| Bölüm | Ýerine ýetirilýän amallar |
|---|---|
| Baş sahypa | Açyk sargytlaryň we hünärmenleriň sany; kategoriýalar; täze sargytlar; hyzmatlar we hünärmenler. |
| Sargytlar | Kategoriýa, söz we baha boýunça gözleg; sargydyň jikme-jiklikleri; täze sargyt ýerleşdirmek. |
| Hyzmatlar katalogy | Taýýar hyzmatlaryň bahasy, möhleti we düşündirişi; hyzmaty saýlamak we sargyt döretmek. |
| Hünärmenler | Hünärmeniň profili, ýerleşýän şäheri, başarnyklary, sagatlyk bahasy, synag reýtingi we hyzmatlary. |
| Müşderi kabineti | Öz sargytlaryna seretmek; teklipleri deňeşdirmek; ýerine ýetirijini saýlamak; sargydy ýapmak; işi kabul etmek we synag bahasyny bermek. |
| Özbaşdak hünärmen kabineti | Berlen teklipleri görmek; täze sargytlara teklip ugratmak; öz hyzmatyny kataloga goşmak; profil sazlamalary. |
| Habarlaşma | Hünärmen saýlamak we ýerli synag habarlaryny ýazmak. |
| Administrator paneli | Sargytlary görmek, ýapmak we gaýtadan açmak; hünärmenleri çäklendirmek ýa-da dikeltmek; hyzmaty katalogdan aýyrmak. |

## Sargydyň ýagdaýlary

- **Açyk:** täze teklipler kabul edilýär.
- **Işlenilýär:** ýerine ýetiriji saýlandy ýa-da taýýar hyzmat sargyt edildi.
- **Tamamlandy:** müşderi işi kabul etdi.
- **Ýapyldy:** sargyt işjeň däl.

## Tehniki gurluş

Programma `HTML`, `CSS` we `JavaScript` bilen ýazylan. Maglumatlar brauzeriň `localStorage` ýadynda saklanýar. Prototipi statik web hostingde ýerleşdirip bolýar; serwer ýa-da maglumat binýady talap etmeýär.

## Saýtyň synag salgysy

[IŞLE — synag saýty](https://isle-freelance-tm.shagulay58.chatgpt.site)


## V0.3 — aýratyn iş kabinetleri

- [Täze synag görnüşi](https://stoun05.github.io/isle-freelance-tm/v0.3/)
- [Aýratyn admin synagy](https://stoun05.github.io/isle-freelance-tm/v0.3/#admin-demo)
- [Çeşme kody we türkmençe düşündiriş](https://github.com/Stoun05/isle-freelance-tm/tree/v0.3)

Müşderi we freelancer kabinetleri aýratyn menýulara bölündi. Admin paneli adaty rol saýlawyndan aýryldy. Sargytlar, teklipler, hyzmatlar, habarlaşma we moderasiýa synag maglumatlary bilen işleýär. Hakyky Supabase birikmesi we töleg entek işjeň däl. Öňki görnüşler saklandy.
