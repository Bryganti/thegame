# CARO DEORUM — A 20 főküldetés (S01–S20)

> **Szigorúan lineáris lánc:** S01 → S02 → … → S20. Minden főküldetés csak az előző teljesítése után
> nyílik. A régión belüli mellékküldetések (tábla, vizsgálat, elit) szabadon teljesíthetők a már
> megnyílt régióban, de **soha nem ugorják át** a főküldetés-sorrendet.
> A következő régió vonatjegye a régió 5. főküldetésének teljesítésekor nyílik (S05, S10, S15).

## A lezárt döntések (2026-09-23)

- **Szerkezet:** szigorúan lineáris 1→20 (lásd fent).
- **Iulia Severa:** végig **a Birodalomé** (Birodalmi Cursus ügynöke). Lucot **élve, fegyver-alapnak**
  kellett átadnia a Birodalomnak — a vadászok végig eszközök voltak. Nincs harmadik úrnő, nincs saját agenda.
- **Luc sorsa:** **a vadászok megvédik, emberként marad velük.** Egy befejezés van: a szállítást megtagadják.
- **Valerius Menenius:** **tiszta főgonosz.** Nincs tragikus apa-felmentés, nincs megbocsátó zárójelenet.
  Négyszáz év magány után is csak az érdekli, hogy a műve (Luc) az övé legyen.

## Alapszabályok a láncban

- A játékos **soha nem használ követ** (nincs korrupció-rendszer) — minden főküldetés potionnal,
  fegyverrel (gladius, balta, kés, revolver, sörétes, puska) és bestiárium-tudással teljesíthető.
- Luc ereje **csak jelenetben / NPC-ként** működik, a játékos kezébe soha nem kerül.
- Kis döntések vannak (Owen Barlow, Adam Vale, Silas Gray, a labor menekültjei), de ezek **nem**
  hoznak több befejezést: jutalmat, crafting-anyagot és epilógus-jelenetet módosítanak.
- A régiós bossok (Q020, Q043, Q064, Q086) a régió 5. főküldetésének **zárófázisai** — a kanonikus
  első legyőzésük a főküldetésben történik (lásd `data/quests.csv`).

---

## Áttekintés

| S | CSV | Cím | Szint | Csúcs / kapu |
|---|---|---|---|---|
| **S01** | Q001 | A major farkasa | 1 | tutorial: ezüst vérfarkas-vadászat |
| **S02** | Q002 | A Weir-ház | 1 | Severa szerződése, harc nélkül |
| **S03** | Q003 | A Vigiles pecsétje | 2 | kikötői csorda |
| **S04** | Q004 | A fényképésznő asszony | 3 | kíséret a Kráter-dombra |
| **S05** | Q005 | A fekete füst | 4–5 | **Kráter-domb őre (boss)** → jegy a 2. régióba |
| **S06** | Q023 | A briari farkas | 5 | farkasember, ezüst |
| **S07** | Q024 | A bányamélység | 6 | zombi elit a mélyszinten |
| **S08** | Q025 | A kohó pecsétje | 7 | gólemkatonák |
| **S09** | Q026 | Az alkimista naplója | 8 | Adam Vale, tárgyalás |
| **S10** | Q027 | Vérnász fiai | 9–10 | **VÉRNÁSZ (boss)** → jegy a 3. régióba |
| **S11** | Q045 | A víz alatti házak | 8 | vámpírok, küszöb-szabály |
| **S12** | Q046 | A lámpás, ami nem alszik el | 9 | léleklámpás, eloltás |
| **S13** | Q047 | A HIDAK | 10 | lovas, csak hajsza-fázis |
| **S14** | Q048 | A fiú nyoma a mocsárban | 11 | nyomolvasás, Luc üzenete |
| **S15** | Q049 | A harang szava | 12–13 | **FEJNÉLKÜLI LOVAS (boss)** → jegy a 4. régióba |
| **S16** | Q067 | A kőoszlopok | 12 | szellemek, a név kimondása |
| **S17** | Q068 | A zarándokok | 13 | zarándoktábor, Severa pecsétje |
| **S18** | Q069 | A mélyből jövő | 14 | labor, első találkozás Luccal |
| **S19** | Q070 | Aki építette a vonalat | 15 | Blackwood = Menenius bizonyítása |
| **S20** | Q071 | Az apa | 16–18 | **VALERIUS MENENIUS (végső boss)** + egy befejezés |

---

## 1. régió — Hollowmier és külterülete (szint 1–5)

### S01 — A major farkasa (Q001, 1. szint) ★ tutorial
- **Megbízó / helyszín:** Cato Vint — Hollowmier, hullaház (a szerződés), majd a külterületi major, szürkületkor.
- **Cél:** Cato a megmart majoros tetemét boncolja, amikor a szerződés jön: valami lemészárolta a major
  állatait. Nyomolvasás a major környékén (kaparások, szőr, aether-detektor). Az első farkas támadása
  **nem hal meg rendes (ólom) lövéstől, és a tűz csak lassítja / ijeszti** — a játék itt tanítja meg
  **az ezüst szabályát**: ezüst lövedék (revolver/puska) és ezüst gladius. Közben blokk és kitérés
  a gyors támadások ellen, félidőben egy irányított potion-használat.
- **Szörny / ölés / felkészülés:** vérfarkas (a major farkasa — névtelen, szökött kísérleti alany;
  emberrétege nincs, a választás az S06-os Owen Barlow-é lesz) — **ezüst golyó *és* penge**;
  ezüst töltényöv, ezüst gladius, fáklya (csak elrettentés), holdfázis (szürkület, telihold előtt).
- **Mit tudsz meg:** a fészekben Blackwood Steamworks fejadag-bádogok és egy bélyeges réz nyakpánt-lemez
  lapul — a „vadállat” nem természeti: **kitartott, majd szökött kísérlet** volt.
- **Jutalom / kapu:** ezüst-érctörmelék, farkasszőr, első potion-recept; bestiárium: **farkasember (alap)**.
  A tábortűz-hub megnyílik (itt ismered meg Aurelt és Thorne-t), a szerződés-tábla felkerül → S02.
  *(A zombi-lefejezés szabálya ezután a hullaházi zombi-tábla-küldetéseken tanulható.)*

### S02 — A Weir-ház (Q002, 1. szint, harc nélkül)
- **Megbízó / helyszín:** **Iulia Severa** (utazó fényképésznőnek adja ki magát) — Hollowmier, a régi negyedek.
- **Cél:** Severa a tábortűznél adja a szerződést: *„Találjátok meg a fiút, Lucianus Weirt, **élve**, és
  hozzátok vissza a Legio Rail állomásra.”* Nyomolvasás a Weir-házban: a ház **belülről** van feldúlva,
  Luc **önszántából ment el** — bepakolt, és az anyja, **Maren** fényképét és jegyzetfüzetét vitte magával.
  A detektor egy üres szobában is zölden jelez.
- **Szörny / ölés / felkészülés:** nincs harc — nyomolvasás, párbeszéd.
- **Mit tudsz meg:** Lucot **nem rabolták el: elment valakiért**. A jegyzetfüzet utolsó lapján gyerekkézzel:
  *„A férfiért megyek, aki megcsinált.”*
- **Jutalom / kapu:** Severa tehervonat-menetsrendje (Blackwood-jegyzékkel) → S03.

### S03 — A Vigiles pecsétje (Q003, 2. szint)
- **Megbízó / helyszín:** Tribune **Livia Corvina** (Vigiles) — Hollowmier, kikötő.
- **Cél:** a Vigiles „fertőzés” miatt pecsételte le a raktárt. Odabent zombi-csorda Blackwood
  szállítóládák között; Lucot látták a ládák közt elbújni, és a továbbmenő telekocsin korommal borított
  gyermekcipő-nyom marad.
- **Szörny / ölés / felkészülés:** zombi (csorda) — **lefejezés + tűz**; ezüst gladius, tűzolaj.
- **Mit tudsz meg:** a Birodalom hivatalosan tagadja a mágiát, de a kikötőt már **lezárta és figyeli** —
  Corvina nem tudja, hogy Severa emberei órákkal előtte ott jártak (friss vakolat-marás a fényképezőgéptől).
- **Jutalom / kapu:** kikötői engedély, rothadt égkő-töredék → S04.

### S04 — A fényképésznő asszony (Q004, 3. szint)
- **Megbízó / helyszín:** Iulia Severa — kíséret a **Kráter-domb** szentélyéig.
- **Cél:** Severa lefényképezi a tiltó feliratokat; ismeri a latin formulát, és olyan latinul beszél,
  amiről egy fényképésznőnek nem kellene tudnia. A szentély küszöbén egy vámpír-szolgája támad —
  és kimondja: *„Maren fiát keresi a Doktor?”*
- **Szörny / ölés / felkészülés:** vámpír — **karó a szívbe + ezüst + a küszöb tisztelete**;
  karó, ezüst, szentelt víz, fény (a harc időzítése a felkészülés része).
- **Mit tudsz meg:** Severa **túl sokat tud**; a vámpír-szolgát Blackwood pecsét jelölte.
- **Jutalom / kapu:** vámpír-agyar → S05.

### S05 — A fekete füst (Q005, 4–5. szint) ★ régióboss
- **Megbízó / helyszín:** **Isolde Karr** (mechanica) — Blackwood Steamworks szivárgás a Gőznegyedben,
  végül a Kráter-domb kapuja.
- **Cél:** egy gólem-prototípus szabadul el a Steamworksnél; a zárófázisban a szentély kapujában álló
  **Kráter-domb őre** (Q020) vár. Isolde saját szabadalmának mását ismeri fel a gólem pecsétjében,
  Blackwood jelöléssel.
- **Szörny / ölés / felkészülés:** gólem — **a mágikus pecsét elpusztítása**; gőzkalapács-csapda, sav,
  irányított célzás (a pecsét-gyengepont tanítása).
- **Mit tudsz meg:** a gólem, a zombi és a vámpír-szolgák **ugyanazt a pecsétmintát** hordják; a pecsét-töredék
  aether-ujjlenyomata egyezik a Weir-ház üres szobájáéval — Luc erejének a nyoma.
- **Jutalom / kapu:** pecsét-töredék, agyagmag + **Legio Rail jegy → 2. régió** → S06.

---

## 2. régió — Blackbriar · Verhollow · Needle Ridge (szint 5–10)

### S06 — A briari farkas (Q023, 5. szint)
- **Megbízó / helyszín:** Wend Fisk — Blackbriar, szénégető erdő.
- **Cél:** nyomok alapján a falka vezetőjét felkutatni: **Owen Barlow** — nappal családapa, teliholdkor farkasember.
  A játékos dönthet: megöli, vagy Thorne elnyomó főzetével **megkíméli** (titoktartás ellenében).
- **Szörny / ölés / felkészülés:** farkasember — **ezüst golyó *és* penge** (a tűz csak gyorsítja);
  ezüst lövedék, holdfázis-időzítés, dodge-blokk gyakorlása.
- **Mit tudsz meg:** Owen látta Lucot az erdőben — a fiú nem félt tőle, és **Verhollow felé ment tovább**
  (fán zöld égés nélküli gyermek-kézlenyomat).
- **Jutalom / kapu:** ezüst-érctörmelék (+ Barlow hálája, ha megkímélted) → S07.

### S07 — A bányamélység (Q024, 6. szint)
- **Megbízó / helyszín:** Cato Vint (levélben) — Verhollow bánya, víz alatti mélyszintek.
- **Cél:** a mélyszinteken az **elit bányász-őr** zombi vezet. Elárasztott vágatban Luc gyertyája és
  lélegzőhelye — a fiú itt bújt el napokig.
- **Szörny / ölés / felkészülés:** zombi elit — **lefejezés + tűz**; tűzolaj, lánc-csapda, sötétben célzás.
- **Mit tudsz meg:** a halott bányászok nem „fertőzöttek": **ugyanazzal a pecséttel** ébresztették/gépezték fel őket —
  a mélység egy gyártóhely, Blackwood beszállító-bélyegekkel.
- **Jutalom / kapu:** bányász-pecsét → S08.

### S08 — A kohó pecsétje (Q025, 7. szint)
- **Megbízó / helyszín:** Isolde Karr — Verhollow kohó.
- **Cél:** agyag-katona gólemek a kohóban; a pecsétlenyomat **pontosan egyezik** az S05-ével.
- **Szörny / ölés / felkészülés:** gólem — **pecsét elpusztítása**; gőzkalapács, sav, mozgás a kohószinten.
- **Mit tudsz meg:** Isolde rájön: az alkatrészek **birodalmi szabványként** futnak — a Mechanicus kaszt is
  gyártja őket, tudta nélkül. A „műhely” nem egyetlen titkos labor: **a birodalmi ellátási lánc maga**.
- **Jutalom / kapu:** pecsétlenyomat (bestiárium: gólem, 2. szint) → S09.

### S09 — Az alkimista naplója (Q026, 8. szint)
- **Megbízó / helyszín:** **Adam Vale** — Verhollow labor és kripta.
- **Cél:** a teremtmény **segítséget kér a teremtője ellen**. A legismertebb menekült és a „menyasszony”,
  **Ada** rejtekhelyén található a napló: tételek — munkás/zombi, katona/gólem, menyasszony/alkat —,
  az utolsó lap: *„L — életképes. Kő nélkül.”* és egy monogram: **A.B.**
- **Szörny / ölés / felkészülés:** alkatok — **varratok elvágása / villám**; beszélgetés, villám-vezető,
  kés. A főszörny (Adam) **megkímélhető**: a vezérlő varrat átkapcsolásával szövetségesre válthatod.
- **Mit tudsz meg:** a teremtő „**a Doktor**”, és a jelek szerint Hollowmierből, a Blackwood Steamworksből
  dolgozik. (Hogy a Doktor = Blackwood, csak gyanú — a bizonyítás az S19.)
- **Jutalom / kapu:** kapocs-ötvözet, lombik (+ Adam szövetsége, ha megkímélted) → S10.

### S10 — Vérnász fiai (Q027, 9–10. szint) ★ régióboss
- **Megbízó / helyszín:** Gaius „Vén Medve” Thorne — Needle Ridge, a hágó.
- **Cél:** Thorne vezeti a csapatot a farkasfalka („Vérnász fiai”) nyomán **Vérnászhoz** (Q043).
  A felkészülésnél kiderül Thorne régi tudása a kövről — de nem mondja ki, honnan ismeri.
- **Szörny / ölés / felkészülés:** vérnász-falka (ezüst), majd **Vérnász — a testébe varrt kő kivágása**;
  **ezüst nem hat rá** (ez a tanítás), minden mást be kell vetni: csapdák, gőz, tűz, késes zárómozdulat.
- **Mit tudsz meg:** Vérnász kövén ugyanaz a pecsétminta van; a töredék aether-rezgése egyezik
  Luc S05-ös ujjlenyomatával.
- **Jutalom / kapu:** óriás kőtöredék (trófea / crafting-anyag — **nem kerül Vesperre**) +
  **jegy → 3. régió** → S11. Tábortűz-jelenet: Thorne elhallgat, amikor a kőről kérdezik.

---

## 3. régió — Sorrow's Reach · A Hidak · Gallowmere (szint 8–14)

### S11 — A víz alatti házak (Q045, 8. szint)
- **Megbízó / helyszín:** Old Mam Rachel — Sorrow's Reach, félig víz alá került folyófalu.
- **Cél:** vámpír-udvar a víz alatti házakban. A **küszöb-szabály** itt élesben: a vámpír nem lép be
  meghívatlanul — a játék csónakból, házról házra dolgozik, apályhoz időzítve.
- **Szörny / ölés / felkészülés:** vámpír — **karó + ezüst + küszöb + fény**; karó, szentelt víz, lámpás.
- **Mit tudsz meg:** az udvar a „Doktor” informátorhálózata. Luc itt járt anyja, Maren emlékéért —
  Rachel **nem adta ki** a fiút; Luc a harang felé ment tovább Gallowmere-be.
- **Jutalom / kapu:** vámpír-agyar, Rachel receptje → S12.

### S12 — A lámpás, ami nem alszik el (Q046, 9. szint)
- **Megbízó / helyszín:** Old Mam Rachel — a mocsár és a romkápolna.
- **Cél:** a **léleklámpás** kísértete nem ütéssel győzhető: a lámpát **vízzel/sárral el kell oltani**,
  a tárgyát eltemetni, só-vas körben dolgozni. Vesper a lámpából **hallja a hangot** — és hangosan
  kimondja a nevet; Aurel észreveszi. (Vesper titka: a rés nyílik, a bevallás még nem történik meg.)
- **Szörny / ölés / felkészülés:** kísértet — **oltás + só, vas + a tárgy eltemetése**;
  só és vas, szentelt víz, üres edény a tárgyhoz.
- **Mit tudsz meg:** a lámpa olajában **őrölt caro deorum por** van; a lámpás szelleme **Charon Walsh**,
  a kompkezelő — Blackwood ügynökétől kapott, köves lámpát. Walsh halála nem baleset volt.
- **Jutalom / kapu:** hamu, régi fénykép Walshról → S13.

### S13 — A HIDAK (Q047, 10. szint)
- **Megbízó / helyszín:** Father Bram — a Gray-híd és a komp.
- **Cél:** az **első találkozás a Fejnélküli Lovassal, csak a hajsza-fázis**: lovon ülve, égő lámpással
  **sérthetetlen**. A játékosnak ki kell térnie a vágtatás elől és meg kell találnia a harangkötelet.
- **Szörny / ölés / felkészülés:** lovas — **(megállítani még nem lehet)**; sár, só, sprint, kitérés.
  A szabály tanítása: *előbb megállítani, utána végezni vele.*
- **Mit tudsz meg:** Bram elmondja a történetet: Walsh-t **Silas Gray** katona lőtte le egy vita miatt —
  de az átok azóta is tart, és a lámpa pora a kulcs.
- **Jutalom / kapu:** egy eldobott patkó (aether-nyomkövethető) → S14.

### S14 — A fiú nyoma a mocsárban (Q048, 11. szint, nyomozás)
- **Megbízó / helyszín:** — (Vesper nyomolvasása) — Gallowmere kápolna és temető.
- **Cél:** a kápolna anyakönyvében **Maren Weir** neve szerepel (sír nélkül, a megégetettek közt);
  Luc a tutajnál szalagot hagyott az oltáron — kézírásos üzenet: a játékos itt tudja meg véglegesen,
  hogy Luc **az apjához megy számon kérni őt**, nem előle menekül.
- **Szörny / ölés / felkészülés:** nincs főszörny; kísértet-raj só-vas védelemben. **Só, vas, a név ismerete.**
- **Mit tudsz meg:** az I. felvonás kérdése lezárul — Luc **önként indul apja felé**, a zarándokvonalon.
- **Jutalom / kapu:** információ, térkép + Bram harangkulcsa → S15.

### S15 — A harang szava (Q049, 12–13. szint) ★ régióboss
- **Megbízó / helyszín:** Father Bram — Gallowmere, majd **A HIDAK** (Q064, teljes boss).
- **Cél:** három fázis: **(1) hajsza** az S13 visszatérése; **(2) a megállítás** — a gallowmere-i harang
  meghúzása + sóvonal a hídon, a ló megbokrosodik, a lovas leveti a lámpást; **(3) a vég** — a lámpást
  sárral/vízzel eloltani, és csak utána **ezüst pengével (gladiussal)** végezni vele.
  A fináléban megjelenik **Silas Gray** is: Vesper Walsh nevének kimondásával leveszi róla az átkot —
  Gray sorsa a játékos döntése (megmenti, vagy az átka alatt hagyja).
- **Szörny / ölés / felkészülés:** **FEJNÉLKÜLI LOVAS — harang + sóvonal → oltás → ezüst gladius**;
  harangkötél, só és vas, ezüst penge, sár.
- **Mit tudsz meg:** Walsh átkát a lámpa **kőpora** tartja fenn, nem a népi babona — és Walsh a hídon
  **felismerte Lucot** (*„az anyja arca”*), és nem bántotta.
- **Jutalom / kapu:** Walsh lámpása (oltott, trófea), patkó + **jegy → 4. régió** → S16.

---

## 4. régió — Lapides Ululantes · Caro Deorum (szint 12–18)

### S16 — A kőoszlopok (Q067, 12. szint)
- **Megbízó / helyszín:** Gaius „Vén Medve” Thorne — **Lapides Ululantes** (Üvöltő Kövek).
- **Cél:** a Vaskonzílium színhelyén a **megégetett nevek szellemkórusa** szólal meg. Vesper hallja a
  suttogott neveket, és a játékosnak kell **kimondania** őket — elbocsátás, nem öldöklés.
  A nevek közt Thorne fiatal légiósként őrzött oszlopoknál; az egyik név láttán **Thorne arca megáll** —
  a vezetéknév: **Mercer**. (A Thorne–Aurel szál tovább feszül; a szembesítés a karakterküldetéseken át folyik.)
- **Szörny / ölés / felkészülés:** szellem — **só, vas, és a neve kimondása**; só és vas, gyászszalag.
- **Mit tudsz meg:** a Birodalom itt temette el a tiltás áldozatait **és köveiket** az oszlopok alá;
  **Maren neve is itt van** — test nélkül.
- **Jutalom / kapu:** lélekszilánk → S17.

### S17 — A zarándokok (Q068, 13. szint)
- **Megbízó / helyszín:** Tribune Livia Corvina — római zarándoktábor a kráternél.
- **Cél:** hivatalos ellenőrzés a tiltás képmutatásán: a zarándokok „áldott port” vesznek betegségre —
  **őrölt caro deorumot** — évtizedek óta tűri mindenki. Corvina egy **Birodalmi Cursus pecsétes
  parancsot** talál: Luc átadási pontja **nem** a Legio Rail állomás, hanem **ez a szentély**, határidővel.
  A pecsét Severáé.
- **Szörny / ölés / felkészülés:** nincs főszörny; őr-kísértetek. Nyomozás, párbeszéd, döntés.
- **Mit tudsz meg:** Severa parancsa **titkos birodalmi rendelkezés** — a Birodalom pontosan tudja,
  hol kell Lucot várnia. (Severa hűsége ezzel a játékos számára is bizonyított: a Birodalomé.)
- **Jutalom / kapu:** Corvina bizalma (a fináléban csak elfordul — nem áll ellen parancsnak, de nem segít rajta) → S18.

### S18 — A mélyből jövő (Q069, 14. szint) ★ első személyes Luccal
- **Megbízó / helyszín:** Isolde Karr (+ Adam Vale, ha az S09-ben megkímélted) —
  a Caro Deorum **kráter szentélye alatti labor**.
- **Cél:** szökött kísérleti alanyok. A laborban tartálysor: **L-01 … L-11 — „nem életképes”**;
  az **L-12 tábla üres és friss** — Lucot itt tartották, és ő **elengedte a többieket**. A teremtmények
  (alkatok/zombik) nem támadják az idegent, aki a fia nevét mondja — **Luc itt van**. Első jelenete:
  támad is az erejével (azt hiszi, Blackwood emberei jönnek érte), Vesper **Maren nevét** kimondva állítja meg.
  Luc **nem jön velük**: felmegy a szentélybe — az apja elé.
- **Szörny / ölés / felkészülés:** alkatok — **varratok elvágása / villám**, vagy tárgyalással átkapcsolás
  (Adam jelenlétében könnyebb); kés, villám-vezető, beszélgetés.
- **Mit tudsz meg:** Luc az **egyetlen sikeres, kő nélküli** alany; tizenegy elődje kudarc volt,
  és az ára Maren élete — **Menenius okozta**, nem véletlen baleset. Luc ezért ment el otthonról.
- **Jutalom / kapu:** labor-kulcs, az L-tábla lenyomata → S19.

### S19 — Aki építette a vonalat (Q070, 15. szint, nyomozás)
- **Megbízó / helyszín:** — (Vesper) + Luc — a zarándoktábor és a kráter pereme, a tábortűznél.
- **Cél:** a Legio Rail teherszállítmány-főkönyve bizonyítja: a zarándokvonalat a kráterig
  **Blackwood építette**, és a vonat **köveket szállít** Hollowmierbe. A tanúlista aláírása —
  **Valerius Menenius**, négyszáz éve — betűre egyezik Blackwood monogramjával.
  **Vesper itt rakja össze:** a felszerelésük gyártója, a mecénás, az alkimista „Doktora”
  és a fiú apja **ugyanaz a férfi**. Luc elmondja az apja tervét: teliholdkor Luc erejével
  **felébreszti az oszlopok alá temetett kőfészket** — a tiltás temetője lesz a hadserege.
- **Szörny / ölés / felkészülés:** nincs harc — nyomozás, párbeszéd. A tábortűz-jelenetben Severa
  megérkezik a parancsával; Thorne és Aurel közt a Mercer-név miatt csúcsosodik a feszültség.
- **Mit tudsz meg:** a játékos **itt tudja meg bizonyosan**, hogy Blackwood = Valerius Menenius,
  és hogy Lucot a Birodalom is fegyvernek viszi el — a fiú most először hallja ezt vadászok szájából.
- **Jutalom / kapu:** bizonyítékcsomag (főkönyv + Severa-pecsét másolata) → S20.

### S20 — Az apa (Q071, 16–18. szint) ★★ végső boss + egy befejezés
- **Megbízó / helyszín:** — (a lánc végén senki sem adja) — **Caro Deorum szentély**, a legfrissebb kráter.
- **Nyitás:** háromoldalú szembesülés. **Menenius** az oltárnál várja a fiát, akit a „művének” nevez.
  **Severa** Praetoriani kísérettel érkezik a birodalmi átvételi paranccsal: Luc a Birodalomé lesz,
  fegyver-alapnak. A vadászok eléjük állnak: **„A fiú nem rakomány.”** Nem szállítják át —
  **ez a játék egyetlen befejezése.**
- **Boss — VALERIUS MENENIUS (Q086), három fázis:**
  1. **Pecsétek** — a testébe varrt kövek pecsétként élnek; a gólem-szabályt kell használni (pecsét-célzás).
  2. **Teremtmények** — alkat- és zombi-hullámok; varrat/villám-csapdák, és ha megkímélted őket,
     Adam/Ada és a labor menekültjei segítenek (egy jelenet erejéig, jutalomként).
  3. **A mag** — Luc a saját erejével **feltartja** az apját (NPC-jelenet); a játékos **ezüst gladiussal**
     semmisíti meg egyesével a köveket, miközben só-vas kör tartja vissza a szellemeket.
     Menenius utolsó szavai fenyegetés és átok — **nincs bocsánatkérés, nincs felmentés.**
- **Zárójelenet:** a kövei megrepednek és porrá hullanak — **a játékos nem veszi fel őket.**
  Severa letartóztatná a csapatot; Aurel és Thorne megállítják. Severa **egyetlen emberi pillanatként**
  (nem agendaváltásként) hamis jelentést ír: *„L-12 kísérleti alany az apjával együtt meghalt.”*
  A csapat a tűzhöz ül a kráter peremén — Luc is. A zöld filter a tűznél visszaáll halványra.
- **Epilógus:** Luc **emberként marad a vadászokkal** (nem fegyver, nem örökös). Maren neve az oszlopra
  vésve marad. A megkímélt teremtmények (Owen, Adam, Ada, Silas) a tűznél tűnhetnek fel vendégként.
  **Post-game:** a szerződés-tábla újratölt, a legendás boss-rematch-ek megnyílnak; a bestiáriumban
  Luc bejegyzése: *„Nem szörny.”*
- **Jutalom:** Menenius fejprémiuma (Severa a hivatalos úton kifizeti a „kísérleti alany” után),
  a pecsétgyűrű-trófea, a történet lezárása (a kövek nem felszerelhetők).

---

## Csattanó-térkép (mit hisz a játékos → mikor dől meg)

| Mikor | Amit a játékos hisz | Amit valójában |
|---|---|---|
| S02 | Elrabolták a gyereket | Luc **önként ment el** az apjához számon kérni a művét |
| S05–S08 | A szörnyek fertőzések / természeti csapások | **Egy pecsétmintát** hordoznak — a birodalmi ellátási lánc gyártja őket |
| S09 | A teremtő egy ismeretlen „Doktor” | A nyomok a **Blackwood Steamworksbe** vezetnek |
| S17 | A megbízó papíron egyszerű szerződ | A parancs **titkos birodalmi rendelkezés**: Severa végig a Birodalomé |
| S19 | Blackwood csak egy mecénás | **Blackwood = Valerius Menenius**, a négyszáz éves apja |
| S20 | Át kell adni a fiút | **Nem adják át** — sem Meneniusnak, sem a Birodalomnak |

## Még nyitott (nem blokkolja a főláncot — a karakterküldetések döntik el)

1. **Vesper** mikor vallja be, hogy hallja a szellemeket (az S12-ben és az S15-ben már elszólja magát;
   a beismerés időpontja a tábortűz-jeleneteké).
2. **Aurel** mikor tudja meg véglegesen, hogy Thorne ölte meg az apját (az S16-os sírnév a mag;
   a kirobbanás a karakterküldetésekben).

## Godot-megvalósítási jegyzet

- `Sxx` külön azonosító a `quests.csv` `id`-től: a lánc mezője `main_index` 1–20,
  az előfeltétel fixen az előző `main_index` — **nem** szintalapú feltétel.
- Kapu-flagek: `ticket_r2_unlocked` (S05), `ticket_r3_unlocked` (S10),
  `ticket_r4_unlocked` (S15), `ending_unlocked` (S20 után: post-game tábla).
- A boss-sorok (Q020, Q043, Q064, Q086) a főküldetés **boss-fázisaként** indulnak a kanonikus
  sorrendben; önálló legendás soruk a post-game rematch-ekhez marad.
- A kis döntések flagek: `owen_spared`, `adam_spared`, `silas_saved`, `lab_subjects_freed` —
  csak jutalom- és epilógus-variációkat adnak, a befejezést nem.
