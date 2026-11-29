# Underlag för dokumentationsbygget

Beställt 2026-11-19. Basrevision för PR: `8667197276ff` (`main`). Användaren vill kunna bygga all dokumentation, uttryckligen även `knowledge`, både från kommandoraden och på readthedocs.io.

## Krav och lösning

| Krav | Realisering | Verifiering |
| --- | --- | --- |
| DOC-1: all befintlig dokumentation ska byggas | Sphinx läser Markdown via MyST direkt från repositoryroten; `index.rst` inkluderar befintliga dokumentgrupper | Jämför källfiler med byggda HTML-sidor och innehållsförteckningen |
| DOC-2: samma innehåll lokalt och i molnet | Gemensam `conf.py` och låst kravfil; Make lokalt och inbyggd Sphinx i Read the Docs | Rent lokalt bygge och separat bygge med molnets kommandotyp och annan utkatalog |
| DOC-3: länkar och underlag ska fungera | MyST omvandlar dokumentlänkar och kopierar länkade SVG-/TSV-filer som nedladdningar | Kontrollera interna HTML-länkar och jämför nedladdningarnas innehåll med originalen |
| DOC-4: nya dokument ska upptäckas och fel synas | Globmönster i innehållsförteckningen, `nitpicky`, varningar som fel | Prova en tillfällig ny knowledge-sida samt en avsiktligt trasig dokumentlänk |
| DOC-5: ett nytt bygge ska inte behålla gammalt material | `make docs` rensar `_build` med Sphinx före byggning | Prova att ett gammalt genererat dokument försvinner vid nästa bygge |

Spelreglerna ändras inte. Uppdelningen mellan speltext och källunderlag behålls i separata sidor. En enda byggd webbplats är inte ett beslut att blanda forskningsreferenser i spelkapitlen.

Sphinx med MyST valdes eftersom dokumenten kan ligga kvar och Read the Docs har inbyggt stöd. En provkonfiguration med MkDocs visade att dess källkatalog inte får innehålla HTML-utkatalogen. För repositoryts befintliga struktur skulle det kräva annan placering eller ett extra kopieringssteg. Sphinx löser behovet med deklarativ konfiguration, utan ett nytt eget programverktyg. Ingen Topal-implementation eller ändring av språkkravet behövs för denna konfiguration.

`conf.py`, `Makefile` och `.readthedocs.yaml` är integration med standardverktyg; bygganvisning och tekniskt underlag ligger under `engineering`. Inga custom plugins, Python-funktioner eller egna generatorer införs. Befintlig licens gäller; länkankaret till CLA-avsnittet i `CONTRIBUTING.md` rättas utan att avtalsvillkor ändras.

## Teknisk källkontroll

Läst 2026-11-19:

- [Sphinx-konfiguration](https://www.sphinx-doc.org/en/master/usage/configuration.html): deklarativa inställningar, källformat, undantag och språk.
- [Sphinx toctree](https://www.sphinx-doc.org/en/master/usage/restructuredtext/directives.html#table-of-contents): globmönster och varningar för dokument utanför innehållsförteckningen.
- [MyST-länkar](https://myst-parser.readthedocs.io/en/latest/syntax/cross-referencing.html): dokument, rubriker och filer. Faktiskt beteende kontrolleras mot de låsta versionerna; den löpande webbmanualen kan beskriva nyare funktioner.
- [Read the Docs v2-konfiguration](https://docs.readthedocs.com/platform/stable/config-file/v2.html): Python-miljö, kravfil, Sphinx-konfiguration och `fail_on_warning`.

Verifierade verktyg är Sphinx 8.2.3 och MyST Parser 4.0.1. Kravfilen låser också deras 26 transitiva paket. Paketinstallationen görs av pip; inga tredjepartskällfiler har kopierats in i repositoryt. AI har skrivit konfiguration, bygginstruktion och denna verifieringsredovisning.

## Granskning

Kontroller utförda 2026-11-19 på Linux med Python 3.14.7:

| Kontroll | Resultat |
| --- | --- |
| `make docs` med varningar som fel | **Pass.** 42 Markdown-dokument och `index.rst` ger 43 dokumentsidor, plus söksida och allmänt index: totalt 45 HTML-filer. |
| Full täckning | **Pass.** Källfilerna jämfördes med Sphinx-miljön, HTML-filerna och innehållsförteckningen. Samtliga dokument, inklusive hela `knowledge`, finns med. |
| Interna HTML-länkar och ankare | **Pass.** Alla genererade sidors lokala `href`/`src` och HTML-fragment kontrollerades mot filer och ID:n. Inga trasiga mål hittades. |
| Bilagor | **Pass.** Tillfälliga SVG- och TSV-bilagor kopierades till `_downloads` och jämfördes byte för byte med originalen. Testmaterialet togs bort; inga kartändringar ingår i denna PR. |
| Ny sida och negativt fall | **Pass.** En tillfällig sida i en ny underkatalog till `knowledge` upptäcktes automatiskt. Med en saknad dokumentlänk gav bygget fel; med korrekt länk byggdes och listades sidan. Testmaterialet togs därefter bort. |
| Städning och installation | **Pass.** Nästa `make docs` tog bort testets gamla HTML-fil. Beroendeinstallationen återanvändes utan ny pip-körning. |
| Ren miljö och separat utkatalog | **Pass.** En ny virtuell miljö installerades enbart från kravfilen; `pip check` passerade. Direkt Sphinx-byggning med Read the Docs-liknande flaggor och separat absolut utkatalog gav samma 45 HTML-sidor. |
| Lokal förhandsvisning | **Pass.** `make docs-serve` startades. HTTP 200 och rätt innehåll verifierades för startsida, knowledge-index, kulturunderlag, snabbstart och sökindex. Servern stoppades efter kontrollen. |
| Undantagna filer | **Pass.** Virtuell miljö, Git-data, `tmp`, Makefile och konfigurationskod kopierades inte till HTML-utkatalogen. |
| Diff och dokumentlänkar | **Pass.** Blankstegskontroll och strikt byggning passerade. Ingen ändring av spelregler, historiska uppgifter eller licensvillkor ingår. |
| Faktiskt bygge på readthedocs.io | **Ej kört.** Konfigurationen använder dokumenterade v2-inställningar. Projektimport, integration och en riktig molnbyggning återstår. |

Kontrollerna verifierar byggkedja och tillgång till dokumenten. De är inte historisk sakkontroll, fullständig browser-/tillgänglighetsgranskning eller ett test av externa webbplatsers tillgänglighet. Ett verkligt molnbygge förutsätter att rätt gren finns hos GitHub och har kopplats till Read the Docs; det har inte ersatts med ett påstående om att tjänsten körts lokalt.

## Tillägg: atlasens SVG-vyer

Landsatlasens integration, också 2026-11-19, avslöjade att MyST/Sphinx omvandlar Markdown-länkar till SVG-vyer till nedladdningslänkar och tappar fragmentet. Ett lyckat bygge garanterade alltså inte att `#sverige` överlevde. Rättningen använder HTML-länkar i atlasen och den deklarativa inställningen [html_extra_path](https://www.sphinx-doc.org/en/master/usage/configuration.html#confval-html_extra_path), läst vid rättningen. En relativ katalogsymlänk under `assets` ger samma kartväg i källträdet och HTML-resultatet utan dubbla original. Ingen egen plugin eller kopieringskod införs.

Kontrollen omfattar bevarade fragment för alla 67 regioner, målens `<view>`-ID:n, filernas innehåll och ett nytt strikt bygge. Slutresultatet redovisas i [atlasgranskningen](../../knowledge/atlas/granskning.md). Stöd för symlänkar i andra operativsystems utcheckningar och faktisk drift på Read the Docs är inte verifierade.

## Tillägg: mörk bokmall och omslag 2026-11-28

Basrevision `a83ec0dfa77fdc5f3f06caa8175b72755e7e4d14`. Uppdraget omfattar en mörk, mer tidsenlig dokumentationsform, nio bokomslag, typsnitt och ett anfangprov. [Formunderlaget](../../knowledge/dokumentationsform.md) redovisar historisk inspiration, moderna avvägningar, bildprompter och fontursprung.

Lösningen behåller Sphinx 8.2.3, MyST 4.0.1 och Alabaster 1.0.0 med befintlig kravfil. Ett byte till ett separat tema skulle lägga till ett beroende utan att i sig ge den önskade bokformen. Egna Jinja-mallar och CSS använder Sphinx standardstöd för `templates_path` och `html_static_path`. Alabaster laddar `custom.css` efter sitt eget stilmallsinnehåll. Den befintliga `.readthedocs.yaml` pekar redan på gemensam konfiguration och behöver ingen tjänstespecifik variant. Inga egna programverktyg, byggplugins eller JavaScript-funktioner har tillkommit.

Läst 2026-11-28: [Sphinx HTML-mallar och konfiguration](https://www.sphinx-doc.org/en/master/usage/configuration.html), [Alabasters anpassningsanvisning](https://alabaster.readthedocs.io/en/latest/customization.html) samt de installerade versionernas `basic/layout.html`, `page.html` och Alabaster-mall. Sphinx sidmall ersätter blocket `body`; därför ligger dokumentets innehållsanpassning i `templates/page.html`, medan gemensam ram och fokusmål ligger i `templates/layout.html`. Sphinx 8.2:s innehållsrubriker saknar `aria-level`; mallarna kompletterar just den genererade attributföljden för dessa rubriker. Detta ska ses över vid Sphinx-uppgradering.

### Utförd kontroll

Kontrollerna kördes med Python 3.14.7 på Linux. Browserproven använde Playwrights Chromium 159 vid 1440, 390 och 320 pixlars bredd. Arbetsfiler, kontrollskript, skärmbilder, webbläsarpaket och tillfällig utskrifts-PDF ligger under repositoryts ignorerade `tmp/docs-review/` och ingår inte i dokumentationsdistributionen.

| Kontroll | Resultat och räckvidd |
| --- | --- |
| Rent `make docs` | **Pass.** Varningar behandlas som fel; 79 dokumentsidor samt söksida och allmänt index, totalt 81 HTML-filer. |
| Separat Sphinx-bygge | **Pass.** Direkt HTML-bygge med `--fail-on-warning --keep-going`, separat doctree och utkatalog `tmp/docs-review/hosted/sv/latest`. Ingen ändring av kravfil eller ny Python-miljö behövdes. |
| Språk- och versionsprefix | **Pass.** Startsida → bok → snabbstart provades under `/sv/latest/`, även med JavaScript avstängt. Typsnitt, anfang och mobilbredd fungerade. Sphinx sökning kräver fortsatt JavaScript. |
| Interna mål | **Pass.** Alla lokala HTML-länkar och bildreferenser samt länkade HTML-/SVG-fragment kontrollerades mot filer och ID:n. Inga brutna mål. Externa webblänkar kontrollerades inte av denna kontroll. |
| Tillgångar | **Pass.** Nio omslag i `_images` jämfördes byte för byte med originalen. Fem fontfiler och två licensfiler i `_static/fonts` stämde med manifestets SHA-256. |
| Responsiv visning | **Pass.** Startsida, snabbstart, Ars Ludendis bokingång, fontförteckning och landsatlas kontrollerades vid tre bredder. Ingen horisontell överströmning av sidan, inga saknade bilder eller fontladdningsfel, inga rapporterade browser-/HTTP-fel. Breda tabeller rullas inom sin egen yta. |
| Visuell egenkontroll | **Pass inom provets omfattning.** Alla nio omslag granskades i bildöversikt. Skärmbilder av startsida, bokingång och anfangprov granskades i desktop- och mobilformat. Detta är AI:s egen bedömning av form och läsbarhet. |
| Anfangens text | **Pass.** Snabbstarten jämfördes med basrevisionen efter att container-markeringen tagits bort: identisk text. CSS visar en enda inramad första bokstav; den ursprungliga texten finns kvar utan dubblering. |
| Tangentbord och sökning | **Pass inom provets omfattning.** Första Tab fokuserar hopplänken; Enter flyttar fokus till innehållet. Sökning efter `magi` gav resultat. Ingen fullständig skärmläsargranskning har gjorts. |
| Automatisk tillgänglighet | **Pass för rapporterade fel.** Axe 4.14.1 med WCAG 2 A/AA och 2.1 AA rapporterade noll överträdelser på startsida, snabbstart, bokingång och söksida efter rättningen av rubrikernas ARIA-nivå. Startsidan hade kvar en ofullständig automatisk kontrastbedömning; det är inte en fullständig tillgänglighetscertifiering. |
| Färgpar | **Pass.** Beräknad kontrast för löptext mot sidyta 12,32:1, dämpad text 7,79:1, guldlänkar 9,24:1 och anfang mot rödbrun ruta 6,68:1. Dessa tal gäller CSS-färgerna, inte varje pixel i omslagsbilderna. |
| Utskrift | **Pass för stilmallsbeteendet.** Browserns utskriftsläge gav vit bakgrund och dolde sidnavigationen; snabbstarten kunde skrivas till en tillfällig A4-PDF. Ingen komplett tryckutgåva eller PDF/EPUB-byggkedja ingår. |
| Diff | **Pass.** Blankstegskontroll och strikt dokumentationsbygge. Nio bokingångar får bildreferenser; spelregler och atlasoriginal är bevarade. |
| Faktisk Read the Docs-drift | **Ej körd.** Gemensam mall och lokal körning är kontrollerade; ingen publicering eller integration med tjänstens egna tillägg och versionsväljare har verifierats. |

Kunskapsändringen är ett nytt formunderlag med beläggens räckvidd, skapade motiv och avvägningen mellan gotisk prägel och modern läsbarhet. Projektets AI-redovisning och erkännanden är uppdaterade. Användaren gav efter förhandsvisningen positiv återkoppling på presentationen och beställde en PR; detta redovisas i formunderlaget. Historisk expertgranskning, fullständig tillgänglighetsgranskning och kontroll i andra webbläsare återstår; tekniska resultat utgör inte sådana godkännanden.

## Tillägg: boknavigering utan README 2026-11-29

Basrevision `409cb8035d32`, efter merge av PR #14. Användaren vill att boktiteln i innehållet öppnar omslaget följt av första kapitlet och att kapitellänken öppnar texten direkt. Användaren preciserade: **alla README-filer ska endast användas i repot**. Detta ersätter DOC-1:s tidigare omfattning för just README-filer.

`conf.py` undantar både rotens och underkatalogernas `README.md`. De nio bokrubrikerna länkar till respektive första kapitels sida; omslaget infogas före kapiteltexten av sidmallen. Kapitellänken får ankaret `#chapter-start`. Samma makro används i sidnavigationen och startsidans fullständiga innehållsförteckning. Bokhyllan och brödsmulorna öppnar också boken. Scientia Creaturarum saknar ännu kapitel och får därför en minimal omslagssida utan kapitellänk. Inga nya spelkapitel har skrivits.

Kapitelordningen anges uttryckligen i `index.rst`, enligt böckernas befintliga README-listor. I Ars Ludendi kommer snabbstarten först. Omslagen kopieras genom relativa symboliska länkar under `assets/_images`, med samma standardmekanism som atlasen. De är därmed oberoende av README-publicering. Böckernas README-filer och alla befintliga spelkapitel är oförändrade.

Hänvisningar från publicerade dokument till README-underlag går till motsvarande filer under GitHubs `main`. Detta omfattar även referenser till forskningsgallerier och processindex som ligger i README-filer. Innehållet kopieras inte till ersättningssidor. För lokal agentanvändning förtydligar AGENTS att motsvarande README läses ur utcheckningen. Övriga ändringar i skills är endast länkbyten, utan nya befogenheter eller ändrade arbetsflöden. Formunderlagets boklänkar öppnar istället de publicerade böckerna.

### Kontroller och begränsningar

- **Pass:** rent `make docs` med varningar som fel. 58 dokumentsidor plus söksida och allmänt index. Samtliga 22 README-filer saknas i Sphinx dokumentmängd och i publicerade HTML-, käll- och nedladdningsfiler.
- **Pass:** lokala HTML-länkar, bildmål och HTML-/SVG-ankare kontrollerades över hela bygget. Nio omslag samt font- och licensfiler stämmer byte för byte respektive med manifestets kontrollsummor. GitHub-hänvisningarnas filsökvägar kontrollerades mot repot; extern tillgänglighet ingår inte i den kontrollen.
- **Pass:** Chromium 159 via Playwright, alla nio böcker vid 1440, 390 och 320 pixlars bredd. Boktiteln öppnar omslaget; de åtta böcker som har kapitel har fungerande hopp till första kapiteltexten, även från samma sida. Scientia Creaturarum har ingen dubblerad innehållspost. Inga sidbredder svämmade över. Korta kapitel kan nå sidans slut innan rubriken når fönstrets överkant; texten blir synlig direkt.
- **Pass inom provets omfattning:** Axe 4.14.1 rapporterade inga WCAG 2 A/AA- eller 2.1 AA-överträdelser på startsidan, snabbstarten och den kapitellösa bokens sida. Startsidan hade en ofullständig automatisk kontrastbedömning. Ingen fullständig tillgänglighetsgranskning påstås.
- **Pass:** separat strikt Sphinx-bygge och samma browserprov under språk- och versionsprefixet `/sv/latest/`. Desktop- och mobilbilder av omslaget följt av snabbstarten granskades visuellt.
- **Pass:** bok- och kapitellänkar fungerar utan JavaScript. Sökning efter `magi` ger dokumentträffar utan README-mål; kapitlen har inte dubblerats i sökindexet.
- **Befintligt fel:** efter att sökträffarna visats kastar Sphinx 8.2.3 ett JavaScript-fel i `_finishSearch` när den svenska pluralöversättningen används för statusraden. Felet reproducerades även i det sparade bygget från föregående leverans; `translations.js`, `doctools.js` och `searchtools.js` är identiska mellan byggena. Detta rättar den tidigare granskningens alltför breda uppgift om avsaknad av browserfel. Sökresultaten och deras länkar fungerar; statusfelet återstår i standardberoendet.

Granskningen är AI:s egen tekniska kontroll. Faktiskt bygge och tjänstetillägg på Read the Docs samt mänsklig bedömning av navigationen ingår inte i de lokala resultaten. Tillfälliga kontrollskript och skärmbilder finns under `tmp/docs-review` och distribueras inte.
