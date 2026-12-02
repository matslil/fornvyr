# Bokindelning, titelval och flyttgranskning

Datum: 2026-11-28. Basrevision: `5a0f32cd35e2`, main efter merge av atlas- och årtals-PR:erna. Användaren beställde latinska boktitlar, en bedömning av indelningen och därefter en katalog per bok med befintligt spelmaterial flyttat till rätt plats. [Bokindexet](https://github.com/matslil/fornvyr/blob/main/story/bocker/README.md) är läsarens ingång; [processinstruktionen](../skills/referenser/bokindelning.md) styr fortsatt författande och granskning.

Aktuell ändring efter PR #31: **Ars Sacra** ersätter Scientia Religionum; dess äldre text bevaras. [Religionsunderlaget](religioner.md) redovisar titelval och full religionskartläggning. De daterade avsnitten nedan beskriver tidigare beslut, inte den nuvarande bokens omfattning.

## Beslut och tillämpning

Användaren har valt Scientia Mundi, Scientia Gentium och Scientia Religionum och tidigare gillat Ars-titlarna för spel, magi och berättande. Magins två undertitlar förkortas till De Natura och De Usu. Den senaste preciseringen delar varelserna i **Ars Magica — De Creaturis** för magiska eller övernaturliga väsen och **Scientia Creaturarum** för mundana varelser. Det senare namnförslaget är grammatiskt möjligt och används i genomförandet.

Ars Narrandi ingår enligt användarens tidigare gillande av Ars-titlarna. Det ger nio kataloger. Gemensam placering under `story/bocker/`, katalogernas gemena bindestrecksnamn och fördelningen av befintliga avsnitt är agentens implementeringsval. Inget nytt historiskt material, nya varelsearter eller nya spelregler beställs genom själva katalogindelningen. Förslagen till skapade språk i [väsen- och språkunderlaget](vasen-och-sprak.md) blir inte fastställd språkkanon genom flytten.

Ars/Scientia är en redaktionell uppdelning, inte ett latinskt påstående om att ars betyder mystik eller att scientia utesluter magi. Båda bokgrupperna beskriver det som är sant i Mundor. Forskningsbelägg och öppna designalternativ ligger fortsatt här i knowledge.

## Latinska namn

Ordartiklar och böjningsanvisning lästa 2026-11-28:

- [Lewis & Short: scientia](https://alatius.com/ls/index.php?l=scientia), definitionen och exemplen med objektiv genitiv: kunskap och vetande, med genitiv som anger kunskapens föremål.
- [Lewis & Short: creatura](https://alatius.com/ls/index.php?l=creatura), hela den korta ordartikeln: varelse eller skapat ting; ordet anges som senlatinskt. [Allen & Greenough, första deklinationens kasusformer](https://dcc.dickinson.edu/grammar/latin/1st-declension-case-forms), §43: normal genitiv plural på -arum samt dativ/ablativ på -is. Därav **Scientia Creaturarum**, kunskapen om varelserna, och **De Creaturis**, om varelserna.
- [Lewis & Short: natura](https://alatius.com/ls/index.php?l=natura) och [usus](https://alatius.com/ls/index.php?l=usus), betydelserna beskaffenhet respektive bruk/användning, lästa i titeldiskussionen. **De Natura** och **De Usu** kan stå utan en upprepad bestämning *magiae*, eftersom huvudtiteln Ars Magica anger sammanhanget.

Titlarna är valda för Fornvyr och utgör inte en lista över belagda bokverk från 1280. De svenska undertitlarna förklarar läsningen; exempelvis är ”Om dess natur” en kontextuell översättning av De Natura.

## Var materialet hamnade

Alla nedanstående destinationer ligger under `story/bocker/`. Tabellen och granskningen nedan redovisar omorganisationen 2026-11-28. Väktarens placering rättades senare enligt [preciseringen 2026-11-29](#rättelse-äventyrslokala-väsen-2026-11-29). Själva flytten bevarar innehållet utom korta hänvisningar, rubrikanpassningar och bokingångar.

| Tidigare hem | Nytt hem och behandling |
| --- | --- |
| `story/regler/grundregler.md`, `snabbstart.md`, `gemensam-bakgrund.md`, `historiekort.md`, `rollformular.md` | Samma filnamn i `ars-ludendi/`; relativa länkar uppdaterade. |
| `story/regler/magi.md` | Spelreglerna i `ars-magica/magi.md`. Avsnittet ”Tre saker att förstå” flyttat till `ars-magica/tregrunden.md`, med hänvisning från magireglerna. |
| `story/aventyr/klockan-under-vadstallet.md` | `ars-narrandi/aventyr/klockan-under-vadstallet.md`. Väktarens befintliga personblad finns i `ars-magica-de-creaturis/vadstallets-vaktare.md`, med länkar åt båda håll. Äventyrets hemlighet, scener och övriga personer ligger kvar tillsammans. |
| `story/varld/mundor.md` | Kart- och världsintroduktionen i `scientia-mundi/mundor.md`. ”Verkliga under och osäkra förklaringar” finns i `ars-narrandi/moten-och-mystik.md`. ”Historien efter första spelmötet” finns i `ars-narrandi/kampanjens-historia.md`. ”Världens folk och färdvägar” samt ”Magi i vardagen” finns i `scientia-gentium/folk-och-vardag.md`. |
| `story/varld/kulturer.md` | `ars-sacra/traditioner.md`: filens faktiska tyngdpunkt är heliga traditioner och relationer. De 25 numrerade avsnitten och tre ytterligare områdena behålls med samma kunskapskoppling. Avsnittet ”Möten i spel” finns i Ars Narrandis ”Möten och mystik”. |
| `story/varld/landatlas.md` och `story/varld/kartor/` | Samma filnamn under `scientia-mundi/`. Alla tre SVG-original är flyttade utan innehållsändring. `mundor-atlas-1280.svg` är fortsatt gällande; rundkartan förblir arkivmaterial. |
| Inga befintliga fristående artbeskrivningar för mundana varelser | `scientia-creaturarum/README.md` ger boken en ingång och länkar till landskapen. Ingen ny fauna har fabricerats för att fylla katalogen. |

Det finns alltså en bokstruktur, inte nio färdiga böcker. Vid omorganisationen hade De Natura en kort grundförklaring, De Creaturis ett platsanknutet väsen, och Scientia Creaturarum saknade egna artposter. Efter rättelsen 2026-11-29 saknar även De Creaturis egna varelsekapitel. De övriga böckerna återanvänder befintligt material med dess tidigare räckvidd. Väktarens vadställe har inget fastställt läge i den gällande atlasen; flytten ger det inte en påhittad region.

## Fortsatt avgränsning

Världens varelser får sina fysiska egenskaper, särskilda förmågor och utbredning beskrivna i rätt varelsebok. Äventyrsspecifika väsen och individer beskrivs lokalt i äventyret. Kultur och samhälle följer inte automatiskt art eller ras. Folkens språk och samhällen hör till Scientia Gentium; religiösa relationer till Scientia Religionum. Den senare kan beskriva verkliga gudar utan att deras verkan blir mindre övernaturlig.

Regionala beskrivningar av samma grundtyp ska kunna bli lokala varianter med egna egenskaper och utseenden enligt användarens beslut. Historiska skillnader, belägg och beslut om sammanföring dokumenteras i knowledge. Reglernas gemensamma original ligger i Ars Ludendi eller De Usu; bokgränserna får inte ge en varelse eller gud ett parallellt, motstridigt regelsystem.

## Granskning

Kontrollerna avser omorganisationen från basrevisionen ovan, inte en ny granskning av samtliga historiska uppgifter eller spelregler.

- **Innehåll bevarat:** 585 ursprungliga stycken och tabellblock i de tio flyttade Markdown-filerna jämfördes mot de nya bokkapitlen, inklusive de fem utbrutna kapitlen. Kontrollen normaliserade länkadresser och blanksteg samt väktarens ändrade hänvisning till äventyrsscenen. Rubriker och bokingångar granskades separat. Alla ursprungliga textblock återfanns; inga spelvärden ändrades. De tre SVG-originalen jämfördes byte för byte med basrevisionen och är identiska.
- **Dokumentationsbygge:** Både separat Sphinx-bygge och det vanliga kommandot `make docs` passerade med varningar som fel och gav 72 HTML-sidor. De nio bokingångarna, 6 944 lokala länkar och fragment, atlasens samtliga 67 landsvyer och de tre publicerade SVG-filerna kontrollerades. Ett inledande fel i den nya länken till ”Den första scenen” rättades genom att använda källrubrikens svenska fragment; ombygget passerade. Gamla kartfiler finns inte kvar på den tidigare platsen i resultatet.
- **Kunskap och speltext:** spelkapitlen kontrollerades för forskningshänvisningar och konfliktmarkörer. Befintliga källors länkar följer flytten. De utbrutna kapitlen är kopplade till sitt ursprung i [världsunderlaget](varldsunderlag.md); de 25 numrerade traditionsavsnitten och tre ytterligare områdena behåller sin tidigare kunskapskoppling.
- **Processer:** de fyra ändrade SKILL.md-filerna passerade strukturvalideringen. Instruktionerna kan nås från AGENTS och skillindexet. Avgränsningen lästes mot normalfallet eldsalamander/mundant djur, undantaget ett enskilt förtrollat djur, kulturer som inte sammanfaller med arter och ett väsen utan fastställt geografiskt område. Dessa fall kräver varken dubbla spelvärden, påhittade utbredningsområden eller att forskningsunderlag flyttas in i spelböckerna.

Tillfälliga jämförelse- och länkkontroller användes vid granskningen; inget nytt programverktyg ingår i leveransen. Detta är agentens egen omorganisering och kontroll, inte mänsklig språkgranskning, provspelning eller historisk expertgranskning. Processändringarna är förslag för mänsklig granskning.

## Rättelse: äventyrslokala väsen 2026-11-29

Basrevision `0ceb6c155f34`, efter merge av PR #15. Användaren påpekade att Vadställets väktare hör till äventyret och ska beskrivas enbart där. Varelseböckerna ska beskriva varelser som hör till världen, typiskt med anknytning till verkliga världens legender och sägner. Den tidigare placeringen och instruktionens undantag för ett platsanknutet äventyrsväsen var agentens felaktiga tillämpning, inte ett användarbeslut om världens varelser.

Personbladets stycke har återförts till [Personer och krafter i Klockan under vadstället](../story/bocker/ars-narrandi/aventyr/klockan-under-vadstallet.md#vadställets-väktare). Bara länkadressen till första scenen ändras i stycket. Den separata filen i De Creaturis tas bort. Magireglernas exempel ”Invigd hos vadställets väktare” blir ”Invigd hos en flodande”, så det enskilda äventyrsväsendet inte används som allmänt världsankare. Förmågan Vadställets samtal är fortsatt en generell förmåga för kontakt med en vattenanknuten ande; dess namn, funktion och gränser ändras inte.

De Creaturis har tills vidare endast en omslagssida. Bokmetadata, innehållsförteckning och formunderlag pekar dit. Inget ersättningsväsen har skapats för att fylla boken. Projektdefinition, bokindex och berörda skills anger gränsen mellan världens varelser och äventyrets individer; uppdelningen mellan övernaturliga och mundana varelser kvarstår. Underlag och forskningsreferenser stannar i knowledge.

Kontroller utförda av AI-agenten:

- **Pass, textjämförelse:** hela personbladet återfinns i äventyret, identiskt efter normalisering av länkmålet. Äventyret är i övrigt identiskt med basrevisionen efter att den gamla hänvisningen ersatts med personbladet. Ingen spelmekanik har ändrats.
- **Pass, placering:** i spelböckerna förekommer den namngivna väktaren nu endast i äventyret. Den gamla fristående sidan saknas i HTML-resultatet, Sphinx dokumentmängd och sökindexet. Historiken om den felaktiga placeringen bevaras ovan som granskningsunderlag.
- **Pass, byggning och länkar:** rent `make docs` med varningar som fel; 60 HTML-sidor. Samtliga lokala HTML-länkar, bildmål och HTML-/SVG-ankare passerade kontroll. Omslag och fontfiler stämmer med originalen respektive manifestet.
- **Pass, browserprov:** Chromium vid 1440 och 390 pixlars bredd. De Creaturis öppnar omslaget utan dubblerad innehållspost. Äventyrets personblad och länken till första scenen fungerar; inga överströmnings-, HTTP- eller JavaScript-fel rapporterades på de provade sidorna.
- **Processgenomgång:** världens övernaturliga varelse, mundant djur, lokal äventyrsaktör och äventyrsindivid av en redan etablerad varelsetyp har skilda hem enligt instruktionen. Anknytning till legender och sägner anges som normal inriktning, inte som ett nytt absolut beläggskrav för varje detalj.

Detta är en rättelse av placering och instruktioner, ingen ny folkloreforskning, regelbalansering eller mänsklig provspelning. Den konkreta formuleringen av processförtydligandet lämnas för mänsklig granskning i PR.
