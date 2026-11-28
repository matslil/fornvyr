# Genomgång av riktåret 1280

Datum: 2026-11-28. Basrevision: `6861fced247a`, atlasens PR-gren. Uppdraget är att dokumentera användarens precisering av riktåret, tillämpa den på befintligt material och lämna en PR. Detta är agentens egen genomgång, inte oberoende historisk expertgranskning eller provspelning.

## Beslut och processändring

Historien ska vara så korrekt som möjligt för 1280. Andra aspekter har lägre krav på exakt årtalsöverensstämmelse. Dokumentation före eller efter året får användas för extrapolering. Där kunskap saknas får rimliga detaljer skapas utifrån platsens och tidens förutsättningar. Kända historiska motsägelser blir inte riktiga genom denna möjlighet till utfyllnad.

Den gemensamma instruktionen finns i [1280 och rimlig utfyllnad](../skills/referenser/1280-och-rimlighet.md). Den nås från AGENTS och arbetsflödena för uppdrag, forskning, värld, regler, granskning och innehållsproducerande verktyg. [WoW-anpassningen](../skills/anpassning.md) dokumenterar motivet. Användarens princip gäller; den konkreta processimplementeringen lämnas till granskning i PR.

Tidigare material tillät redan skapade världsval och vissa senare källor. Bristen var att detta inte gav en gemensam bedömningsregel för årtalet. Några formuleringar i kulturunderlaget kunde dessutom läsas som att saknade belägg spärrade fortsatt gestaltning. De har justerats. Källstatus och rimlighet bedöms nu uttryckligen separat.

## Genomgångens omfattning

Samtliga versionshanterade filgrupper inventerades. Årtal, dateringskrav, källreservationer och historiska anspråk söktes genom dokumentationen; berörda texter lästes tillsammans med sina beroenden. Atlasens samtliga 550 namngivna registerposter och de 67 regionernas vegetationsbeskrivningar gick igenom en redaktionell rimlighetsläsning. Detta är en genomgång av den nya principens konsekvenser, inte en ny källutredning av varje geografisk punkt eller varje påstående.

| Material | Bedömning och åtgärd |
| --- | --- |
| AGENTS, projektdefinition, README och skills | Gemensam princip och upptäckbara länkar införda. Ingen fast tidsmarginal eller generell spärr i väntan på exakt 1280-belägg införs. |
| Kulturunderlag, källförteckning och kulturbeskrivningar | Senare traditioner och breda dateringar behålls med sina begränsningar. Formuleringar om finsk sångtradition, Zimbabwe och mayaritualer förtydligas i underlaget. Den befintliga speltextens skapade magi behöver inte tas bort. |
| Världsunderlag, Mundorkapitlet och magins grund | Premissen om verksamma föreställningar och gruppens frihet efter kampanjstart stämmer med beslutet. Underlaget får tydlig hänvisning till årtalsprincipen. Metafysiken ändras inte. |
| Grundregler, magi, snabbstart, gemensam bakgrund, historiekort och rollformulär | Mekaniken kräver ingen omdatering. Bakgrundsprocessen förtydligar att tidigare händelser ska passa lokal maktordning och känd historia, medan lokala personer, byar och händelser får skapas. Aspektplatser, resurser och formulär påverkas inte. |
| Klockan under vadstället | Den skapade färjan, byn, avgiften och väktarens löfte kan stå kvar. Konflikten bygger på lokalt underhåll, försörjning och ansvar, utan anspråk på en namngiven historisk händelse. Ingen specifik senare tullinstitution förs in. |
| Landsatlas, platsregister och gällande SVG | Fyra poster korrigeras eller förtydligas enligt nedan. Kartans namn, ankarkoordinater och övriga geometri behålls. |
| Regioner, färdleder, vattenunderlag och datamanifest | Breda naturmiljöer, moderna konturer och skapade förbindelser är tillåtna utfyllnader. Inga ändringar följer enbart av saknad exakt datering. Modern geometri är fortsatt inte bevis för dåtidens skogsgräns, strand eller väg. |
| Arkiverad rundkarta, symbolblad, kartinventering och äldre kartgranskningar | Bevaras som daterad historik. Den nya principen gör inte rundkartan till en verifierad återgivning av en viss medeltida karttradition. Atlasens granskningsrapport länkar till denna uppföljning; dess gamla antal skrivs inte om i efterhand. |
| Övriga design- och granskningsunderlag | Tidigare regeljämförelser, kontroller och angivna läsomfattningar behålls. Ett nytt användarbeslut uppgraderar inte äldre källäsning eller gör agentgranskning oberoende. |
| Engineering, dokumentationsbygge, licenser och bidragsvillkor | Årtalet gäller spelinnehåll, inte programversioner eller publiceringsdatum. Inget ändrat byggbeteende eller nya verktyg behövs. AI-redovisningen kompletteras; licenser och erkännanden behålls. |

## Konkreta atlasrättelser

Nya källor, lästa delar och begränsningar finns i [atlasens källregister](atlas/kallor.md). Speltext och SVG innehåller fortsatt inga forskningsreferenser.

| Post | Ändring och skäl |
| --- | --- |
| `italien-roma` | R5 gällde Roma kloster på Gotland, inte Rom i Italien. Den felaktiga källkopplingen ersätts med UNESCO H91. Kartans Rom ändras inte. Rimlighet kan inte ersätta rätt identifiering av källans plats. |
| `nubien-faras` | Ruinsymbol och generell ruinbeskrivning ersätts med stad och katedralmiljö. Nationalmuseets beskrivning av den medeltida staden och målningar från 700–1300-talen ger stöd för kontinuitet kring startåret. R11 anger både detta stöd och att stadens exakta skick 1280 inte är fastställt. |
| `nubien-ghazali` | ”Kloster i utkanten av flodbygden” ersätts med en by vid äldre klosterbyggnader och begravningsplatser. Universitetets datering till 700–1200-talen ger inte ett säkert besked om verksamheten exakt 1280. R12 dokumenterar stödet för den äldre miljön och att den kvarvarande byn är Mundors utfyllnad. Ett litet samhälle vid äldre anläggningar och förbindelser är ett rimligt lokalt val utan att förutsätta fortsatt klosterdrift. |
| Öresund | ”Tullar” ersätts med ”fiske” för att undvika en läsning som den senare Öresundstullen. Lex skiljer införandet omkring 1429 från äldre avgifter vid Skånemarknaden. Rättelsen påstår därför inte att området saknade alla tullar 1280. G-koden behålls. |

Efter kompletteringen har platsregistret **101 H, 9 R, 91 K, 289 G, 55 A och 5 M**, fortfarande 550 poster. Faras och Ghazali lämnar A-listan eftersom konkreta källor har dokumenterats, inte för att den nya principen automatiskt skulle göra dem belagda. R12 belägger inte alla delar av Ghazalis spelbeskrivning. De 55 återstående A-posterna är öppna beläggfrågor, inte en kollektiv underkänd eller godkänd rimlighetsbedömning.

## Befintliga val som kan stå kvar

- **Te Pokohiwi-o-Kupe:** museets intervall omkring 1280–1300 används för bosättning vid kampanjstart. Det är ett rimligt val inom dateringen, inte ett belagt grundläggningsår. Se R1 i [atlasens källregister](atlas/kallor.md).
- **Herefordkartan omkring 1300:** närliggande formspråk får ge inspiration till Mundor utan att alla senare händelser eller byggnader flyttas bakåt. Se [världsunderlaget](varldsunderlag.md) och [det äldre kartunderlaget](kartunderlag.md).
- **Hongcuns kanal och Mjøsas strand:** en belagd senare kanal ska inte läggas in som färdig 1280. En gammal naturlig sjö kan däremot finnas kvar med modern kontur som approximation trots senare reglering. Befintliga rättelser och reservationer i [atlasens källregister](atlas/kallor.md) behålls.
- **Läkanderullar och muntliga traditioner:** senare bevarade föremål och uppteckningar kan bidra till gestaltning, utan att hela den senare traditionen förklaras oförändrad sedan 1280. De lokala avgränsningarna och skapade funktionerna i [kulturunderlaget](kulturunderlag.md) är fortsatt nödvändiga.
- **Namn, terräng och färdvägar:** läsbara namnformer, typiska vegetationsmiljöer och schematiska förbindelser kan användas utan att varje stavning, skogsbryn eller vägkrök är årtalsbestämd. Betydelsefulla hinder, introducerade grödor, nya maktgränser eller senare anläggningar behöver fortfarande särskild kontroll när de berörs.

## Prövning av arbetsflödet

Detta är en skrivbordsgenomgång av instruktionernas konsekvenser, inte ett försök med en oberoende agent.

| Fall | Förväntad tillämpning och resultat av genomgången |
| --- | --- |
| Normalt: belägg strax före eller efter 1280 | Forskning söker relevant kontinuitet; författaren motiverar överföringen i knowledge; granskningen kräver inte ett dokument från exakt årtal. Upptäckbart från både forsknings- och berättelsespåret. |
| Fel: senare grundad institution eller fel ort i källan | En känd motsägelse rättas. Hongcuns kanal och Rom/Roma visar att rimlighetsprincipen inte kan användas för att bortförklara konkreta fel. |
| Lucka: lokal by eller ritual behöver gestaltas | Skapa en platsanpassad detalj och ange i knowledge vad som lagts till. Zimbabwe-formuleringen spärrar inte längre gestaltningen i väntan på ett historiskt ritualrecept. |
| Mindre detalj: kustvik eller läsbar namnform | Tillåt approximation när inget väsentligt historiskt förhållande motsägs. Befintlig källstatus behålls. |
| Undantag: verksam magi, tärningar eller händelser efter kampanjstart | Pröva världens samband respektive regelfunktion; kräv inte historiska belägg för magins verkan eller framtida spelutfall. |
| Verktyg granskar innehåll | Samma innehållsprincip gäller; ett automatiskt krav på exakt 1280-datering vore fel. Byggsystemets moderna komponenter omfattas inte av riktåret. |

## Kontroller och begränsningar

| Kontroll | Metod och resultat |
| --- | --- |
| Dokumentationsbygge | Strikt Sphinx-bygge med `--fail-on-warning --keep-going` i projektets låsta dokumentationsmiljö: 52 dokumentsidor samt söksida och index, totalt 54 HTML-filer. Även den nya instruktionen och denna genomgång ingår. |
| Navigering och publicerad karta | Alla lokala `href`- och `src`-mål i de byggda HTML-filerna kontrollerades, inklusive HTML- och SVG-fragment. Inga saknade mål. Den publicerade atlasen är byteidentisk med originalet. |
| Skills | Skill-creators `quick_validate.py` godkände de sex ändrade SKILL.md-filerna. Länkarna till den gemensamma instruktionen ingår även i bygg- och länkkontrollen. Den beteendemässiga skrivbordsprövningen redovisas ovan. |
| Register, speltext och SVG | Alla 550 namn med svenska parenteser, typer och spelintressen jämfördes mellan register och landslista; kartans 550 titlar och namnetiketter jämfördes mot registret. Faras använder stadssymbolen. Källkoderna har registrerade mål, och A-listans 55 poster stämmer med registret. |
| SVG-struktur och ändringens omfattning | XML-tolkning samt 10 384 unika ID:n och 5 001 interna referenser kontrollerade. Jämförelse med basrevisionen visar endast tre ändrade titlar och ett bytt symbolval; koordinater, etikettplaceringar, vyer och övrig kartgeometri är oförändrade. |
| Bevarade tillgångar och diff | Rundkarta, symbolblad, regionregister, färdleder, kompletterande vatten och datamanifest är byteidentiska med basrevisionen. Diffens blankstegskontroll passerade. |

Nubiens SVG-vy rasteriserades med CairoSVG och granskades visuellt efter symbolbytet. Faras visas som stad och namn samt hänvisningar är läsbara kring de ändrade platserna. Det är en lokal bildkontroll, inte en ny visuell granskning av hela världskartan eller ett test i alla SVG-visare.

Kontrollerna kördes som engångskontroller under arbetet; inget nytt programverktyg införs i repot. Den första registerjämförelsen antog att varje typ kunde versaliseras direkt och stannade på den befintliga koden `oasis`, som korrekt visas som ”Oas”. Kontrollens typöversättning rättades och hela kontrollen passerade därefter; spelmaterialet behövde inte ändras för detta.

Ingen fullständig ny historisk eller språklig faktagranskning av världen har genomförts. De 170 skapade färdlederna har inte var och en prövats mot terräng, säsong och medeltida framkomlighet. Nya exakta statsgränser eller lokala skogsgränser har inte rekonstruerats. Den övergripande rimlighetsläsningen ersätter inte sådana undersökningar, men dessa luckor är inte heller generella hinder för att använda och vidareutveckla Mundor enligt beslutet.
