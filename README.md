# IŞLE — Türkmenistanyň erkin hünärmenler bazary

**Wersiýa: 0.3 — aýratyn iş kabinetleri**

IŞLE müşderileri we özbaşdak hünärmenleri birleşdirýän türkmen dilindäki web-platformadyr. Sargytlar biržasy bilen taýýar hyzmatlar katalogy bir ýerde işleýär.

## Açmak

- [V0.3 — täze synag görnüşi](https://stoun05.github.io/isle-freelance-tm/v0.3/)
- [V0.3 — aýratyn administrator synagy](https://stoun05.github.io/isle-freelance-tm/v0.3/#admin-demo)
- [V0.2 — öňki React görnüşi](https://stoun05.github.io/isle-freelance-tm/v0.2/)
- [V0.1 — başlangyç HTML görnüşi](https://stoun05.github.io/isle-freelance-tm/)

## Ulanyjylar üçin mümkinçilikler

**Umumy bazar:** baş sahypa, sargytlar, hünärmenler, hyzmatlar katalogy, gözleg, kategoriýa we baha boýunça tertiplemek.

**Müşderi:** aýratyn baş panel, täze sargyt, öz sargytlary, gelen teklipler, hünärmen saýlamak, taýýar hyzmat sargyt etmek, taslamalar, işi kabul etmek we baha bermek, habarlaşmak, profil sazlamalary.

**Freelancer:** aýratyn baş panel, iş gözlemek, teklip ugratmak, öz teklipleriniň ýagdaýy, hyzmat döretmek, öz hyzmatlary, kabul edilen taslamalar, habarlaşmak, profil sazlamalary.

**Administrator:** adaty rol saýlawyndan aýry synag paneli, sargytlary açmak we ýapmak, hünärmenleri katalogdan gizlemek we dikeltmek, hyzmatlary gizlemek we dikeltmek. Hakyky ulgamda administrator hukugy diňe maglumat binýadynyň eýesi tarapyndan berilýär. Şahsy habarlar admin üçin açylmaýar.

Müşderi we freelancer bir hasap bilen iki aýratyn iş görnüşini ulanyp bilýärler. Bu görnüşler iş interfeýsini bölýär; maglumatlara hakyky ygtyýarlyk serwerdäki eýeçilik we RLS düzgünleri arkaly barlanýar.

## Tehnologiýalar

| Bölek | Ulanylýan tehnologiýa |
|---|---|
| Interfeýs | React, TypeScript |
| Dizaýn | Özboluşly responsive CSS, Bento Grid |
| Ýygnamak | Vite |
| Serwer baglanyşygy | Supabase |
| Maglumat binýady | PostgreSQL, RLS |
| Awtomatiki synag | Vitest, Testing Library |
| Synag ýerleşdirişi | GitHub Pages |

## Kompýuterde işletmek

Node.js we npm gurnalan bolmaly.

```bash
git clone -b v0.3 https://github.com/Stoun05/isle-freelance-tm.git
cd isle-freelance-tm
npm ci
npm run dev
npm test
npm run build
```

Terminalda görkezilen salgyny açyň. Supabase sazlanmasa ähli synag maglumatlary diňe brauzeriň LocalStorage ýadynda ýerleşýär. V0.2 maglumatlary üýtgedilmeýär.

## Supabase birikdirmek

1. Täze synag Supabase taslamasyny dörediň.
2. SQL Editor-da `0001_marketplace.sql` we soňra `0002_admin_moderation.sql` migrasiýalaryny tertip boýunça işlediň. Öň ulanylan migrasiýany gaýtadan işletmäň.
3. `.env.example` nusgasyndan `.env.local` dörediň, taslamanyň salgysyny we açyk açaryny ýazyň.
4. E-poçta tassyklamasy üçin rugsat berlen gaýtadan ugrukdyryş salgylaryny sazlaň.
5. Iki aýratyn synag hasaby dörediň we adamyň diňe öz maglumatyny üýtgedip bilýändigini barlaň.
6. Diňe maglumat binýadynyň eýesi tassyklanan administrator ulanyjysynyň UUID belgisi bilen `public.market_admins` tablisasynda ýazgy döredýär. Adaty frontend arkaly administrator hukugyny almak mümkin däl.
7. Admin amallary `moderate_marketplace` funksiýasynda täzeden barlanýar; amallar `moderation_log` tablisasynda ýazylýar.

Gizlin service_role açaryny we maglumat binýadynyň parolyny koda ýa-da GitHub-a ýerleşdirmäň.

## Faýl gurluşy

| Faýl | Mazmuny |
|---|---|
| src/App.tsx | Sahypalar we esasy iş akymlary |
| src/features/workspace.ts | Iş kabinetleri, menýular we interfeýs ygtyýarlyklary |
| src/features/demo.ts | Synag maglumatlaryny ýerli saklamak |
| src/features/seed.json | Başlangyç görkezme maglumatlary |
| src/lib/remote.ts | Supabase maglumat amallary |
| src/components/ui.tsx | Gaýtadan ulanylýan komponentler |
| src/style.css | Ekrana laýyklaşýan dizaýn |
| supabase/migrations | Maglumat binýady we serwer ygtyýarlyklary |
| tests | Awtomatiki synaglar |

## Häzirki çäklendirmeler

- GitHub Pages görnüşi demonstrasion görnüşdir. Hakyky Supabase taslamasy birikdirilmedi; SQL migrasiýalaryny hakyky PostgreSQL serwerinde we birnäçe hasap bilen barlamak gerek.
- Admin synag paneli hemmelere açyk, diňe ýerli maglumatlary üýtgedýär. Hakyky maglumatlaryň goragy däldir. Hakyky ulgamda admin ygtyýary serwerde barlanýar.
- Hünärmeni gizlemek onuň hasabyny bloklamak däl; diňe katalogdan gizlemekdir.
- Hakyky töleg, faýl tabşyrmak, şertnama, dawalary çözmek ulgamy we bildirişler entek goşulmady.
- Önümçilige geçmezden öň serwer ygtyýarlyklary, hasaba alyş, habarlaşma, maglumat goragy we elýeterlilik barlagy hökmany.

Resmi gollanmalar: [React](https://react.dev/), [Vite](https://vite.dev/), [Supabase](https://supabase.com/docs).
