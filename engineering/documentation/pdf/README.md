# En PDF per spelbok

Kör från reporoten:

```sh
make docs-pdf
```

Resultatet blir tretton filer i `_build/pdf/`, exempelvis `scientia-sueciae.pdf` och `ars-ludendi.pdf`. Bygg en enda bok med `make pdf-scientia-sueciae` eller `make pdf-ars-ludendi`. `make docs-pdf-install` installerar endast byggberoendena. Bygget är separat från `make docs`; HTML-bygget behåller sina knowledge- och utvecklingssidor och raderar inte PDF-utgåvorna.

Varje PDF innehåller omslag, titelblad, egen innehållsförteckning med sidnummer, bokens kapitel och PDF-bokmärken. Endast kapitel under den valda `story/bocker/<bok>/` tas med. Knowledge, skills, engineering och projektets administrativa dokument blir inga PDF-kapitel och får inga egna PDF-filer. Licens och erkännanden länkas från titelbladet.

## Miljö och installation

Linux är den verifierade plattformen. Det behövs Python 3.14 med venv, GNU Make, Node.js med npm, `xmllint` och `jq`, samt Pango/Fontconfig och Chromiums systembibliotek. Systemets Noto-typsnitt rekommenderas för tecken utanför Gentium Plus. På en ny Ubuntu-maskin finns XML-kommandot i `libxml2-utils`; följ [WeasyPrints installationsanvisning](https://doc.courtbouillon.org/weasyprint/stable/first_steps.html) för systembiblioteken och [Playwrights anvisning](https://playwright.dev/docs/browsers#install-system-dependencies) för Chromium.

Första bygget installerar de låsta PDF-paketen i `.venv-pdf`, Playwright enligt `package-lock.json` och den tillhörande Chromium-versionen. Hämtningar och webbläsarcache ligger under repots `tmp/`; npm-moduler ligger i denna katalogs ignorerade `node_modules/`. Installation av systempaket ingår inte automatiskt. Efter installationen använder själva bokrenderingen endast lokala bilder och typsnitt.

PDF-byggen körs seriellt eftersom de delar Sphinx mellanformat och cache. Första kartexporten är tyngre än senare byggen. Make återanvänder kartbilderna så länge atlasoriginalet, exportkommandot och webbläsarversionen inte ändras. Varje beställt bokbygge läser däremot aktuellt kapitelinnehåll och renderar en ny PDF.

## Mall och läsning

Layouten är ljus A4 med en spalt, 11 punkters Gentium Plus, gotiska kapitelrubriker, sidnummer och boktitel i sidhuvudet. Breda tabeller får mindre text, fasta kolumnbredder och upprepade tabellhuvuden. Omslaget behåller sin mörka bild. Kapitel börjar på ny sida utan obligatoriska blanka vänstersidor. Det passar både skärmläsning och vanlig utskrift; det är inte en tryckerileverans med utfall, CMYK och bokbinderimarginaler.

Innehållsförteckningen visar kapitel och närmaste underrubriker. De tre porträttböckerna visar endast kapitel/arter för att undvika mycket långa listor med upprepade porträttrubriker; underrubrikerna finns fortfarande som PDF-bokmärken.

Länkar inom samma bok leder till avsnitt i PDF:en, även när flera kapitel har likadana rubriker. Länkar till andra böcker öppnar kapitlets Markdown-källtext på GitHub och kräver internet. De är inte relativa länkar till en annan lokal PDF. Därmed fungerar utgåvan även om läsaren hämtar en enda bok. Index Verborum har samma begränsning för hänvisningar till andra böcker. Länkar till förstoring av kartan öppnar SVG-originalet på nätet; de inbäddade kartbilderna fungerar offline.

## Original och underhåll

- `index.rst` är fortfarande det enda originalet för kapitelordningen. PDF-mallen väljer den beställda bokens kapitel ur Sphinx samlade dokument och bygger innehållsförteckningen från deras rubriker. Ingen separat lista över kapitelfiler skall underhållas.
- Titlar, undertitlar och omslag hämtas från befintliga `templates/books.html`. Make hittar bokmålen från omslagsfilerna under `story/bocker/*/*.webp`. Vid ny bok måste dessa befintliga metadata, omslag och `index.rst` stämma överens.
- `templates/page.html` är en Jinja-publiceringsmall. Den anpassar Sphinx 8.2.3:s dokumentgränser och lokala ankare. Vid Sphinx/MyST-uppgradering måste innehållsurval, alla ankare och korshänvisningar kontrolleras på nytt.
- `static/pdf.css` styr sidformat, sidbrytningar och typografi. Det påverkar inte HTML-webbplatsens mörka tema.
- Kartbilderna i `_build/pdf-maps/` exporteras av Playwrights standardkommando från originalets namngivna SVG-vyer. `xmllint` hämtar respektive `viewBox`; inga utsnittskoordinater kopieras till PDF-mallen. Webbläsaren tillämpar också originalets lagerregler för lägesmarkeringar och kartnyckel. Exportbilderna skall aldrig redigeras eller checkas in.
- Om ett nytt kartblad bäddas in i en bok, lägg dess vy-ID i `PDF_MAP_VIEWS` i `pdf.mk`. En saknad export, saknad bild eller trasig intern PDF-hänvisning skall ge byggfel, inte en tyst ofullständig PDF.

Detta är konfiguration och mallar för befintliga verktyg. Ingen egen Python- eller JavaScript-generator eller Sphinx-plugin införs. Kravet på Topal för egna programverktyg består.

## Kontroll och felsökning

Sphinx körs med varningar som fel. WeasyPrints diagnostik sparas i `_build/pdf-logs/<bok>.log`; både varningar och fel stoppar godkännandet av den nya filen. PDF:en får sitt slutliga namn först efter lyckad rendering och tom diagnostik. Vid fel kan en tidigare godkänd PDF finnas kvar; ett misslyckat kommando betyder att den inte har uppdaterats.

Mellanformatet `_build/pdf-html/<bok>.html` kan användas för att undersöka kapitel och länkar. Det är ett byggunderlag, inte webbplatsens publicerade sida. När mallen ändras, kontrollera minst en regelbok, en porträttbok, Sverige med tabeller/mynt/kartor samt Index Verborum. Granska innehållsförteckningens sidnummer, upprepade rubriker, sista tabellkolumnen och bilders sidbrytningar i den faktiska PDF:en.

Read the Docs fortsätter att bygga HTML enligt `.readthedocs.yaml`. Aktivera inte dess generella PDF-format för hela projektroten: det motsvarar inte denna leverans med enbart böcker. Dessa PDF:er byggs med `make docs-pdf` i en miljö med ovanstående beroenden och kan publiceras som separata artefakter. Automatisk PDF-publicering på Read the Docs ingår inte.

Lösningsjämförelse, källor och faktisk verifiering finns i [PDF-underlaget](../pdf-underlag.md).
