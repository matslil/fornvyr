# Bokrevision och tryckutgåvor efter PR #30

## Beställning och avgränsning

Användarens beställning omfattar språkgranskningssteget, böckernas fokus i navigeringen, genomgång av bokplacering, kartskalor, Ars Magica som en bok samt tryckbara omslag och referenser. Basrevision: `c7deda84dbd042067155b7a242b2944f1e1d8574` (merge av PR #30). Arbetet utgår från denna revision och lämnas i en sammanhängande PR. Ingen spelregel balanseras om och inga historiska gränser eller ortlägen flyttas.

## Genomgång av böckernas hem

Kapitelinventeringen omfattar samtliga spelböcker, med kontroll av ansvar, innehållsingångar, överlapp och hänvisningar. Innehåll med flera användningar får hänvisningar mellan böckerna; en kort orientering är inte automatiskt en onödig kopia av en fördjupning.

| Bok efter revisionen | Bedömning och åtgärd |
| --- | --- |
| Ars Ludendi | Grundregler, rollpersonsskapande, exempel och formulär hör kvar här. Magiska tillämpningar hänvisar till Ars Magica. |
| Ars Magica | De tre naturkapitlen och de sex regelkapitlen samlas med en ny läsingång. Den lärda naturprosan och spelarnas regeltext hålls i skilda kapitel. Förmågor och värv behåller sina definitioner. |
| Ars Magica — De Creaturis | Övriga övernaturliga mötesvarelser hör kvar här. Spelbara släkten har redan flyttats till Stirpium; äventyrsväktaren finns lokalt hos äventyret. |
| Ars Narrandi | Spelledarstöd och äventyr behålls. Råden om främmande samhällens perspektiv och spridbar magis följder flyttas hit från Gentiums folkbeskrivning. |
| Scientia Mundi | Världsöversikt, allmänna resvillkor, historia och gemensam atlas behålls. Kort kosmologisk orientering hänvisar till Ars Magicas fördjupning. |
| Scientia Septentrionis | Regionjämförelser, gemensamma färder och grannländernas kapitel behålls. Sveriges fördjupning har redan eget hem. Gotland, Skåne och gränsbygder behandlas efter 1280 års sammanhang, inte dagens Sverige. |
| Scientia Sueciae | Sammanhållen svensk landsbok med vardag, rätt, titlar, yrken, mynt, platser och historia behålls. Regionala jämförelser ger sammanhang utan att flyttas loss från läsarens ärende. |
| Scientia Gentium | Kultur, samhälle och språk behålls. Landsboksförslaget omarbetas till kulturkretsarnas beskrivning; själva planeringen bevaras i knowledge. Spelledarråd flyttas till Narrandi. |
| Scientia Stirpium | Spelbara släkten, människors hembygder och mötesprofiler behålls. Hembygderna ger spelarens utgångspunkt och hänvisar till Gentiums samhällsbeskrivningar; de ersätter inte dessa. |
| Scientia Religionum | Gemensamma traditioner, dyrkan och förpliktelser behålls. Konkreta möten illustrerar traditionerna; gemensam mekanik stannar i Ars Magica. |
| Scientia Creaturarum | Mundant djurliv och mötesprofiler behålls; inget spelbart släkte eller äventyrsspecifikt väsen flyttas hit. |
| Index Verborum | Sakdefinitionerna stannar i sina böcker. Länkarna följer flyttade kapitel och kulturkretsarnas nya rubrik; PDF-utgåvan tillför bok och sida. |

Bokplanens trettiosex benämningar, gemenskaper och skillnader behålls som spelbar kulturorientering. Redaktionella uppmaningar om framtida kapitel ersätts med beskrivningar; den ursprungliga plantexten är bevarad i [landsboksplanen](landsboksplan.md). Detta skapar inga nya böcker eller folkslag.

## Språk och register

[Språkgranskningssteget](../skills/referenser/sprakgranskning.md) nås från AGENTS och skriv- och granskningsflödena. Det kräver läsning mot befintliga definitioner, kontroll av grammatik och idiomatik samt kontextuell bedömning av namn och prepositioner. Ordlistor och byggen ersätter inte genomläsning. Boktitlar och länkar samordnas; äldre historik i knowledge får fortfarande nämna De Natura och De Usu som tidigare böcker.

## Navigering och omslag

Kunskapsunderlag, utvecklingsmaterial och projektvillkor får egna stängda details-element i innehållsnavigeringen. Böckerna syns direkt och deras antal hämtas ur bokmetadata. Tangentbord och inbyggd HTML-funktion räcker; inget JavaScript behövs. Ars Magicas omslag återbrukar De Naturas bild med borttagen undertitel; tidigare omslag bevaras i knowledge. PDF-omslaget fyller A4 genom centrerad beskärning, med bildens proportioner bevarade.

## Kartskalor

76 geografiska SVG-vyer och standardvyn får en egen skalstock längst ner; kartnyckeln är ingen geografisk karta. Projektionen har 140 SVG-enheter per latitudgrad längs den horisontella nord–sydaxeln. Skalorna använder en sfärisk medelradie på 6 371,0088 km: en latitudgrad motsvarar cirka 111,195 km. Längder, vyer och enheter finns i [skalregistret](atlas/skalor.json). Km används för mindre utsnitt; stora avstånd anges i mil med uttrycklig definition 10 km. Detta är kartans moderna avståndsnyckel, inte en historisk milstandard.

Beräkningen följer den sfäriska modellens samband mellan latitud och nord–sydligt avstånd, jämfört med [PROJ:s beskrivning av ekvidistant cylindrisk projektion](https://proj.org/en/stable/operations/projections/eqc.html). Skalorna gäller nord–syd. Öst–västlig skalförvrängning varierar med breddgrad; en enda isotrop skala skulle vara missvisande. Den arkiverade rundkartan har ingen avståndsriktig projektion och får ingen påhittad skala. Den är fortsatt ett historiskt arbetsutkast, inte en karta i spelböckerna. Geometri, platsdata och färdleder är oförändrade.

## PDF-hänvisningar

Bok- och sidangivelser tillförs vid PDF-bygget, från samma kapitellista som HTML. Sidhänvisningarna hämtas med Popplers `pdfinfo -dests` ur de faktiskt renderade PDF-filerna. Hela bokserien byggs tills destinationernas sidnummer är stabila; olösta mål eller utebliven stabilisering stoppar leveransen. Alla bokmål bygger därför en samordnad utgåva. Klickbara hänvisningar inom boken behålls och digitala länkar mellan böcker öppnar fortfarande källtexten på GitHub. Pappersläsaren behöver endast tryckt boktitel och sida.

Publiceringen använder befintliga standardverktyg, Make, Jinja och CSS. Ingen egen Python- eller JavaScript-generator införs. [Sphinx dokumentation om mallar](https://www.sphinx-doc.org/en/master/development/html_themes/templating.html) och [WeasyPrint 70:s dokumentation](https://doc.courtbouillon.org/weasyprint/stable/api_reference.html) kontrollerades tillsammans med lokala CLI-flaggor. HTML och knowledge ingår inte som kapitel i bok-PDF:erna.

## Faktisk kontroll

Kontroller genomförda 2026-12-02:

- HTML-bygget passerar med varningar som fel. Genomgång av 227 byggda HTML-sidor och 68 006 lokala hänvisningar ger inga saknade filer eller fragment. Tolv omslag och sju typsnitts-/licensfiler stämmer med originalens kontrollsummor.
- Webbläsarkontroll visar tolv böcker, tre stängda stödgrupper och fungerande tangentbordsväxling. Startsidan har ingen horisontell överströmning vid 390 pixlars bredd. Det sammanslagna omslaget laddas och har granskats på startsidan och i PDF.
- Samtliga 77 geografiska kartvyer har rätt synlig skalstock. Längderna har räknats mot projektionens nord–sydaxel och skalregistret; SVG-ID:n är unika. Kartgeometrin är oförändrad. Världsvy, region, land och lokalt utsnitt har granskats visuellt; åtta inbäddade PDF-kartor har exporterats om från samma SVG-original. Efter justering av standardvyns responsivitet och en lång miltext kontrollerades också den slutliga världsvyn samt svenska och nordiska PDF-kartblad.
- Alla tolv PDF:er byggs utan diagnostik och med stabila sidnummer: sammanlagt 700 sidor och 161 kapitel. Kapitelordning och kapiteltext överensstämmer med HTML, bortsett från tillagda tryckhänvisningar. Samtliga 3 550 tryckta bokhänvisningar, varav 2 956 i Index Verborum, har jämförts med målens faktiska PDF-sidor. Hänvisningarna anger sidan där respektive länkat avsnitt börjar. Inga olösta hänvisningar, trasiga interna PDF-mål, absoluta lokala fillänkar eller textrader utanför sidan hittades.
- Omslagen täcker hela första sidan i alla tolv PDF:er. Visuella stickprov omfattar Ars Magicas omslag och innehållsförteckning, två täta registersidor, Stirpiums porträttöversikt, svensk löptext och tabell samt svenska och nordiska kartblad. Detta är stickprov av typografi och läsbarhet, inte en sidvis mänsklig korrekturläsning av hela serien.
- De nio sammanslagna magikapitlens rubriktäckning och numeriska regelvärden är bevarade. Kulturöversiktens 36 benämningar och landsöversiktens 67 rader finns kvar. Flyttade spelledarråd har fått ett eget avsnitt i Narrandi och en kompletterande registerhänvisning under Magi.
- Registeruppslagens ordning och benämningar är bevarade. De 216 ändrade registerradernas 272 byggda hänvisningar har giltiga mål och fragment. Innehållsgranskningen omfattar de flyttade magidefinitionerna, kulturkretsarnas beskrivningar och Magis nya hänvisning till spelledarråden; en fungerande URL har inte ensam räknats som innehållsvalidering.
- Nyskriven och omarbetad text har lästs mot det nya språksteget, befintliga namn och sakdefinitioner. Instruktionen skiljer exempelvis etablerat *på Island* från *i Japan* och bevarar olika betydelser hos regionala namn. `git diff --check` passerar.

Två tidigare långa PDF-körningar avbröts med termineringssignal utan fel i renderingsloggarna. Den avslutande fullständiga körningen utanför sandlådan passerade. Egen granskning är inte mänsklig språkexpertgranskning, historisk expertgranskning eller provspelning. Processändringarna lämnas för mänsklig granskning i PR.
