# Underlag för separata bok-PDF:er

## Beställning och lösningsval

Beställt efter merge av PR #28, 2026-12-01. En PDF per spelbok, endast böckerna och ingen knowledge, med undersökning av mall och upplägg. HTML-webbplatsens tidigare uppdrag består. Spelregler, världsbeskrivningar och registerdefinitioner ändras inte.

| Alternativ | Bedömning för detta material |
| --- | --- |
| Sphinx LaTeX och XeLaTeX | Har inbyggt stöd för flera dokument, sidnumrerade innehållsförteckningar och boktypografi. Här tillkommer en omfattande TeX-installation samt konvertering av WebP och HTML-baserade kartbilder. Därför inte vald för den första PDF-kedjan. |
| Webbläsarens vanliga utskrift | Återger HTML-bilder och atlasens SVG-vyer, men ger inte ensam den önskade bokindelningen och innehållsförteckningen med målsidnummer. Används för kartans exportbilder, där dess SVG-stöd är viktigt. |
| Sphinx-SimplePDF | Bygger på WeasyPrint och har en färdig PDF-mall. Ytterligare tillägg och SCSS behövs utan att lösa Fornvyrs särskilda urval, upprepade rubriker och SVG-vyer. Därför används WeasyPrints CLI direkt. |
| **Sphinx singlehtml, Jinja/CSS och WeasyPrint** | Återanvänder Markdown, de byggda rubrikerna, bildformaten och befintlig kapitelordning. CSS hanterar paginering, målsidnummer och bokmärken. Vald med separat export av atlasbilderna. |

**Sidform:** A4 med en spalt valdes framför A5 och två spalter eftersom böckerna innehåller många breda tabeller, kartor och bildpar. Löptexten är 11 punkter, tabeller 9 punkter; marginalerna ger ungefär 176 mm satsbredd. Vit pappersyta gör vanlig utskrift användbar. Befintliga Gentium Plus och Grenze Gotisch ger kontinuitet med webbplatsen. Omslag, titelblad och innehåll kommer före kapiteltexten. Kapitel börjar på ny sida utan obligatoriska blanka baksidor. Numreringen följer PDF-filens sidordning, medan omslag och titelblad saknar tryckt sidnummer.

Innehållsförteckningen visar kapitel och första underrubriknivån. Porträttböckerna visar endast kapitel/arter där förteckningen annars skulle domineras av samma återkommande underrubriker. PDF-bokmärken innehåller även undernivåer. Bilder bäddas in; befintliga kartutsnitt exporteras med 1 800 pixels bredd. Detta är en läs- och utskriftsutgåva, inte tryckoriginal med utfall, CMYK, PDF/X eller verifierad PDF/UA-tillgänglighet.

## Krav och realisering

| Krav | Realisering | Kontroll |
| --- | --- | --- |
| PDF-1: en fil per bok och inga underlagskapitel | Make hittar omslagen; Jinja väljer bara dokument under den valda bokens katalog ur Sphinx singlehtml | Jämför filer och kapitel mot `index.rst`, kontrollera att inga andra dokument har tagits med |
| PDF-2: egen innehållsförteckning, sidnummer och bokmärken | Rubrikbaserad förteckning, CSS `target-counter`, paged media och bookmark-level | Läs renderad förteckning och jämför länkmål med PDF-sidor |
| PDF-3: bilder, tabeller och kartor är läsbara | Ljus A4-mall, upprepade tabellhuvuden, begränsade bildhöjder och kartblad | Faktiska PDF-sidor, kartutsnitt och textens gränser granskas |
| PDF-4: upprepade rubriker pekar rätt | Varje kapitels ID och lokala hänvisningar får dokumentets prefix | Kontrollera unika ankare och interna länkar, även porträttens upprepade rubriker |
| PDF-5: kartor hålls synkroniserade | Export från atlasens egna `viewBox` och `:target`-regler; Make-beroenden på original och exportmiljö | Jämför exporternas dimensioner och bilder med motsvarande webbvyer |
| PDF-6: separat och reproducerbar byggning | Låsta paket, standardverktyg, lokal cache, atomiskt slutnamn efter tom diagnostik | Kör alla bokmål, felprov och HTML-regression; gammal PDF får inte förväxlas med lyckat nytt bygge |

PDF-mallen är en publiceringsmall i Jinja, inte en egen Sphinx-plugin eller ett nytt programverktyg. Egen Python/JavaScript för produktion införs inte. Topalkravet för egna verktyg ändras inte. Tillfälliga kontroller ligger i repots `tmp/`.

Källan till kapitelordningen är fortsatt `index.rst`; ingen konkurrerande kapitellista har skapats. Bokmetadata och omslag återanvänds. Sphinx läser även övriga dokument för referensvalidering, men mallen släpper endast igenom den valda bokens kapitel. Att knowledge finns i Sphinx arbetsmiljö innebär därför inte att dess text ingår i PDF-filerna.

Hänvisningar inom boken är interna PDF-länkar. Hänvisningar mellan böcker går till respektive kapitels källtext på GitHub, inte till andra lokala PDF-filer eller deras avsnitt. Begränsningen är synlig på titelbladet och i bygganvisningen; den gäller också Index Verborum. Atlasens förstoringslänkar går till det nätpublicerade SVG-originalet. Inbäddade bilder och boktext behöver inte nätåtkomst vid läsning.

## Teknisk källkontroll

Läst 2026-12-01, jämfört med installerade versioner:

- [Sphinx builders](https://www.sphinx-doc.org/en/master/usage/builders/index.html) och [LaTeX-konfiguration](https://www.sphinx-doc.org/en/master/usage/configuration.html#options-for-latex-output): singlehtml och alternativet med flera LaTeX-dokument. Den låsta Sphinx 8.2.3:s `builders/singlehtml.py` och `writers/html5.py` granskades för dokumentgränser och hänvisningar.
- [Sphinx-SimplePDF](https://sphinx-simplepdf.readthedocs.io/en/latest/) och [konfiguration](https://sphinx-simplepdf.readthedocs.io/en/latest/configuration.html): tilläggets arkitektur och anpassningsmöjligheter.
- [WeasyPrint 70.0 CLI och API](https://doc.courtbouillon.org/weasyprint/stable/api_reference.html): HTML/CSS-rendering, bildbegränsning, lokala resurser och versionernas påverkan på layout. Den installerade SVG-koden granskades efter problem med atlasvyer.
- [Playwrights webbläsarinstallation](https://playwright.dev/docs/browsers) och [skärmbilder](https://playwright.dev/docs/screenshots): versionskopplad Chromium och rendering. Faktiska CLI-flaggor kontrollerades i det låsta paketets hjälp och genom körning.

Ett första prov med inbäddad SVG blev mycket stort eftersom hela världskartan är cirka 25 MB. Direkt återgivning av fragmentvyer gav dessutom inte tillförlitligt samma utsnitt och lager som webben. Produktionslösningen exporterar därför PNG från Chromium och lämnar SVG-originalet oförändrat. Exporten använder `xmllint --huge` för den stora XML-filen och avbryter om ett vy-ID saknas eller dess mått är ogiltiga.

## Verifiering

Egenkontroll 2026-12-01 på basrevision `61d2a7540530faba45e85ca27dad15f6e9eb7d10` (merge av PR #28), med ändringarna på `feat/pdf-per-bok`. Miljö: Fedora 44, Python 3.14, Sphinx 8.2.3, WeasyPrint 70.0 och Playwright 1.59.1 med Chromium 147.0.7727.15, revision 1217. Installation och fullständigt bygge har körts lokalt; andra operativsystem och molnpublicering har inte verifierats.

| Kontroll | Resultat och räckvidd |
| --- | --- |
| `make docs-pdf` | **Pass:** 13 färdiga PDF-filer, totalt 580 sidor, utan Sphinx-varningar eller WeasyPrint-diagnostik. Även separat `make pdf-ars-ludendi` har körts. |
| Kapitel och avgränsning | **Pass:** samtliga 160 kapitel i rätt bok och ordning enligt `index.rst`. Kapiteltexten i PDF-mellanformatet jämförd med webbbyggets kapiteltext. Inga knowledge-, engineering- eller processdokument i PDF-urvalet. |
| Länkar och innehåll | **Pass:** unika HTML-ankare, befintliga interna länkmål, bilder och källfiler för korsbokslänkar. Samtliga 445 poster i innehållsförteckningarna har tryckta sidnummer som stämmer med PDF-länkarnas målsidor; kapitlen har bokmärken. |
| Sidornas textyta | **Pass:** PyMuPDF-kontroll av alla 580 sidor fann ingen text utanför sidytan och inga tomma innehållssidor. Detta ersätter inte visuell läsbarhetsgranskning. |
| Visuell egenkontroll | **Pass för granskade stickprov:** titelblad, regelbokens innehållsförteckning, myntbilder, Sveriges titel- och yrkestabeller med upprepade tabellhuvuden, Mälarens kartblad, alvernas bildpar samt registertabell. Kontroll av alla sidor genom mänsklig korrekturläsning återstår. |
| Kartor | **Pass:** åtta exporter med proportioner beräknade ur respektive SVG-vy; bredd 1 800 px och höjd 2 160–4 125 px. Ombyggnad gav identiska PNG-kontrollsummor. Vyparametrar, originalets SHA-256 och Playwright-version sparas tillsammans med exporterna. |
| Felprov | **Pass:** ett saknat vy-ID stoppade kartexporten utan bild; en saknad bild stoppade WeasyPrint. Slutnamnet tilldelas endast efter lyckad rendering och tom diagnostik. |
| HTML-regression | **Pass:** `make docs` slutfördes med varningar som fel. 222 HTML-sidor och 65 486 referenser inventerades; lokala mål kontrollerades utan saknade filer eller ankare. Alla 13 omslag och sju font-/licensfiler bevarade sina kontrollsummor. Befintliga PDF-filers kontrollsummor var oförändrade efter HTML-bygget. |
| Diff och saktext | **Pass:** `git diff --check`. Inga spelkapitel, registerdefinitioner eller atlasoriginal ändrade; registeruppdatering är därför inte tillämplig. |

Kontrollerna kördes med standardverktyg, biblioteken BeautifulSoup/PyMuPDF/Pillow och tillfälliga granskningsskript under repots `tmp/`; dessa är inte produktionsverktyg.

Atlasoriginalets kontrollerade SHA-256 är `97497f9be2b2dd0cb19ea355f0b9009ce7ceba728c8e204e1f5da51296055094`. Kartor är rasterbilder i PDF och blir inte skarpare vid obegränsad förstoring. Systemets fontfallback och bibliotek kan påverka layout på andra maskiner trots låsta Python- och npm-paket. Låsta versioner innebär alltså inte ett löfte om bitidentiska PDF-filer över olika operativsystem.

Ingen mänsklig typografisk granskning, historisk expertgranskning, provspelning, PDF/UA-validering eller tryckerikontroll påstås. Processförtydligandet om kartexporter lämnas för mänsklig granskning enligt projektets arbetsordning.

## Revidering efter PR #30

Den tidigare begränsningen med enbart GitHub-länkar ersätts på användarens beställning av bok- och sidangivelser. `pdfinfo -dests` ger destinationernas faktiska sidor; Make/Jinja samordnar serien i upprepade pass tills sidkartan är stabil. Originalets kapitelordning förblir `index.rst`. Ett enda Sphinx-anrop per pass levererar de tolv bokdokumenten; ingen separat kapitellista eller egen Sphinx-plugin tillkommer.

Omslaget fyller nu A4: bildens generella maxhöjd upphävs för omslaget, och `object-fit: cover` bevarar proportionerna med centrerad beskärning. Nytt beroende är Popplers `pdfinfo`. Separata bokmål bygger också hela serien, eftersom korshänvisningarna behöver samma utgåvas målsidor. [Revisionsunderlaget](../../knowledge/bokrevision-och-tryckutgavor.md) redovisar aktuell kontroll; de tretton äldre böckernas sidantal ovan är historik.

## Ars Sacra efter PR #31

Religionsboken gav i det första fulla provet en PDF på 315 965 071 byte, eftersom den installerade WeasyPrint 70.0 omvandlar WebP till PNG. Detta verifierades i `weasyprint/images.py` (formatvalet i `RasterImage`) och med `pdfimages -list`. Make exporterar därför just denna boks bilder och omslag till härledda JPEG-filer med ImageMagick 7, kvalitet 88. Inga bildoriginal eller speluppgifter ändras av exporten. PDF-mallen väljer dessa filer och visar bara religionsbokens kapitel i innehållsförteckningen; underrubrikerna finns kvar som bokmärken. Inget nytt programverktyg införs.

Bokbytets omslagslänk under `assets/_images` följer det nya originalet. Den första PDF-körningen hittade den saknade omslagsresursen och stoppade, varefter länken rättades. Slutlig filstorlek, sidantal och kontroller för den nya samordnade utgåvan redovisas i [religionsunderlaget](../../knowledge/religioner.md#granskning).

## Människokulturer i Scientia Stirpium

De nya korta kulturporträtten fick i ett layoutprov en andra sida med bara det avslutande regelhänvisningsstycket. PDF-stilen begränsar därför bilderna till 50 mm och minskar underrubrikernas övre marginal till 5 mm just i kapitel under `manniskokulturer/`. De fyra provporträtten gick från åtta till fyra sidor med båda bilderna och all text kvar. Webbens bildstorlek och övriga porträttklasser behålls. Slutlig kontroll av hela utgåvan redovisas i [kulturunderlaget](../../knowledge/manniskokulturer.md#granskning).
