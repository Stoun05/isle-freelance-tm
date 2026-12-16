# IŞLE — Türkmenistanyň freelance hyzmatlar bazary

**Wersiýa: 0.2 (işläp düzülýän wersiýa, `v0.2` şahasy)**

IŞLE müşderileri we özbaşdak hünärmenleri birleşdirýän türkmen dilindäki marketplace platformasydyr. Öňki HTML prototipiniň ýaşyl Bento Grid dizaýny saklandy, interfeýs React komponentlerine geçirildi. `main` şahasynda V0.1 öňküsi ýaly işleýär.

## Tehnologiýalar

| Bölek | Tehnologiýa | Maksady |
|---|---|---|
| Interfeýs | React + TypeScript | Komponentler, ýagdaý dolandyryşy, görnüş barlagy |
| Build | Vite | Ösüş serweri we önümçilik build-i |
| Dizaýn | Özboluşly CSS | V0.1 bilen laýyk, responsive Bento Grid |
| Backend | Supabase | Registrasiýa, API, Realtime |
| Maglumat binýady | PostgreSQL | Baglanyşykly maglumatlar we RLS |
| Synag | Vitest + Testing Library | Ulanyjy amallaryny barlamak |

## Häzirki mümkinçilikler

- Baş sahypa, sargytlar, kategoriýalar, gözleg we baha boýunça tertiplemek.
- Sargyt ýerleşdirmek; teklip bermek, teklip saýlamak, işi kabul etmek we baha.
- Hyzmat katalogy, hyzmat goşmak we taýýar hyzmaty sargyt etmek.
- Hünärmenleriň profilleri, müşderi we freelancer kabinetleri.
- Habarlaşma; synag görnüşinde habarlaryň ýerli saklanyşy.
- Synag admin paneli: sargytlary açmak/ýapmak, hünärmenleri çäklendirmek, hyzmatlary aýyrmak.
- Supabase açarlary sazlananda: e-poçta arkaly registrasiýa we giriş, merkezi maglumatlar, habarlaryň Realtime täzelenişi.
- Supabase üçin başlangyç SQL migrasiýa, maglumat goragy we serwerdäki atomar amallar.

## Kompýuterde işletmek

Node.js bilen npm gurnalan bolmaly.

```bash
git clone -b v0.2 https://github.com/Stoun05/isle-freelance-tm.git
cd isle-freelance-tm
npm ci
npm run dev
```

Terminalda görkezilen ýerli salgyny açyň. Supabase sazlanmasa, programma özbaşdak synag görnüşinde işleýär.

```bash
npm test
npm run build
npm run preview
```

## Hakyky backend-e geçirmek

1. Täze **Supabase** taslamasyny dörediň. Öňden ulanylýan önümçilik maglumat binýadynda migrasiýany göni işletmäň.
2. SQL Editor-da `supabase/migrations/0001_marketplace.sql` mazmunyny işlediň.
3. `.env.example` nusgasyndan `.env.local` faýlyny dörediň.
4. Supabase taslamaňyzyň salgysyny we açyk publishable (ýa-da anon) açaryny degişli setirlere ýazyň.
5. Email tassyklamasynyň Redirect URL sazlamalaryna synag we önümçilik salgylaryny goşuň.
6. Programmaňy täzeden işlediň; azyndan iki dürli synag hasaby bilen registrasiýa, sargyt, teklip, saýlama we habarlaşma amallaryny barlaň.

**Gizlin service_role açaryny, maglumat binýadynyň parolyny ýa-da gizlin açarlary frontend-e ýa-da GitHub-a ýazmaň.**

## Kod gurluşy

| Papka/faýl | Mazmuny |
|---|---|
| src/App.tsx | React sahypalary, iş akymlary we ýagdaý dolandyryşy |
| src/components/ui.tsx | Düwmeler, modal penjireler, başlyklar |
| src/features/demo.ts | Synag maglumatlary we ýerli iş logikasy |
| src/features/seed.json | Başlangyç görkezme maglumatlary |
| src/types/index.ts | TypeScript maglumat görnüşleri |
| src/lib/supabase.ts | Supabase müşderi birikmesi |
| src/lib/remote.ts | API amallary we maglumatlary okamak |
| src/style.css | Responsive Bento Grid dizaýny |
| supabase/migrations | PostgreSQL gurluşy we RLS düzgünleri |
| tests | Awtomatiki interfeýs synaglary |
| vite.config.ts | GitHub Pages üçin build sazlamasy |

## Maglumat binýady

`profiles`, `jobs`, `proposals`, `services`, `messages`, `reviews` tablisalary ulanylýar. Sargyt saýlamak, hyzmat sargyt etmek we işi tamamlamak SQL funksiýalarynda ýerine ýetirilýär. Şahsy habarlar diňe ugradyjy we kabul ediji üçin elýeterlidir.

## Ýerleşdirmek

Vite-de `base` parametri `/isle-freelance-tm/` görnüşinde sazlandy. GitHub Pages üçin `npm run build` netijesindäki `dist` papkasyny ýerleşdirmek gerek. Häzirki `main` şahasy we işleýän V0.1 saýty üýtgedilmedi. V0.2 aýratyn synagdan geçensoň GitHub Pages build çeşmesini üýtgetmek mümkin.

## Çäklendirmeler

- Supabase taslamasy heniz birikdirilmedi, SQL migrasiýanyň hakyky serwerdäki işleýşi entek barlanmady.
- Hakyky admin ygtyýarlyklary, faýl ýüklemek, töleg integrasiýasy, bildirişler, spamdan gorag we reýting jemlemesi indiki tapgyr üçin.
- Synag režimindäki ähli maglumatlar diňe şol brauzerde saklanýar; synag admin roly önümçilik üçin howpsuzlyk hökmünde ulanylmaly däl.
- API bilen iki hasaply synag, RLS synagy, elýeterlilik we öndürijilik barlagy hakyky işe girizmezden öň zerur.

Resmi gollanmalar: [React](https://react.dev/), [Vite](https://vite.dev/), [Supabase](https://supabase.com/docs).
