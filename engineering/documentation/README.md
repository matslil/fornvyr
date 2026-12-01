# Bygga dokumentationen

Bygget använder Sphinx och MyST för att göra repositoryts Markdown-filer till en sökbar HTML-webbplats. Spelmaterial, `knowledge`, skills, engineering och projektets villkor ingår. SVG-kartor och TSV-underlag följer med som länkade nedladdningar. Speltext och forskningsunderlag behåller sina separata sidor.

Alla `README.md` är endast till för repot och undantas från dokumentationsbygget, även i underkataloger. Hänvisningar till sådana underlag från publicerade dokument går till filerna på GitHub. De blir varken HTML-sidor, sökträffar eller nedladdade Markdown-filer på dokumentationswebbplatsen.

## Från kommandoraden

Kör från repositoryts rot. Den verifierade miljön är Linux med Python 3.14, `venv` och `pip`, samt GNU Make. Samma Python-version används i Read the Docs.

```sh
make docs
```

Första gången skapas `.venv-docs` och de låsta beroendena installeras från `engineering/documentation/requirements.txt`. Installationen behöver tillgång till Python-paketregistret. Senare byggen använder miljön igen; en ändrad kravfil utlöser ny installation. Annan Python-binär kan väljas med exempelvis `make docs PYTHON=python3.14`.

Resultatet finns i `_build/html/index.html`. Varje `make docs` börjar med att rensa **den genererade katalogen `_build`** via Sphinx, så borttagna dokument inte ligger kvar i resultatet. Lägg inget handskrivet material där. `.venv-docs` och `_build` ignoreras av Git.

För att bygga och läsa webbplatsen lokalt:

```sh
make docs-serve
```

Öppna `http://127.0.0.1:8000/`. Servern är endast bunden till den lokala datorn; stoppa den med Ctrl+C. Förhandsvisningen bygger en gång vid start. Efter redigering kan du köra `make docs` i en annan terminal och ladda om sidan. Den har ingen automatisk omladdning.

`make docs-install` installerar enbart beroendena. Byggning utan Make går också bra, exempelvis i en redan aktiverad virtuell miljö:

```sh
python -m pip install -r engineering/documentation/requirements.txt
python -m sphinx -M clean . _build
python -m sphinx -b html --fail-on-warning --keep-going -d _build/doctrees . _build/html
```

Bygget misslyckas vid varningar, bland annat saknade interna länkar, felaktiga rubrikankare och dokument som saknar plats i innehållsförteckningen. Det gör inte historisk faktakontroll eller kontroll av externa webbplatsers tillgänglighet.

## Read the Docs

Repositoryts `.readthedocs.yaml` använder tjänstens inbyggda Sphinx-byggning, samma `conf.py` och samma låsta kravfil som kommandoradsbygget. Den anger Ubuntu 24.04, Python 3.14 och att varningar ska ge byggfel. Read the Docs skapar miljön och väljer katalogen för HTML-resultatet; Make behöver inte köras i molnet.

1. Gör grenen med byggfilerna tillgänglig på GitHub när den ska publiceras.
2. Importera `matslil/fornvyr` i Read the Docs och välj rätt gren/version samt svenska som projektspråk. Använd `.readthedocs.yaml` i repositoryts rot som konfiguration.
3. Starta ett bygge. För automatisk byggning vid framtida pushar behöver projektets GitHub-integration/webhook vara ansluten.
4. Kontrollera byggloggen, startsidan, en sida under `knowledge` och länkarna till SVG/TSV-filerna.

Ingen projektslug eller publik adress är hårdkodad; relativa länkar fungerar även under tjänstens språk- och versionsprefix. Konfigurationen bygger HTML. PDF och EPUB ingår inte i denna leverans. Att filerna fungerar lokalt innebär inte att ett Read the Docs-projekt redan har importerats eller publicerats.

## Mörk bokmall

CLI och Read the Docs använder samma mörka Fornvyr-mall ovanpå det redan låsta Alabaster-temat. Ingen extra temainstallation eller inställning i Read the Docs behövs. `conf.py` anger katalogerna `engineering/documentation/templates` och `engineering/documentation/static`. Jinja-mallarna ger sidhuvud, sökning, boköversikt och sidnavigering; `static/custom.css` styr färger, typsnitt, mobilvisning och utskrift.

Rubriker sätts med **Grenze Gotisch**, löptext med **Gentium Plus**. Fontfiler, licenser och [filmanifest](static/fonts/manifest.json) ligger lokalt under `static/fonts`; läsarens webbläsare hämtar inga Google Fonts-resurser. Georgia och systemets serif är reservtypsnitt. Utskrift växlar till ljus bakgrund. Det är en stilmall för webbläsarutskrift, inte ett separat PDF-bygge.

Varje bok har sitt omslag som `<boknamn>.webp` i den egna katalogen. Relativa symboliska länkar under `assets/_images` låter Sphinx kopiera omslagen till `_images` utan att läsa böckernas README. Bokhyllan och boksidorna använder samma bildfiler. Titlar, bokordning och varje boks första kapitel finns i `templates/books.html`; hela kapitelordningen anges i rotens `index.rst`.

Boktiteln i innehållsförteckningen och omslaget i bokhyllan öppnar första kapitlets sida från början, med omslaget överst. Kapitellänken går till `#chapter-start` på samma sida, direkt efter omslaget. Kapitlets text har ett enda original och en enda sida i sökindexet. De Creaturis och Scientia Creaturarum saknar ännu kapitel och har därför varsin separat omslagssida, `index.rst` i respektive bokkatalog, utan någon kapitellänk.

Makrot `contents` anpassar Sphinx 8.2:s genererade innehållsförteckning i Jinja: bokrubriker blir länkar och första kapitlets länk får sitt ankare. Vid uppgradering av Sphinx ska både aktuell och annan sida kontrolleras, liksom startsidans fullständiga innehållsförteckning. Vid byte av första kapitel uppdateras både `index.rst` och bokmetadata; vid namnbyte av omslag uppdateras även dess symboliska länk.

### Prov med anfang

[Snabbstartens inledning](../../story/bocker/ars-ludendi/snabbstart.md) har en anfang. För att använda samma form i ett annat kapitel, omslut endast dess första löptextstycke med MySTs standarddirektiv:

````markdown
```{container} anfang
Här börjar kapitlets första stycke. Behåll hela första ordet som vanlig text.
```
````

CSS väljer första bokstaven med `::first-letter` och låter texten löpa runt den. Ingen separat bokstavsbild, dubblerad text eller egen JavaScript behövs. Utan stilmallen förblir texten ett vanligt stycke. Endast snabbstarten använder formen i denna leverans; samma markering kan införas kapitelvis efter bedömning av provet. En automatisk regel för varje sidas första stycke skulle även kunna dekorera bildtexter, metadata eller tekniska inledningar. Därför är markeringen uttrycklig.

Fler prov bör omfatta inledande citattecken, kursiv text, länkar och andra skriftsystem innan formen används generellt. Det nuvarande provet börjar med vanlig svensk löptext. [Formunderlaget](../../knowledge/dokumentationsform.md) beskriver historisk inspiration, omslagens motiv och moderna typografiska val.

## Lägga till och underhålla dokument

Skriv vidare i de befintliga källfilerna. Relativa länkar till `.md`-filer skrivs som vanligt och översätts till HTML-länkar under bygget. Länkar till andra filer blir nedladdningar; de länkade filerna kopieras automatiskt. Metadata i skills-filerna läses som Markdown-frontmatter.

SVG-länkar med namngivna vyer, exempelvis `#sverige`, behöver behålla fragmentet och öppnas i webbläsaren. Landsatlasen använder därför vanliga HTML-länkar till `kartor/mundor-atlas-1280.svg#sverige`. `html_extra_path` kopierar kartorna till samma relativa plats i HTML-resultatet. Katalogen `assets/story/bocker/scientia-mundi/kartor` är en relativ symbolisk länk till originalens katalog, så inga dubbla SVG-original behöver underhållas. Git-utcheckningen måste bevara symboliska länkar; detta har kontrollerats på Linux, som också används i Read the Docs. Vanliga nedladdningslänkar finns kvar för övriga användningsfall.

Rotens `index.rst` grupperar spelmaterialet efter de tretton böckerna och behåller separata grupper för kunskapsunderlag, utveckling/processer och projekt/villkor. Bokkapitlen listas uttryckligen i läsordning; lägg nya kapitel på rätt plats där. Övriga grupper använder globmönster. Byggets varning för föräldralösa dokument hjälper att upptäcka saknade poster. Dolda kataloger, `tmp`, `_build` och alla `README.md` är undantagna.

`conf.py` innehåller enbart deklarativa inställningar för Sphinx. Ingen egen Python-generator, plugin eller dokumentkopierare har implementerats. Kravet på Topal gäller fortfarande för egna programverktyg; här används befintliga byggverktyg och deras standardkonfiguration.

Ändra Sphinx/MyST och deras transitiva beroenden tillsammans. Skapa en ren virtuell miljö för den nya upplösningen, lås de verifierade versionerna i kravfilen och kontrollera sedan både ett rent CLI-bygge och ett bygge med separat HTML-utkatalog. Ändra inte kravfilen till ett `pip freeze` från en miljö med andra projektverktyg installerade.

Behov, lösningsval, externa referenser och faktisk verifiering finns i [byggunderlaget](knowledge.md).
