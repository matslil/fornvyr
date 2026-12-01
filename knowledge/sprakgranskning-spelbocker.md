# Språkgranskning av spelböckerna, 2026-12-01

## Uppdrag och omfattning

Användaren beställde kontroll av grammatik och ordval och preciserade omfattningen till **alla spelböcker**. Basrevision: `09fb1f85da0c` (*Bygg separata PDF-utgåvor av spelböckerna*). Arbetet gjordes på grenen `fix/sprakgranskning-spelbocker`.

Granskningen omfattade de tretton böckernas svenska text under `story/bocker/`: löptext, tabeller, regelrutor, register och bokingångar. Inventeringen omfattade 174 Markdown-filer, inklusive böckernas README-filer och det gemensamma bokindexet. Rättelser infördes i 63 av dessa filer. De Natura lästes men behövde inga rättelser i denna genomgång.

Världstexternas lärda berättarröst och regeltexternas direkta tilltal behölls. Äldre fungerande ord och former, såsom *land*, *lärde*, *icke* och *beskrives*, betraktades inte automatiskt som språkfel. Uppdraget innebar ingen ny historisk faktagranskning, ombalansering eller omarbetning av bokindelningen.

## Metod och rättelser

Agenten läste texterna och kompletterade med sökningar efter felaktiga böjningar, upprepningar, pronomenbyten och inkonsekventa uttryck. Återkommande porträtttext och registerbeskrivningar jämfördes med sina original. För stora tabeller och upprepade artporträtt användes även tillfälliga läsutdrag utan länkadresser och upprepad standardtext.

Hunspell med den svenska ordlistan från [wooorm/dictionaries](https://github.com/wooorm/dictionaries/tree/main/dictionaries/sv) användes för att hitta stavningskandidater. Okända ord bedömdes i sammanhang; namn, lärda benämningar, sammansättningar och äldre språkbruk ersattes inte automatiskt. Arbetsfiler och ordlistan ligger under repots ignorerade `tmp/sprakgranskning/` och ingår inte i spelmaterialet.

| Typ | Exempel på rättelse |
| --- | --- |
| Genus och böjning | *ett ödespoäng* → *en ödespoäng*; *vacker latin* → *vackert latin*; *ett burit stycke* → *ett buret stycke* |
| Stavning | *spilled mjöl* → *spillt mjöl*; *båtsetapper* → *båtetapper*; *grävlingnos* → *grävlingsnos* |
| Syftning och satsbyggnad | Den som agerar sist väljer nästa rundas första deltagare; personen förlorar tid vid ett misslyckande. |
| Ordval | *kastar skugga och spegelbild* → *kastar skugga och syns i speglar*; *skinn tjänar kölden* → *skinn skyddar mot kölden* |
| Prepositioner | *i Gotland*, *i Island* och motsvarande öhänvisningar rättades där *på* avses. |
| Precisering i regeltext | *en skål från platsen* blev *en skål vatten från platsen*, i en förmåga som uttryckligen kräver kontakt med platsens vatten. Runor benämns skrift, inte språk. |

Pronomen samordnades i berörda porträtt. Sirenens *näbb* rättades till *mun* för att stämma med porträttets redan beskrivna människolika huvud. Djävulsporträttets oklara *deras främste motståndare* ersattes med *Djävulen själv*, den person som nästa mening och länk redan skiljer från det spelbara släktet. Dessa rättelser följer befintliga beskrivningar och tillför inga nya förmågor.

## Register och kartberoenden

Inga uppslagsord, rubriker, definitionsställen eller länkmål flyttades eller döptes om. *Sídfolk* samordnades med den befintliga stavningen i rubrik och register. *Släkt* rättades till *släkte* där texten avser artindelningen hos apsaror och Yunwi Tsunsdi.

I Index Verborum ändrades länktexter på 90 rader: öarnas prepositioner, den grammatiskt ofullständiga områdesangivelsen *i Svear och götar*, gemen i *de stora skogslanden*, Dasht-e Lūts/Lutöknens *extrem dagshetta* och *det andra gästspelet* under Fritt faktum. De berörda atlasbeskrivningarna och bakgrundsreglerna lästes mot hänvisningarnas innehåll. De språkändrade förmågorna och porträtten har kvar sina befintliga registeringångar; inga nya definierade begrepp behövde läggas till.

Helsingborgs formulering *behöver vara kända* och Lutöknens *extrem dagshetta* samordnades mellan boktext, platsregistret `knowledge/atlas/platser.tsv` och kartoriginalets informationsrutor. Lutöknens två registeringångar samordnades också. SVG-ändringen omfattar endast två `title`-texter. Geometri, namn, synliga etiketter, vyer, färdleder och platsers källstatus är oförändrade; kartberoendeförteckningen behöver därför inga nya poster.

## Faktiska kontroller

- Egen språkgranskning och diffgenomgång med kontroll av avsedd betydelse.
- Jämförelse mot basrevisionen: samtliga rubriker, uttryckliga MyST-mål, Markdown-länkmål och numeriska värden i ändrade bokfiler är oförändrade.
- De nio ändrade igenkänningsbeskrivningarna i Scientia Stirpiums översikt stämmer ordagrant med respektive porträtt.
- SVG-filen kan läsas som XML och är identisk med basrevisionen när `title`-texterna undantas. Den byggda HTML-utgåvans SVG är identisk med källan. Platsbeskrivningarnas rättelser återfinns i samtliga berörda original.
- `rtk make docs` passerade med varningar som fel. De 90 ändrade registerradernas 109 hänvisningar kontrollerades i byggd HTML: målfil och faktiskt genererat fragment finns. Sphinx kan normalisera rubrikfragment; kontrollen följde därför HTML-länkarnas faktiska adresser.
- `rtk git diff --check` passerade.

- `rtk make pdf-scientia-sueciae pdf-scientia-septentrionis` passerade med tomma diagnostikloggar. Samtliga åtta kartutsnitt exporterades på nytt från originalet. De faktiska PDF-sidorna granskades visuellt: Sverige 6, 7, 47, 50 och 53; Norden 7, 8 och 9. Kartor och bildtexter ryms på sidorna, och utsnitten visar de avsedda olika områdena. Detta är ingen ny kontroll av kartornas historiska riktighet eller varje etikett i detalj.

Granskningen är agentens egen genomläsning, inte oberoende språkgranskning, mänsklig expertgranskning eller provspelning. Latinska artnamn och främmande språks translitterering har inte genomgått en fullständig språkvetenskaplig verifiering. Tekniskt giltiga länkar och bevarade tal bevisar inte i sig korrekt språk eller regelbalans.

## Extra kontroll av geografiska prepositioner

På användarens begäran kontrollerades prepositionsändringarna i `7fdc7a5` särskilt mot språkvårdsråd och hänvisningarnas geografiska innebörd. Den första genomgångens byte från *i* till *på* var för generellt för några av registrets områdesangivelser.

### Språkligt underlag

Språkrådets [*I eller på?*, Klarspråk 2010:2, sidan 3](https://www.isof.se/download/18.6c2fff4b176840dc2a41cb37/1608641664422/2010-2-klarsprak.pdf#page=3), skiljer mellan öar och stater men betonar etablerat bruk och variation: *i Japan* är den vedertagna formen, medan både *i* och *på* kan användas för vissa öriken beroende på perspektiv. Även *i Island* kan godtas när staten avses. Alla tidigare förekomster av *i* var alltså inte entydiga grammatikfel.

Mikael Reuters [*I eller på Kimitoön?*, 15 oktober 2008, Institutet för de inhemska språken](https://sprakinstitutet.fi/kolumn/i-eller-pa-kimitoon/), bekräftar att *på Island* är normalt även för landet och att en ö måste skiljas från ett större administrativt område med samma namn. Källorna lästes 2026-12-01; de är äldre språkvårdsråd, inte en fullständig undersökning av dagens språkbruk.

### Tillämpning i böckerna

*På Island*, *på Grönland*, *på Java*, *på Lanka* och *på Madagaskar* behålls där de syftar på öarna eller följer etablerat bruk. *På Sicilien* och *på Gotland* behålls för platser på respektive huvudö. Formuleringar som *i Grönlands bygder* behåller *i*, eftersom prepositionen gäller bygderna. Uppgifterna om länder bedöms i böckernas historiska sammanhang; dagens statsgränser förs inte in i speltexten.

Trettio registerrader preciserades:

- Fjorton hänvisningar till platser i Japan använder nu *i Japan*. *På Japans öar* är grammatiskt möjligt, men det kortare landsnamnet ger här en naturligare områdesangivelse.
- Elva hänvisningar under *Java och sundets öar* använder *i övärlden kring Java och sunden*. Landsbladet omfattar flera öar och sund; den tidigare formuleringen *Sund på Java och sundets öar* kunde inte beskriva läget korrekt.
- Strongyle/Stromboli och Hiera/Vulcano anges med *i Siciliens övärld*, inte *på Sicilien*. Italiens kulturministerium [beskriver ögruppen och dess öar](https://unesco.cultura.gov.it/projects/isole-eolie/) utanför Siciliens kust. De fyra registeringångarna pekar fortfarande på samma atlasbeskrivningar.
- Långhammars anges med *i Gotlands övärld*. [Länsstyrelsens platsbeskrivning](https://www.lansstyrelsen.se/gotland/besoksmal/naturreservat/langhammars.html) placerar området på Fårö. Registerhänvisningen ska därför inte läsas som ett läge på huvudön Gotland.

Detta är agentens tillämpning av källorna på befintligt spelmaterial. Inga uppslagsord, atlasrubriker, länkmål, kartobjekt eller koordinater ändrades. De berörda atlasavsnitten lästes mot samtliga ändrade registeringångar och deras synonymer.

Efter rättelserna passerade `rtk make docs` med varningar som fel. De trettio ändrade radernas trettio länkar följdes i byggd HTML till befintliga målfiler och fragment. Jämförelse med `7fdc7a5` bekräftade oförändrade uppslagsord och länkmål. `rtk git diff --check` passerade. PDF-kartbygget upprepades inte, eftersom tilläggsändringen endast berör registertexter och denna rapport.
