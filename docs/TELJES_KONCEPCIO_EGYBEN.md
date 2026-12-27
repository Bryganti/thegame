# CARO DEORUM — teljes koncepció egy fájlban

> Latin: „az istenek húsa” — a kő birodalmi hivatalos neve. A vadászok szlengben „vérkőnek”, a katonák „istenhúsnak” hívják. (A „Vérkő” munkanév volt, azért esett ki, mert David Gemmell
regényének magyar címe ugyanebben a műfajban.) Részletek: `docs/TITLE.md`.

**CARO DEORUM** (latin: „az istenek húsa”; alcím: *Só és vas*) — 2D **izometrikus**, **fekvő képernyős** akció-RPG **mobilra**, Godot 4.7-ben.
Műfaj: monster hunter (Witcher-stílusú szerződések) × Hades-látvány × vadnyugat × római birodalom × steampunk horror.

**Egy mondatban:** A Római Birodalom uralta alternatív vadnyugaton — ahol a mágiát évszázadokkal
ezelőtt betiltották, és az emberiség a gőzbe kapcsolódik — három számkivetett szörnyvadász megbízást
kap egy birodalmi kémtől: találják meg **Lucianus Weir** nevű kisfiút, és adják át a megbízónak.
A fiúnak kő nélkül van varázsereje (évszázadok óta az első), **az apja pedig a végső ellenség**.

---

## A KÁNON — ezek a döntések VÉGLEGESEK (ne írd felül őket)

### Korszak és technológia
- **Cowboy aranykor** (1800-as évek vége), **NEM** napóleoni kor. Western ruha: duster, karimás
  cowboy-kalap, töltényöv, sarkantyú. **Autók nincsenek** — ló, szekér, gőzvasút, gőzhajó.
- A **Római Birodalom** uralja Amerikát. A katonák/közemberek **cowboy ruhát** hordanak, benne
  **felvarrt, hímzett** római jelvényekkel (sas + SPQR) — **NINCS ókori páncél**. Ókori páncél csak
  a császári testőrök diszruhája lehet.
- **Steampunk** (a tudomány mint birodalmi vallás): gőz-akvadukt, **Legio Rail** gőzvasút,
  sárgaréz aether-detektor, gőz-gauntlet, Mechanicus kaszt.

### A tiltás (a világ alapszabálya)
- Ókor: meteorzápor → **égkő** a földön. Nyakláncon (lassú, biztonságos) vagy **bőr alá varrva**
  (erős, de elmebajhoz vezet).
- Aki követ varrat a testébe: **több száz évig él, de nem lehet gyereke** ← ez a fő rejtély kulcsa.
- **Nagy Mágusháború** (14–15. sz.): mágusok vs. emberek, az emberek nyertek → a **Vaskonzílium**
  (*Edictum Lapidis*) **betiltotta az égkövet**. Birtoklás = főbenjáró bűn.
- Azóta a Birodalom a **gőzben/tudományban** hisz; a szörnyeket hivatalosan „fertőzésnek" nevezi.
- **A játékos SOHA nem használ követ, és nincs korrupció-rendszer.** Amije van: **potion, fegyverek,
  tudás** (bestiárium + felkészülés).

### A három vadász
| Ki | Szerep |
|---|---|
| **Vesper Crane** („Varjú") | **A JÁTÉKOS.** Nő, orvos lánya, kitagadta a családja. Nyomkövetés, bestiárium, aether-detektor. Titka: **hallja a szellemeket**. |
| **Aurel Mercer** | Férfi, fiatal mesterlövész, iker revolver, pimasz. Titka: az apja mágus volt. |
| **Gaius „Vén Medve" Thorne** | Férfi, idős, nehéz testű, potion-öv, gőz-lábsín. Titka: **ő ölte meg Aurel apját 30 éve** — és együtt ülnek a tűznél. |

### Vesper felszerelése (kötelező elemek)
- **Gladius** (ezüstözött, római penge) és **puska** a hátán
- **2 revolver** és **kés** az övén
- **Mellkason átfutó töltényöv ezüst lövedékekkel**
- Sárgaréz **aether-detektor**
- **A nyakában NINCS kő**

### Fegyverek (6, egy sávon)
gladius · balta · kés · revolver (ezüst) · sörétes · puska

### Nézet és képernyő
- **Izometrikus (2:1), fix — nem forgatható kamera**
- **Fekvő (landscape) képernyő**, 19.5:9
- Fal-átlátszóság kötelező; a karakter **talpa a gyémánt közepén** (ezt az első napon beállítani!)

### A tábortűz (a játék szíve)
- **Nem bázis, nem építés:** egy tűz, körülötte a vadászok, és **vándorol veled** a történettel.
- Funkciók: potion-főzés, felkészülés (ezüst/tűzolaj/só-vas/karó/víz), szerződés-választás,
  bestiárium, pihenés (napszak-váltás), mentés. Az NPC-k **kijönnek a tűzhöz**.
- A tűz az **egyetlen hely, ahol a zöld filter visszaáll** — a meleg narancs adja a „hazaértem" érzést.

### A szörnyek
- **Minden szörnyet máshogy kell megölni, ahogy a legendák tartják:** zombi = lefejezés, farkasember =
  ezüst, szellem = só/vás/név kimondása, múmia = amulett, vámpír = karó a szívbe, **fejnélküli lovas =
  harang + a lámpás eloltása + ezüst penge** (amíg lovon ül és a lámpás ég: sérthetetlen).
- **A fejnélküli lovas legyőzhető szörny** (3 fázisú boss).

### Zöldes filter (halloweeni hangulat)
- Shader: `godot/green_filter.gdshader` — árnyékemelés zöldbe + telítettség-csökkentés + vignetta.
- Erősség: nappal 0.15 · este 0.40 · erdő/temető 0.55 · mocsár/kráter 0.75 · boss 0.60 + pulzálás.
- **Ne szűrje** a HUD-ot és a portrékat; a sebzés maradjon piros/sárga; legyen színvak-opció.

---

## A 4 RÉGIÓ ÉS A 88 KÜLDETÉS (ez a szerkezet kőbe vésve)

A régiók között **csak a Legio Rail gőzvonatával** lehet közlekedni (jegy kell; **nappal indulnak**).

| # | Régió | Szint | Csúcspont | Küldetés |
|---|---|---|---|---|
| 1 | **Hollowmier és külterülete** | 1–5 | a Kráter-domb őre | 22 |
| 2 | **Blackbriar · Verhollow · Needle Ridge** | 5–10 | **VÉRNÁSZ ★** | 22 |
| 3 | **Sorrow's Reach · A Hidak · Gallowmere** | 8–14 | **FEJNÉLKÜLI LOVAS ★** | 22 |
| 4 | **Lapides Ululantes · Caro Deorum** | 12–18 | **VALERIUS MENENIUS ★★** | 22 |

**22 küldetés régiónként** = 5 történet + 8 tábla (ismételhető) + 4 vizsgálat/mentés +
3 elit/legendás + 2 karakter. **Összesen 88**, ebből 34 ismételhető.

**A szörnyek ismétlődnek — szándékosan:** a szörnycsalád régióhoz kötött, mint az élővilág
(mocsár: vámpír/kísértet; bánya: zombi/gólem). Az ismétlést három dolog menti meg:
1. az első találkozásnál bestiárium-bejegyzés jár → a másodiknál már tudod a gyenge pontot;
2. az elit variáns új képességet kap;
3. a jutalom ritka crafting-anyag a bossokhoz.
Gyakorlati tipp: a 22 táblás/elit küldetést **generálni** kell (régió × szörnycsalád × helyszín ×
időpont × szint), csak a **20 történet-küldetést** kell kézzel megírni. Az adatbázis már így épül fel.

**A vonal rejtélye (IV. felvonás csattanója):** a Legio Rail zarándokvonalát a kráterig
**Blackwood építette** — a vasút a **köveket szállítja**.

---

## A TÖRTÉNET — a csattanók sorrendje

| Felvonás | Amit a játékos hisz | Amit valójában |
|---|---|---|
| I. | Elrabolt gyereket kell megkeresni | Luc nem elrabolt: **elment** valakiért |
| II. | A szörnyek természeti csapások | **Mind ugyanabból a műhelyből** jönnek |
| III. | A megbízó a Birodalom | **Igaza van:** Severa végig a Birodalomé (Cursus) — Lucot fegyver-alapnak kellett átadnia |
| IV. | A gyerek apja halott | **Él, négyszáz éves, és Hollowmier legbefolyásosabb embere** |
| V. | Át kell adni Lucot a megbízónak | **Nem adják át:** a vadászok emberként védik meg (egy befejezés) |

**Főszereplők:**
- **Lucianus Weir („Luc")** — varázsereje van, **kő nélkül**, évszázadok óta az első. Nem született: **megalkották**; az ára az anyja (**Maren**) élete volt.
- **Valerius Menenius („a Vén Kígyó")** — a fiú apja, a végső ellenség. A legnagyobb mágus; **ő robbantotta ki a Nagy Mágusháborút**; mágiával és tudománnyal alkotja a szörnyeket. Több kő van a testébe varrva → négyszáz éve él. **Polgári álcája: Dr. Asher Blackwood**, a *Blackwood Steamworks* tulajdonosa — **a vadászok tőle vásárolják a felszerelésüket**.
- **Iulia Severa** — birodalmi kém, utazó fényképésznőnek adva ki magát. **Ő adja a megbízást** (a játék elején ezt még nem lehet tudni). **LEZÁRVA: végig a Birodalomé** (Birodalmi Cursus); Lucot fegyver-alapnak kellett átadnia.

---

## FÁJLOK

```
README.md                 – projekt-áttekintés
CONTINUE_HERE.md          – ez a fájl (folytatáshoz)
docs/TITLE.md             – a cím, a nyelvi réteg és a logó-irányok
docs/KONCEPCIO.md         – teljes tervezési jegyzet (világ, harci, HUD, scope)
docs/FOKULDETESEK.md    – a 20 főküldetés (S01–S20) lineáris lánca
docs/NEVEK_ES_SZORNYEK.md – nevek, helyszínek, bestiárium, tutorial
data/quests.csv           – 88 küldetés: régió, adó, szörny, ölésmód, felkészülés, jutalom, szint
godot/green_filter.gdshader – a zöldes filter (CanvasLayer + ColorRect)
hud/caro_deorum_logo.jpg  – logó-változatok (szerif / zöld izzás / fémnyomott western)
galeria/koncepcio_galeria.html – egy lapos, önmagába zárt koncepció-galéria
art/*.jpg                 – 27 koncepciós kép (vadászok, szörnyek, városok, izometrikus nézet)
hud/*.jpg                 – fekvő HUD-terv, zöld filter demó, színpaletta, régió-térkép
tools/*.py                – a képek/dokumentumok generátor-szkriptjei
```

---

## DÖNTÉSEK ÉS AMI NYITOTT MARADT

1. **Főküldi-szerkezet:** ✅ LEZÁRVA — szigorúan lineáris S01→S20 (`docs/FOKULDETESEK.md`).
2. **Severa:** ✅ LEZÁRVA — végig **a Birodalomé** (Birodalmi Cursus); Lucot fegyver-alapnak kellett átadnia.
3. **Luc sorsa:** ✅ LEZÁRVA — **a vadászoké (ember)**: nem adják át sem a Birodalomnak, sem Meneniusnak (egy befejezés, S20).
4. **Vesper** elmondja-e, hogy hallja a szellemeket? *(nyitott — karakterküldetések)*
5. **Aurel** megtudja-e, hogy Thorne ölte meg az apját — és mit tesz? *(nyitott — karakterküldetések)*
6. **Menenius:** ✅ LEZÁRVA — **tiszta főgonosz**, nincs apa-felmentés.

---

## KÖVETKEZŐ TECHNIKAI LÉPÉSEK

- **Godot adatrendszer:** `MonsterData` és `QuestData` Resource-osztályok, amik a `quests.csv`-t betöltik
  + GDScript generátor a tábla-küldetésekhez.
- **A 20 főküldetés kész:** `docs/FOKULDETESEK.md` (S01–S20 lineáris lánc, csattanó-térképpel).
- **Vertical slice terv:** Hollowmier utcája + egy külterületi major (a vérfarkas-szerződés = a tutorial, S01).
- **Karakter-animáció:** Spine vagy Godot `Skeleton2D` (cutout) — 8 irányos frame-by-frame izometriában nem járható.

---

## BEMÁSOLHATÓ ÜZENET EGY ÚJ CHATHEZ

> Szia! A **Caro Deorum** nevű játékon dolgozunk — 2D izometrikus, fekvő képernyős mobil akció-RPG
> Godot 4.7-ben, monster hunter (Witcher-stílusú szerződésekkel), Hades-látvánnyal, cowboy
> aranykorban, egy alternatív időkben, ahol **a Római Birodalom uralja Amerikát**, és a mágiát
> (az „égkövet") évszázadokkal ezelőtt betiltották, ezért a világ steampunk tudományra épül.
> A játékos **Vesper Crane** („Varjú"), a másik két vadász **Aurel Mercer** és **Gaius „Vén Medve"
> Thorne**.
>
> Van egy teljes koncepciós csomagom (a repóban: `docs/KONCEPCIO.md`, `docs/NEVEK_ES_SZORNYEK.md`,
> `data/quests.csv`, `art/`, `hud/`, `godot/green_filter.gdshader`). A világ 4 régióra oszlik
> (Hollowmier és külterülete; Blackbriar/Verhollow/Needle Ridge; Sorrow's Reach/A Hidak/Gallowmere;
> Lapides Ululantes/Caro Deorum), amiket **csak a Legio Rail gőzvasútjával** lehet megközelíteni.
> Régiónként 22 küldetés van (88 összesen). Minden szörnyet **másképp** kell megölni, ahogy a
> legendák tartják (ezüstgolyó, lefejezés, karó a szívbe, a név kimondása stb.). A gyerek
> (**Lucianus Weir**) kő nélkül varázsol — évszázadok óta az első —, és **az apja, Valerius Menenius
> a főgonosz**, aki a Nagy Mágusháborút kirobbantotta és a szörnyeket alkotja; a vadászoknak egy
> **birodalmi kém, Iulia Severa** adta a küldetést, és ezt a játék elején még nem lehet tudni.
>
> Kérlek, először olvasd el a `CONTINUE_HERE.md` és a `docs/KONCEPCIO.md` fájlt, és onnan
> folytassuk. A válaszokat magyarul, közvetlenül, konkrét tippekkel kérem.


<!-- ============ docs/TITLE.md ============ -->

# CARO DEORUM — a cím

> **Caro Deorum** (latin, ejtsd: *„káro deórum"*) — jelentése: **„az istenek húsa"**.
> Ez a kő birodalmi hivatalos neve a játék világában.

---

## 1. A nyelvi réteg — három szó, ugyanarra a dologra

| Ki mondja | Hogy hívja | Mit jelent |
|---|---|---|
| **A Birodalom (hivatalos, latin)** | ***caro deorum*** | a törvény nyelvén, a Vaskonzílium irataiban: „istenek húsa" |
| **A katonák (szleng)** | ***istenhús*** | a latin tükörfordítása — a légiósok lerövidítették a hivatalos szót |
| **A vadászok (szleng)** | ***vérkő*** | ők nem tudnak latinul; a kő színéről és arról nevezték el, amit tesz |

Három név, ugyanarra a kőre — mindenki tudja, hogy ugyanaz, csak másképp mondják.

---

## 2. Miért ez a cím

1. **A világot adja el, nem egy elemet.** A latin cím azonnal elmondja: itt egy birodalom van,
   és valami régi, hivatalos, veszélyes dologról szól.
2. **A cím a lore része** — nem marketing-felirat a dobozon, hanem szó, amit a szereplők kimondanak.
3. **Logó-barát:** két rövid szó, szépen működik szerif betűkkel és széles betűközzel.
4. **Ütközésmentes:** nincs ilyen nevű játék, könyv vagy zenekar (a „Caro" előfordul a
   *The World Well: Blood of Caro* vizuális regényben, de az más cím és más műfaj).

**Kerülendő marad:** *Vérkő* (David Gemmell regényének magyar címe, ugyanebben a western-fantasy
műfajban — ezért nem lett a játék címe), *Godflesh* (zenekar), *Cold Iron* (létező VR-játék).

---

## 3. Nyelvi változatok és alcím

A latin cím **minden nyelven latinul marad** — mint a *Hades*, a *Bloodborne* vagy a *Disco Elysium*.
A magyarítás nem szükséges, mert a szó a játék világában is latin (a Birodalom nyelve).

**Javasolt alcím** (a második helyezett jelölt, most alcímként — így nem vész el):

| Piac | Cím |
|---|---|
| Nemzetközi / Steam | **CARO DEORUM** — *Salt and Iron* |
| Magyar | **CARO DEORUM** — *Só és vas* |

**Tagline (a Key artra / trailerbe):**
> „A világ a gőzben hisz. A vadászok tudják, mi működik igazán."

---

## 4. Logó-irányok

Három tipográfiai irány (lásd: `hud/caro_deorum_logo.jpg`):

| Irány | Betű | Hangulat | Mikor jó |
|---|---|---|---|
| **A — Szerif, széles betűköz** | klasszikus serif, csupa nagybetű, ritkított | birodalmi, hivatalos, régies | **ez a fő irány** — ez a „hivatalos birodalmi pecsét" |
| **B — Zöld izzás** | ugyanaz, de a betűk alján zöld fény | meteor, tiltott mágia, horror | horror-marketinghez, trailerhez |
| **C — Fémnyomott western** | vastag sans, enyhe kopás, sárgaréz | sárgaréz, gőz, plakát | a borítóhoz / Steam capsule-höz |

**Tipográfiai figyelmeztetés:** a *Trajan* betűt (és a klónjait) kerüld — az minden második
filmplakát betűje (Gladiátor, Trónok harca, Star Wars-utánozók). Helyette **modern serif**
(Cormorant, EB Garamond, Playfair Display) vagy egyedi rajzolt betű.

**Amit a logó tartalmazzon (ötletek):**
- a két „O" egyike lehet **kráter** (gyűrű, közepén zöld mag) — vagy a „D" szárai foghatnak **sast
  tartó oszlopot**
- a **SPQR-sáv** vagy egy **varrt posztójelvény** kerülhet a cím alá (ez a világ jelvénye)
- a **„O"** mint sárgaréz nyomásmérő-óra (a steampunk réteg)

**Méretpróba:** a logónak **64 px szélességig** olvashatónak kell lennie (Steam könyvtár, mobilos
ikon) — a széles betűköz és a vékony serif ilyenkor elveszik, ezért kell **két változat**:
részletes (marketing) és egyszerű (ikon).

---

## 5. Platform-nevek és elérhetőségek

| Platform | Név |
|---|---|
| Steam / itch.io | `Caro Deorum` |
| Android (Google Play) | `Caro Deorum` |
| Bundle / csomagnév | `caro-deorum` |
| Hashtag | `#CaroDeorum` |
| Fájlnév / projektmappa | `caro-deorum` (kötőjellel, kisbetűvel) |

**Domain-javaslatok:** `carodeorum.com` (fő), tartalék: `carodeorumgame.com`, `carodeorum.hu`.
*Érdemes minél előbb lefoglalni, még a bejelentés előtt — a rövid latin név könnyen elkel.*

---

## 6. Ahol a cím megjelenik a játékban

- **A 4. régió helyszíne:** *Caro Deorum* — a legfrissebb kráter és a zöld szentély (**a végső helyszín**).
- **A katonák káromkodása:** „a *caro* vigyen el" — így lesz a címből élő szó.
- **A Vaskonzílium iratai:** *Edictum Lapidis* — a tiltó rendelet, benne a kő hivatalos nevével.

---

## 7. A projekt neve a fejlesztés alatt

A repó és a munkamappa maradhat **`thegame`**, de ha átnevezed, javasolt: **`caro-deorum`**.
(A repó átnevezésével minden GitHub-link átáll, a régi URL átirányít — nyugodtan megtehető.)


<!-- ============ docs/KONCEPCIO.md ============ -->

# CARO DEORUM — Koncepció és tervezési jegyzet

**Cím:** **CARO DEORUM** (latin: „az istenek húsa”) — a kő birodalmi hivatalos neve; alcím: *Só és vas*. Részletek: `TITLE.md`
**Korszak:** alternatív **cowboy aranykor** (1800-as évek vége) — a Római Birodalom uralma alatt, gőz-technológiával (steampunk). Autók még nincsenek: **ló, gőzvasút, gőzhajó**.
**Műfaj:** 2D **izometrikus**, **fekvő képernyős** akció-RPG (monster hunter), mobilra
**Hangulati képlet:** Hades vizuális nyelve × The Witcher szerződéses szörnyvadászata × RDR2 vadnyugat × római birodalom × steampunk horror
**Főhős:** **Vesper Crane** („Varjú”) — a játékos karakter
**Motor:** Godot 4.7 (vagy 4.6.1+)

> Kapcsolódó: **`FOKULDETESEK.md`** · **`NEVEK_ES_SZORNYEK.md`** · **`kontroll_es_hud_fekvo.png`** (fekvő HUD) · **`zold_filter_demo.png`** + **`godot/green_filter.gdshader`** · **`paletta.png`** · **`koncepcio_galeria.html`**

---

## 1. Logline

> A Római Birodalom uralta alternatív vadnyugaton — ahol a mágiát évszázadokkal ezelőtt betiltották,
> és az emberiség a gőzbe kapaszkodik — **Vesper Crane** és két vadásztársa megbízást kap egy
> birodalmi kémtől: találják meg a fiút, **Lucianus Weirt**, és adják át a megbízónak.
> **A fiú az utolsó élő mágus — kő nélkül. Az apja pedig az, aki a Nagy Mágusháborút kirobbantotta,
> és aki négyszáz éve minden szörnyet megalkotott.**

---

## 2. A világ rendje

### 2.1 Az idővonal

| Kor | Esemény |
|---|---|
| Ókor | Meteorzápor (**a Nagy Zuhanás**) → **égkő** a földön. A kő nyakláncon (lassú, biztonságos) vagy **bőr alá varrva** (erős, de elmebajhoz vezet) |
| Ókortól | Aki követ varratott a testébe, **több száz évig él** — cserébe **nem lehet gyereke** |
| **A Nagy Mágusháború (14–15. sz.)** | **Menenius indította el.** Mágusok és emberek háborúja. Az emberek nyertek. |
| A **Vaskonzílium** (*Edictum Lapidis*) | **Az égkő birtoklása és használata főbenjáró bűn.** Az emberiség a **tudományra és a gőzre** fordul. |
| 16–18. sz. | Gőzkorszak. Amerika **többnyire római gyarmat** lesz. |
| **A jelen (~1880)** | Hollowmier és a többi gőzváros virágzik, a **Legio Rail** szeli a kontinenst. A szörnyek elszaporodtak — a Birodalom „fertőzésnek" nevezi őket, és fejpénzt fizet. |

### 2.2 A tiltás — és amiért a játékos sem használhat követ

**Az égkő tilos.** A birtoklásáért akasztófa jár, a használatáért máglya.

- A Birodalom **hivatalosan nem hisz a mágiában** — a szörnyek „betegségek". Ez kényelmes hazugság:
  a hatóság tudja az igazat, de nem ismerheti el, mert akkor el kellene ismernie, hogy a tiltás nem működik.
- A vadászok ezért **illegális-közeli** lények: nélkülük nem lehet élni, velük nem lehet együtt élni.
- **A vadászok tudása (ezüst, karó, só és vas, a név kimondása) babonának számít a tudomány korában** — mégis ez az egyetlen, ami működik.

> **A játékos soha nem használ követ.** Nincs korrupció-mérő, nincs tiltott erő. Amije van:
> **potion, fegyverek és tudás** (a bestiárium és a felkészülés). A mágia a világban van jelen —
> az ellenségekben, a szörnyekben és a rejtélyekben —, nem a játékos kezében.

#### A kő három neve — és a játék címe

| Ki mondja | Hogy hívja | Megjegyzés |
|---|---|---|
| **A Birodalom (hivatalos latin)** | ***caro deorum*** | „az istenek húsa" — a törvény és a Vaskonzílium iratainak nyelve. **Ez a játék címe.** |
| **A katonák (szleng)** | ***istenhús*** | a latin tükörfordítása; a légiósok lerövidítették |
| **A vadászok (szleng)** | ***vérkő*** | ők nem tudnak latinul; arról nevezték el, amit tesz |


### 2.3 Steampunk — a tudomány mint birodalmi vallás

| Elem | Szerep |
|---|---|
| **Gőz-akvadukt** | A római vízvezetékeket gőzvezetékké alakították: sárgaréz szelepek, nyomásmérők, sziszegő gőz a város fölött |
| **Legio Rail** | Emelt pályás gőzvasút — **a fast-travel**, és ürügy, hogy a világ zónákra tagolódjon |
| **Gőznegyed** | Katránházak, gyárak, munkásnegyedek, korom |
| **Mechanicus kaszt** | A tudós-mérnökök rendje — ők adják a vadászok legális eszközeit |
| **Aether-detektor** | Sárgaréz műszer: **a tiltott mágia nyomait** méri. Vesper első számú eszköze |
| **Gőz-gauntlet, mechanikus protézisek** | Sárgaréz, szelep, nyomásmérő — sérült vadászok és katonák |
| **Nincs autó** | Helyette: lovak, szekér, gőzvasút, gőzhajó |

---

## 3. A fő rejtély: a fiú és az apja

**Ezt a játék elején nem lehet tudni — a játékos csak a nyomokat gyűjti.**

### 3.1 Lucianus Weir — „Luc”

- **A neve:** Lucianus (latin: a *lux* = fény szóból — világos, éles elme; az ókori Lucianus a szellemes intellektus jelképe). A vadászok röviden **„Luc”** néven szólítják.
- **Varázsereje van, de nincs benne kő.** Ez évszázadok óta nem történt meg: a kővel élő mágusok nem tudnak gyereket nemzeni, a nem-mágusok pedig nem tudnak varázsolni.
- Luc tehát **nem született: megalkották.** Az apja négyszáz év alatt minden próbálkozása kudarc volt — Luc az első siker, és az ára egy élet volt (az anyjáé).
- Emiatt **ő a legértékesebb lény a kontinensen**: belőle nem lehet „csak" egy új mágus, hanem egy **mágikus vérvonal** — nemzedékek, akik nem halnak meg száz év alatt, és nem őrülnek meg a kőtől.

### 3.2 Valerius Menenius, a Vén Kígyó — a végső ellenség

- **A legnagyobb mágus, aki valaha élt.** Testébe **több követ** varratott — négyszáz éve él.
- **Ő robbantotta ki a Nagy Mágusháborút**, és ő vesztette el. Az emberek a kövek betiltásával válaszoltak.
- Azóta **mágia és tudomány keverékével alkotja a szörnyeket**: zombik, gólemek, az alkimista, a menyasszony, a fejnélküli lovas — a legtöbb „szörnyeteg" az ő műhelyéből szabadult el.
- **A polgári álcája: Dr. Asher Blackwood**, a *Blackwood Steamworks* tulajdonosa Hollowmier Gőznegyedében.
- **A gyomros:** a vadászok **pont tőle vásárolják a felszerelésüket** — az aether-detektort, az ezüst-bevonatot, a gőz-gombokat. A mecénás, aki a Mechanicus-rendet is pénzeli, az, aki a szörnyeket gyártja.

### 3.3 A birodalmi kém — aki adta a megbízást

- **Iulia Severa ügynök**, a Birodalmi Cursus (a hírszerzés) embere. Utazó fényképésznőnek adja ki magát.
- Ő adja a vadászoknak a megbízást: *„Találjátok meg a fiút, élve, és hozzátok el."* A papíron ez egy egyszerű szerződés.
- **LEZÁRVA (2026-09-23): Severa végig a Birodalomé.** A Birodalmi Cursus ügynöke; Lucot **élve, fegyver-alapnak** kellett átadnia a Birodalomnak. A vadászok **megbízható, senkivel sem kapcsolatban lévő civilek**, akiket senki sem gyanúsít — pontosan ezért őket használta eszközként. (Részletek: `FOKULDETESEK.md`, S17/S20.)

### 3.4 A csattanók sorrendje (a játék felépítése ezt szolgálja)

| Felvonás | Amit a játékos hisz | Amit valójában |
|---|---|---|
| I. | Egy elrabolt gyereket kell megkeresni | Luc nem elrabolt: **elment** valakiért |
| II. | A szörnyek természeti csapások | **Mind ugyanabból a műhelyből** származnak; az aether-detektor „véletlenül" mindig a helyes irányba mutat |
| III. | A megbízó a Birodalom | **Igaza van a játékosnak:** Severa végig a Birodalomé (Cursus) — bebizonyosodik az S17-ben, kiteljesedik az S20-ban |
| IV. | A gyerek apja halott | **Él, négyszáz éves, és Hollowmier legbefolyásosabb embere** |
| V. | Át kell adni Lucot a megbízónak | **Nem adják át** — sem Meneniusnak, sem a Birodalomnak: a vadászok emberként védik meg (egy befejezés) |

---

## 4. A három vadász

**A játékos: Vesper Crane.** A tábortűznél **két férfi vadász** ül — hárman alkotják a csapatot.

| | **Vesper Crane** — *„Varjú”* (**játékos**) | **Aurel Mercer** | **Gaius „Vén Medve” Thorne** |
|---|---|---|---|
| Kor / jelleg | fiatal nő, fürkésző, visszafogott | fiatal férfi, karizmatikus, pimasz | idős férfi, nehéz testű, sebhelyes |
| Eredet | orvos lánya, a családja kitagadta | vándorcirkusz gyereke, eladták a vadászoknak | katona-dezertőr |
| Fegyver | **gladius + puska a hátán; 2 revolver + kés az övén** | iker revolver + sörétes | sörétes + potion-öv + sárgaréz gőz-lábsín |
| Szakterület | **nyomkövetés, bestiárium, aether-detektor** | **harc, fegyverek, reflex** | **főzetek, ellenszerek, a régi babona** |
| Ad a játékosnak | — (ő a játékos) | fegyver-fejlesztés, ütéskombók | potion-receptek, bevonatok, ölésmódok |
| Titka | **hallja a szellemeket — és hazudik róla** | az apja mágus volt | **ő ölte meg Aurel apját 30 éve** |

> **A tábortűz drámai magja:** Thorne és Aurel között ott van egy meg nem beszélt gyilkosság.
> Vesper az, aki összerakja a darabokat — és közben a saját titkát is rejtegeti.
> A tűz drámai íve: nyugodt munka → feszültség → hallgatás → szembesítés.

## 5. A világ szerkezete — 4 régió, 88 küldetés

A világ **négy régióra** oszlik. A régiók között **csak a Legio Rail gőzvonatával** lehet közlekedni:
**jegy kell hozzá**, és a járatok **nappal indulnak** (éjszaka a szerelvény nem hagyja el az állomást).

| # | Régió | Szint | Helyszínek | Szörnycsaládok | Csúcspont |
|---|---|---|---|---|---|
| **1** | **Hollowmier és külterülete** | 1–5 | Hollowmier (7 negyed), Kráter-domb, kikötő, külterületi tanyák | zombi, vámpír-szolga, kísértet, gólem (prototípus) | a Kráter-domb őre (mini-boss) |
| **2** | **Blackbriar · Verhollow · Needle Ridge** | 5–10 | szénégető erdő, bánya- és kohóváros, sziklahegy-hát | farkasember, zombi, gólem, kísértet, alkat | **VÉRNÁSZ ★** |
| **3** | **Sorrow's Reach · A Hidak · Gallowmere** | 8–14 | mocsaras folyófalu, híd és komp, kápolna és temető | vámpír, kísértet, szellem, léleklámpás | **FEJNÉLKÜLI LOVAS ★** (3 fázis) |
| **4** | **Lapides Ululantes · Caro Deorum** | 12–18 | a tiltás kőoszlopai, zarándok-tábor, a legfrissebb kráter | múmia, gólem, alkat, zombi (mélység) | **VALERIUS MENENIUS ★★** |

**A vonal rejtélye:** a Legio Rail utolsó szakaszát — a zarándokvonalat a kráterig — **Blackwood építette**.
A gőzvasút nem a polgárok kényelmét szolgálja: **a köveket szállítja**. Ez a IV. felvonás egyik csattanója.

### 5.1 22 küldetés régiónként — a recept

| Típus | Darab | Mi ez |
|---|---|---|
| **Történet** | 5 | a főszál; soha nem ismételhető, egyedi helyszín és párbeszéd |
| **Tábla** (ismételhető) | 8 | Aggie kocsmájából vagy a szerződés-tábláról; a grind alapja |
| **Vizsgálat / mentés** | 4 | harc nélküli vagy részleges harc: nyomolvasás, NPC-k kimentése |
| **Lucot / legendás** | 3 | nehezebb variáns, crafting-anyag jutalommal; a bossok előszobája |
| **Karakter** | 2 | a tábortűz-párbeszédek, a vadászok múltja, Vesper naplója |
| **Összesen** | **22** | négy régió = **88 küldetés** |

**A teljes adatbázis: `quests.csv`** — 88 sor, minden sorban a régió, a küldetésadó NPC, a szörny,
az **ölésmód**, a **felkészülés**, a jutalom, az ismételhetőség és az ajánlott szint.
A 20 főküldetés kézzel írt lánca: **`FOKULDETESEK.md`** (S01–S20). Ez a fájl **közvetlenül betölthető Godotba** (CSV → `Resource`-tábla vagy `Array[Dictionary]`).

### 5.2 Miért ismétlődnek a szörnyek — és mitől nem lesz unalmas

A szörnycsalád **régióhoz kötött, mint az élővilág**: a mocsárban vámpír és kísértet van, a bányában
zombi és gólem. Az ismétlés nem lustaság — ez a világ biológiája, és **három dolog menti meg**:

1. **A tudás.** Az első találkozásnál a bestiárium bejegyzést kap (gyenge pont, ölésmód). A másodiknál
   már *tudod*, mit kell tenni → gyorsabb, taktikusabb, élvezetesebb harc. **A játékos fejlődése a valódi jutalom.**
2. **Az elit variáns.** Méret, szín és **egy új képesség** (pl. a bányász-zombi robban, a vérnász-fia ketten támad).
3. **A jutalom.** Ismételt küldetés → ritka crafting-anyag, amit a bossokhoz és a gőz-eszközökhöz kell.

> **A "20+ küldetés/régió" nem ambíció, hanem a szerkezet következménye:** ezt a számot a *típusok*
> adják ki (5+8+4+3+2), nem új szörnyek. Az új szörny drága; az új *körülmény* (helyszín, időpont,
> szint, történet) olcsó — és a játékos ugyanannyit kap.

## 6. A tábortűz — a játék szíve

**Nem bázis, nem építés: egy tűz, körülötte a három vadász, és vándorol veled.**

| Funkció | Mit ad |
|---|---|
| **Potion-főzés** | gyógyító, erő, éjszakai látás |
| **Felkészülés** | ezüst-bevonat, tűzolaj, só-vas, szentelt víz, karó kiválasztása a szerződéshez |
| **Szerződés** | itt olvasod el a megbízást (Severától vagy a szerződés-tábláról) |
| **Párbeszéd** | a három NPC itt ad infót; itt nő a feszültség Thorne és Aurel között |
| **Bestiárium** | a felfedezett gyenge pontok és ölésmódok |
| **Pihenés** | idő múlik, **napszak vált** — éjszaka jönnek a szörnyek; **mentés** |
| **Vendégek** | a küldetésadó NPC-k **kijönnek a tűzhöz** — nem kell a városba visszajárni |

**A tűz mint drámai eszköz, felvonásonként:**
- **I.:** erdőben, nyugodt, mindenki a helyén
- **II.:** falu széle, bánya szája, mocsár — kevesebb élelem, feszültebb párbeszédek
- **III.:** hegyi hágó, vihar — már alig beszélnek egymással
- **IV.:** a tűz körül megjelennek **Luc holmijai** — némán, magyarázat nélkül

> Nulla technológia (nincs építés, nincs NPC-napi rutin), mégis élő: a hub **jön veled**.
> Mobilon ez aranyat ér.

---

## 7. Nézet, képernyő és kamera

- **Izometrikus, fix (nem forgatható) 2:1 kamera.** Mobilon a forgatás drága és zavaró.
- **Fekvő (landscape) képernyő** — ezzel kell tervezni a HUD-ot is: **`kontroll_es_hud_fekvo.png`**
- **Fal-átlátszóság kötelező:** a játékos előtti falak/tetők félig átlátszóvá válnak, különben a karakter eltűnik az épületek mögött.
- **Animáció:** 8 irányos frame-by-frame izometriában öngyilkosság. **Cutout/csontváz** (Spine vagy Godot `Skeleton2D`), vagy 4 irány + tükrözés.
- **A legkritikusabb beállítás:** a karakter **talpa a gyémánt közepére** essen (`TileMapLayer` → `tile_shape = Isometric`, `y_sort_enabled`). Ezt **az első napon**, mielőtt bármit rajzolsz.

---

## 8. Harc, fegyverek és HUD

**Hat fegyver, egy sávon** (a sorrend a játékos igényei szerint: közelitől a távoliig):

| # | Fegyver | Szerep |
|---|---|---|
| 1 | **Gladius** (ezüstözött, római penge) | fő közelharc, 3 ütemű kombó — a szörnyek többségét ez végzi ki |
| 2 | **Balta** | lassabb, nagyobb sebzés, töri a csontot és a pajzsot |
| 3 | **Kés** | gyors, hátulról dupla sebzés; **kegyelmi/lefejező mozdulat** |
| 4 | **Revolver** (ezüst lövedék) | távoli, célzásnál auto-lassítás („vadász-szem"), 6 lövés, utána újratöltés |
| 5 | **Sörétes** | közeli robbanás, lökéshullám — tömeg ellen |
| 6 | **Puska** | nagy hatótáv, pontos, lassú újratöltés — az elit és a boss ellen |

**Vesper felszerelése:** gladius és puska a hátán (átlósan), két revolver és egy kés az övén,
**mellkasán átfutó töltényöv ezüst lövedékekkel**, sárgaréz aether-detektor. **A nyakában nincs kő.**

**HUD (fekvő):**

| Elem | Pozíció |
|---|---|
| Joystick | bal alsó (nagyobb, mert fekvőben van hely) |
| HP-sáv | bal felül, a minimap alatt |
| Minimap | bal felül — **R** = Vigiles, **P** = bolt, **!** = küldetés, **T** = **tábortűz (mozog)** |
| Potik (3) | jobb felül, darabszámmal, gyűrű = töltés |
| Ütések, védekezés, kitérés | jobb alsó, a fő fegyver a legnagyobb |
| **Fegyverválasztó** | **alsó közép — vízszintes 6-os sáv** (fekvőben a köralak helyett; egy húzással végigcsúsztatható) |
| Küldetés-célzó | felső közép (opcionális) |

**Nincs korrupció-mérő** — a játékos nem használ követ.

---

## 9. A zöldes, halloweeni filter

Demó: **`zold_filter_demo.png`** · Shader: **`godot/green_filter.gdshader`**

| Hely | strength |
|---|---|
| nappali Hollowmier | 0.15 |
| este, utca | 0.40 (**a fő hangulat**) |
| erdő, temető | 0.55 |
| mocsár, kráter, legendás zóna | 0.75 |
| boss-harc (fejnélküli lovas!) | 0.60 + lassú pulzálás |

**A tábortűz az egyetlen hely, ahol a filter visszaáll alacsonyra** — a meleg narancs kontrasztja a zöld világgal adja a „hazaértem" érzést.

**Amit ne csináljon:** ne szűrje a HUD-ot és a portrékat; a sebzés-visszajelzés maradjon piros/sárga; színvak-opció és erősség-csúszka kell; mobilon filmszemcse 0.0.

---

## 10. Costume design — cowboy aranykor + Róma

| Ki | Visel |
|---|---|
| **Városi rendőr (Vigiles)** | hosszú bőrkabát, karimás kalap réz sas-jelvénnyel, vörös öv, **csillag alakú réz jelvény sassal**, mélyen hordott revolver |
| **Birodalmi katona** | sötétkék lovas-ing vörös szegéllyel, fekete nadrág, csizma sarkantyúval, vörös nyakkendő, **mellre varrt hímzett sas-jelvény**, karabély |
| **Császári testőr (Praetoriani)** | fekete bőrkabát arany sas-hímzéssel, bőr vállköpeny arany rojttal, fekete kalap díszes réz sassal, fehér kesztyű, kard és iker revolver, **sárgaréz gőzcsövek** a kabát hátán |
| **Vadászok** | kopott duster, karimás kalap, vörös nyakkendő, töltényöv; Vespernél **varjútoll-köpeny** és gladius |

A római jelek **felvarrt, hímzett jelvények** (sas + SPQR), nem ókori páncél.

---

## 11. Scope — a reális út

**A Legio Rail a barátod:** a gőzvasút indokolja, hogy a világ **zónákra** tagolódjon, és a vasút a fast-travel.

1. **Vertical slice (2–4 hónap, 1–2 fő):** Hollowmier utcája + egy külterületi major, a vérfarkas-szerződés (= a tutorial, S01), a harc, a HUD, a tábortűz — Androidon, fekvő módban.
2. **Egy régió (6–10 hónap):** az **1. régió teljes** (Hollowmier + külterület, 22 küldetés, 1 mini-boss), napszak, tábortűz, gőzvonat.
3. **Nagy játék:** a 2–4. régió (regionális szörnycsaládokkal), a Menenius-szál teljes kibontása, egy befejezés (Luc védelme).

**Ne, elsőre:** lovaglás, úszás, teljes időjárás, NPC-napi rutin, forgatható kamera, szinkronhang, autók.

**Igen, elsőre:** 1 szörny teljesen kidolgozva · olyan harc, ami üres szobában is élvezetes · a 3 potion · a talp-pozíció az izometrikus rácsban · 30–60 FPS és 15 perces hőteszt.

---

## 12. Lezárt döntések és maradék nyitott kérdések

1. **Severa:** ✅ LEZÁRVA — végig **a Birodalomé** (Birodalmi Cursus); Lucot fegyver-alapnak kellett átadnia.
2. **Luc sorsa:** ✅ LEZÁRVA — **a vadászoké (ember)**: megtagadják az átadást (S20, egy befejezés).
3. **Vesper** elmondja-e, hogy hallja a szellemeket — és mit jelent ez Luccal, aki maga is „tiszta" mágia?
4. **Aurel** megtudja-e, hogy Thorne ölte meg az apját — és mit tesz?
5. **Menenius:** ✅ LEZÁRVA — **tiszta főgonosz**, nincs tragikus apa-felmentés.
6. **Főküldi-szerkezet:** ✅ LEZÁRVA — szigorúan lineáris S01→S20, részlet: `FOKULDETESEK.md`.


<!-- ============ docs/NEVEK_ES_SZORNYEK.md ============ -->

# Nevek, helyszínek és a szörny-küldetések rendszere

**A JÁTÉK CÍME: CARO DEORUM** (latin: „az istenek húsa") — a kő birodalmi hivatalos neve.
A vadászok szlengben „vérkőnek”, a katonák „istenhúsnak” hívják.
Részletek: `TITLE.md`.

*Korszak: a cowboy aranykor (1800-as évek vége) — Római Birodalom, gőz-technológia.
A kő (égkő) használata **főbenjáró bűn** a Vaskonzílium óta. Autók nincsenek.*

**A korszak kulcsa:** nem napóleoni kor. Cowboy-kalap, frakk, töltényöv, sarkantyú, lovak és gőzvasút —
a Birodalom jelvényeivel (felvarrt, hímzett sas és SPQR). Ókori páncél nincs, a márvány a
városépítészetben jelenik meg.

---

## 1. Névadási elvek

| Réteg | Szabály | Példa |
|---|---|---|
| **Római hivatalos** | latin, hivatalnoki | *Colonia Corvina*, *Praetor*, *Vigiles* |
| **Telepes / angol** | puritán vagy ó-angol, dísztelen | *Hollowmier*, *Blackbriar*, *Gallowmere* |
| **Bennszülött** | törzsi, a Birodalomtól független | *Kharis*, *Vetchet*, *Owasco-völgy* |
| **Vadász becenév** | tárgyias, kemény, egy szó | „Vén Medve”, „Varjú”, „Prédikátor” |
| **Szörny-név** | a szörnyeknek is legyen nevük! | *„Vérnász”, „Karmazsin asszony”, „Adam Vale”* |

> A szörnyek ne névtelenek legyenek: az „egy farkasember” senkit nem érdekel —
> *„a briari Owen Barlow, aki nappal családapa”* igen.

---

## 2. A szereplők

### A vadászok (hárman)

| Név | Ki ő |
|---|---|
| **Vesper Crane** — *„Varjú”* | **A JÁTÉKOS.** Fiatal nő, orvos lánya, a családja kitagadta. Nyomkövetés, bestiárium, aether-detektor. **Titka: hallja a szellemeket.** |
| **Aurel Mercer** | Fiatal férfi, karizmatikus mesterlövész. Iker revolver, sörétes. **Titka: az apja mágus volt.** |
| **Gaius „Vén Medve” Thorne** | Idős férfi, nehéz testű, sebhelyes. Sörétes, potion-öv, sárgaréz gőz-lábsín. **Titka: ő ölte meg Aurel apját 30 éve.** |

### A fő rejtély szereplői

| Szereplő | Ki ő |
|---|---|
| **Lucianus Weir** — „Luc” | **A fiú.** Van varázsereje, de **nincs benne kő** — évszázadok óta az első. Nem született: **megalkották.** |
| **Valerius Menenius** — „a Vén Kígyó” | **A végső ellenség. A fiú apja.** A legnagyobb mágus, aki valaha élt; **ő robbantotta ki a Nagy Mágusháborút**, és ő alkotja a szörnyeket mágiával és tudománnyal. Több kő van a testébe varrva: **négyszáz éve él.** Polgári álcája: **Dr. Asher Blackwood**, a *Blackwood Steamworks* tulajdonosa — aki a vadászok felszerelését is gyártja. |
| **Iulia Severa ügynök** | **A birodalmi kém**, aki a vadászoknak a megbízást adta. Utazó fényképésznőnek adja ki magát. A játék elején senki sem tudja, kinek dolgozik — **LEZÁRVA: végig a Birodalomé (Birodalmi Cursus)**; Lucot fegyver-alapnak kellett átadnia a Birodalomnak. |
| **A fiú anyja** | Csak emlék és egy név: **Maren**. Az ő életébe került Luc. |

### NPC-k, akik küldetést adnak

| Név | Hol | Szerep | Témája |
|---|---|---|---|
| **Cato Vint** | Hollowmier, hullaház | a halottak ismerője | zombik, holttestek, boncolás |
| **Father Bram** | Gallowmere kápolna | pap, aki hisz a szellemekben | szellemek, eltemetés, szertartások |
| **Old Mam Rachel** | Sorrow's Reach mocsár | javasasszony, potion-mester | átkok, léleklámpás, mérgek |
| **Wend Fisk** | Blackbriar szénégető | félénk favágó | farkasember-nyomok |
| **Tribune Livia Corvina** | Hollowmier, Vigiles | birodalmi rendőrtiszt | szerződések, a tiltás betartatása |
| **Isolde Karr** | Hollowmier, Gőznegyed | **mechanica** | a steampunk felszerelés, „a legális erő” hangja |
| **Kharis** | vándorló kereskedő | a Vetchet népének utolsója | sírok, a kő eredeti szertartása |
| **Aggie Dow** | Hollowmier, Saloon-negyed | kocsmáros | pletykák, új szerződések a térképen |

### Szörny-szereplők, akiket nem kell megölni

| Név | Ki ő |
|---|---|
| **Adam Vale** | Az alkimista teremtménye (Frankenstein). Beszél, emlékszik — segítséget kér. |
| **Ada** | A menyasszony. Fél, és nem akar bántani senkit. |
| **Owen Barlow** | A briari farkasember — nappal családapa. |
| **Silas Gray** | Az a katona, aki lelőtte Charon Walsh-t. Az átok őt is üldözi. |

---

## 3. A világ szerkezete — 4 régió

A régiók között **csak a Legio Rail gőzvonatával** lehet közlekedni (jegy kell; nappal indulnak).

| # | Régió | Szint | Mi van benne | Csúcspont |
|---|---|---|---|---|
| 1 | **Hollowmier és külterülete** | 1–5 | a város 7 negyede, Kráter-domb, kikötő, tanyák | a Kráter-domb őre |
| 2 | **Blackbriar · Verhollow · Needle Ridge** | 5–10 | szénégető erdő, bánya és kohó, sziklahegy-hát | **VÉRNÁSZ ★** |
| 3 | **Sorrow's Reach · A Hidak · Gallowmere** | 8–14 | mocsár, híd és komp, kápolna és temető | **FEJNÉLKÜLI LOVAS ★** |
| 4 | **Lapides Ululantes · Caro Deorum** | 12–18 | a tiltás kőoszlopai, zarándok-tábor, a friss kráter | **VALERIUS MENENIUS ★★** |

**22 küldetés régiónként** (5 történet + 8 tábla + 4 vizsgálat/mentés + 3 elit/legendás + 2 karakter),
négy régióban **88 küldetés**. A teljes adatbázis: **`quests.csv`** · a térkép: **`regio_terkep.png`**.

---

## 4. A helyszínek

**A város — NAGY VÁROS, hét negyeddel: HOLLOWMIER** (hivatalosan *Colonia Corvina*)

| Negyed | Hangulat | Mi van itt |
|---|---|---|
| **Saloon-negyed** | sár, olajlámpás, zongora, kártya | Aggie kocsmája, szerződés-tábla, pletykák |
| **A Fórum** | fehér márvány a sárban | Praetor palotája, bíróság, Vigiles-parancsnokság |
| **Gőznegyed** (*Vicus Vaporis*) | zúgás, gőz, korom | katránházak, gyárak, **Blackwood Steamworks**, Legio Rail pályaudvar |
| **Az Akasztófa-tér** | üres, szél fúj | kivégzések, tiltott kő-kereskedők, a vadászok munkaterülete |
| **A Kikötő** | köd, hajókürt | csempészek, gőzhajók |
| **A Kráter-domb** | zöld ragyogás | a tiltott meteor-kráter szentély, római zarándok-tábor |
| **A régi negyedek** | téglaházak, sűrű lakosság | őslakos, afrikai és kínai közösségek |

**A négy falu:**

| Falu | Hangulat | Szörnye |
|---|---|---|
| **BLACKBRIAR** | szénégető telep, korom, kivágott erdő | farkasember |
| **SORROW'S REACH** | félig víz alá került folyófalu, mocsár | vámpír, léleklámpás |
| **GALLOWMERE** | folyami átkelő, kápolna, régi temető, komp | szellemek |
| **VERHOLLOW** | bánya- és kohóváros, vörös izzás | zombik, gólem, az alkimista |

**Vadvidék:**

| Név | Mi van ott |
|---|---|
| **NEEDLE RIDGE** (Tűgerinc) | a legendás **Vérnász** vadászterülete |
| **A HIDAK** | a Gray-híd és a komp — **a fejnélküli lovas** köröz itt |
| **LAPIDES ULULANTES** (Üvöltő Kövek) | a Vaskonzílium kőoszlopai — a tiltás színhelye |
| **CARO DEORUM** (Az Istenhús) | a legfrissebb kráter, zöld szentély — a végső helyszín |

---

## 5. A szörnyek és a küldetéseik

**Az alapelv: minden szörnyet máshogy kell megölni — ahogy a legendák tartják.**
Ez ingyen ad tartalmat: nem kell új csapás-animáció, csak új **szabály**.

### 5.1 A szerződés-tábla (válogatás a 88-ból)

| # | Szörny | Hol | Ki adja | **Az ölés módja** | Mit tanít meg |
|---|---|---|---|---|---|
| 1 | **Vérfarkas** — a major farkasa | Hollowmier külterülete | Cato Vint | **Ezüst golyó és penge** — a tűz csak gyorsítja | **A TUTORIAL (S01)**: mozgás, gladius, ezüst revolver, blokk/dodge, potion |
| 2 | **Zombi** — munkás-holt | Verhollow bánya | Cato Vint | **Lefejezés** — a fej nélküli test tovább jár | lefejezés-szabály (az S01 utáni tábla-küldetésekből) |
| 3 | **Léleklámpás** | Sorrow's Reach | Old Mam Rachel | **Eloltani** — vízzel vagy sárral | célzás, tárgyhasználat, lopakodás |
| 4 | **Farkasember** — Owen Barlow | Blackbriar | Wend Fisk | **Ezüst** — golyó *és* penge; a tűz csak gyorsítja | dodge-időzítés, felkészülés, holdfázis |
| 5 | **Szellem** — a megégetett nevek | Üvöltő Kövek | Father Bram | **Só, vas, és a neve kimondása** — elbocsátani, nem elpusztítani | nyomolvasás, döntés |
| 6 | **Múmia** — Kópharisz | a sírhalom | Kharis | **Az amulett eltávolítása** — a test megáll | körbejárás, gyenge pont, csapdák |
| 7 | **Gólem** — agyag-katona | Verhollow kohó | Isolde Karr | **A mágikus pecsét elpusztítása** | irányított célzás, mobilitás |
| 8 | **FEJNÉLKÜLI LOVAS** — Charon Walsh | **A HIDAK** | Father Bram | **Előbb megállítani** (templomi harang, szentelt föld, só-vonal), **utána ezüst pengével** (gladius) leütni. Amíg lovon ül és a lámpása ég, **sérthetetlen.** | boss-harc: fázisok, környezet-használat, a harang |
| 9 | **Vámpír** — lobogósok | Sorrow's Reach | Aggie Dow | **Karó a szívbe** + ezüst + nem szabad belépnie a küszöbön | napszak, szűk terek, fény |
| 10 | **Az alkimista** | Verhollow labor | Adam Vale | **Villám** és a szív — vagy a varratok elvágása | beszélgetés, csapdák, erkölcsi döntés |
| 11 | **A menyasszony** — Ada | Verhollow kripta | Adam Vale | **Az ezüst-kötés elvágása** | párharc: védd meg, ne öld meg |
| 12 | **Vérnász** ★ | Needle Ridge | Vén Medve Thorne | **A testébe varrt kő kivágása** — ezüst nem hat rá | kombinált boss, minden gomb |
| 13 | **Karmazsin asszony** ★ | régi villa | Iulia Severa | **Napfény, ezüst, a meghívás megtagadása** | napszak-tervezés, boss-fázisok |
| ★ | **Valerius Menenius** | Caro Deorum | — | **A saját kövei ellene fordítása** — négyszáz év terhét visszaadni | végső boss, egy befejezés (Luc védelme) |

### 5.2 A fejnélküli lovas — miért jó boss?

- **Nem győzhető le pusztán sebzéssel.** Három fázis:
  1. **A hajsza** — a lovas végigvágtat a hídon; a játékos csak kitérni tud, miközben keresi a harangkötelet.
  2. **A megállítás** — meghúzza a gallowmere-i kápolna harangját: a ló megbokrosodik, a lovas leveti a lámpást.
  3. **A vég** — amíg a lámpás ég, sérthetetlen; el kell oltania (sár/víz), és ezüst pengével (gladius) végezni vele.
- **A lore:** Charon Walsh komp-üzemeltető volt; Silas Gray katona lőtte le egy vita miatt. Az átok nemcsak Walsh-t, **Gray-t is** üldözi — a küldetés végén a játékos dönthet, hogy Gray-t is megmenti-e.

### 5.3 A családok (variáns-logika)

| Család | Alap | Lucot | Legendás |
|---|---|---|---|
| Zombi | munkás-holt | bányász-őr | a Verhollow-i mélység |
| Farkasember | barlow-i falka | „Vérnász fiai” | **Vérnász** |
| Vámpír | lobogós szolga | udvartartás | **Karmazsin asszony** |
| Kísértet | léleklámpás, sír-madarak | boszorkány-szellem | a megégetett nevek kórusa |
| Sír-őr | múmia-őrök | Kópharisz | a Vetchet király sírja |
| Élettelen | agyag-katona | kohó-őr | a pecsétes óriás |
| Kísérlet | szökevény-alkat | a menyasszony | **az alkimista** |

> 7 család × 3 szint = 21 ellenség, de csak **7 csapásmintát** kell megtervezni.
> Az elit és legendás variáns: méret, szín, egy plusz képesség. Mobilon ez a reális út.

### 5.4 A vadászat ritmusa (Witcher-érzés)

1. **Szerződés** — Severától vagy a tábláról.
2. **Nyomolvasás** — a helyszínen 2-3 tény (holttest, kaparás, tanú), aether-detektorral.
3. **Felkészülés a tűznél** — ezüst, tűzolaj, só-vas, karó, víz kiválasztása. **A rossz felkészülés nem kudarc: 3× hosszabb harc.**
4. **A vadászat** — a szörny viselkedése a nyomoktól függ.
5. **Döntés** — a végén néha nem az a kérdés, hogy meg tudod-e ölni, hanem hogy **meg kell-e**.

---

## 6. A tutorial — az első szerződés (a vérfarkas)

| Szakasz | Mit mutat be | Hogyan |
|---|---|---|
| Hollowmier, hullaház | joystick, kamera | sétálj Catóhoz; ő adja a szerződést és az első potion-receptet |
| Major udvara | gladius, ezüst revolver | célzásnál „vadász-szem" lassítás; az ólomgolyó lepattan — **csak az ezüst sebzi** |
| Istálló | blokk és kitérés | a vérfarkas gyors támadása — ki kell védeni / elkerülni |
| Erdőszéli nyomok | aether-detektor, nyomolvasás | kaparás és szőr vezet a fészekhez; holdfázis (szürkület) |
| A fészek | **az ezüst szabálya** + potion | félidőben irányított potion-használat; záróütés ezüst gladiussal |
| A tábortűz | a hub megnyílik | itt ismered meg Aurelt és Thorne-t |
| Szerződés-tábla | a világ megnyílik | három új szerződés (köztük az első zombi-tábla: lefejezés-lecke) |

> A tutorial nem külön pálya, hanem **maga az első szörny** — elegánsabb és olcsóbb.

---

## 7. A zöldes filter

- Demó: **`zold_filter_demo.png`** · Shader: **`godot/green_filter.gdshader`**
- Erősség helyszínenként: nappal 0.15 · este 0.40 · erdő/temető 0.55 · mocsár/kráter 0.75 · **boss-harc 0.60 + lassú pulzálás**
- A **tábortűznél visszaáll 0.15-re** — ez adja a „hazaértem" érzést.
- **Ne szűrd át** a HUD-ot, a portrékat és a dialógus-hátteret; a sebzés-visszajelzés maradjon piros/sárga; színvak-opció és erősség-csúszka kell.

---

## 8. Lezárt döntések és maradék nyitott kérdések

1. **Severa:** ✅ LEZÁRVA — végig **a Birodalomé** (Birodalmi Cursus),
   Lucot fegyver-alapnak kellett átadnia.
2. **Luc sorsa:** ✅ LEZÁRVA — **a vadászoké (ember)**: nem adják át
   sem a Birodalomnak, sem Meneniusnak (`FOKULDETESEK.md`, S20).
3. **Vesper** elmondja-e, hogy hallja a szellemeket — és mit jelent ez Luccal, aki maga is „tiszta" mágia?
4. **Aurel** megtudja-e, hogy Thorne ölte meg az apját?
5. **Menenius:** ✅ LEZÁRVA — **tiszta főgonosz**, nincs apa-felmentés.
6. **Főküldi-szerkezet:** ✅ LEZÁRVA — szigorúan lineáris S01→S20 (`FOKULDETESEK.md`).


<!-- ============ docs/FOKULDETESEK.md ============ -->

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
