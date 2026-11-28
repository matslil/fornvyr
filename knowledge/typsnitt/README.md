# Typsnitt och inmatning för språkvalen

För fullständiga korta hälsningar med teckenbilder, läsning och betydelse, se [skriftgalleriet](../skrifter/README.md). Det omfattar även historiska skrifter från hela världen för 1280 och äldre fynd. Ofärdiga prov har uteslutits; sökresultat och bortval finns i [fördjupningen](../skrifter/fordjupning.md).

Kontrollerat 2026-11-28. Här finns **sju oförändrade typsnitt**, deras licensmeddelanden och [filmanifest med källor, revisioner och SHA-256](manifest.json). Licenstexternas radslut är normaliserade till LF och avslutande blanksteg borttagna; ordalydelsen är bevarad. De är skrivhjälp för [språkurvalet](../vasen-och-sprak.md), inte en översättare eller en garanti för korrekt grammatik. Typsnitten tillhör sina upphovspersoner och omfattas av sina egna villkor, inte Fornvyrs CC BY-NC-licens.

## Hämta och installera

Öppna en fontlänk nedan och spara TTF- eller OTF-filen. I en lokal kloning ligger filerna under `knowledge/typsnitt/`. Dubbelklicka på filen och välj installation i systemets typsnittshanterare. Starta om skrivprogrammet om fonten inte visas. Installationen är användarens val; inget har installerats i systemets fontkataloger av detta arbete.

Välj sedan fonten för den text som ska använda den. Använd ett program med OpenType-stöd, exempelvis LibreOffice Writer. För skrifter i privat Unicode-område behövs också rätt teckeninmatning; att byta font på latinsk text translittererar inte automatiskt till Tengwar eller Cirth. Spara en läsversion med latinska bokstäver bredvid egna inskrifter.

| Typsnitt och fil | Användning | Medföljande villkor |
| --- | --- | --- |
| [Alcarin Tengwar Regular](alcarin/AlcarinTengwar-Regular.ttf), 0.83 | Tengwar för Quenya och Sindarin | [OFL 1.1](alcarin/OFL.txt), reserverat fontnamn Alcarin |
| [Constructium](constructium/Constructium.ttf), 2026.09.21 | Cirth, latinska språk och transkriptioner, IPA, Solresoltecken | [OFL 1.1](constructium/OFL.txt) |
| [Comic Dragon Runes Medium](comic-dragon/ComicDragonRunes_Medium.ttf), version 1 | Dovahzuls drakskrift | [OFL 1.1](comic-dragon/OFL.txt), [arkivets licensmeddelande](comic-dragon/UPSTREAM-LICENSE.txt) |
| [nasin nanpa](nasin-nanpa/nasin-nanpa-4.0.2.otf), 4.0.2 | Toki Ponas sitelen pona | [MIT](nasin-nanpa/LICENSE.txt) |
| [Ithkuil Basic](ithkuil-basic/IthkuilBasic.ttf), revision i manifestet | New Ithkuils sammansatta tecken | [OFL 1.1 och upphov](ithkuil-basic/OFL.txt), extraherade ur fontens metadata |
| [EnochianOpen](enochian/EnochianOpen.otf), 001.000 | Enokianska alfabetet | [OFL 1.1](enochian/OFL.txt), reserverat fontnamn EnochianOpen |
| [Litterae Ignotae](litterae-ignotae/LitteraeIgnotae.ttf), 001.000 | Lingua Ignotas bokstäver | [Uttryckligt tillstånd med krav på erkännande](litterae-ignotae/PERMISSION.txt), ur fontens metadata |

OFL tillåter användning, inbäddning, ändring och återdistribution med licensens villkor; fonten får inte säljas ensam. MIT kräver att upphovs- och licensmeddelandet bevaras. WurdBendurs font har ett eget generöst tillstånd med krav på bevarat erkännande. Behåll alltid de medföljande meddelandena när fontfilerna delas. [OFL:s utgivare](https://openfontlicense.org/) beskriver användning och inbäddning. Projektets samlade upphovsuppgifter finns i [erkännandena](../../ERKANNANDEN.md).

## Täckning av alla 14 kvarvarande språk

| Språk eller variant | Skrift i detta paket | Praktisk inmatning |
| --- | --- | --- |
| Quenya | Tengwar med Alcarin; latinsk läsversion med Constructium | Tecken ur Alcarins karta, med valt Quenya-läge. |
| Sindarin | Tengwar med Alcarin; latinsk läsversion med Constructium | Tecken ur Alcarins karta, exempelvis Beleriand-läget. Lägena har olika stavningsregler. |
| Neo-Khuzdul, självständig rekonstruktion | Cirth med Constructium; latinsk läsversion | Privat kodning enligt Cirth-kartan. Angerthas Moria är en grafisk och ortografisk modell, inte ett medföljande språklexikon. |
| Na’vi | Latinsk ortografi med Constructium | Vanlig text, inklusive `ä`, `ì` och apostrof. |
| Dothraki | Latinsk transkription med Constructium | Vanlig text; inget nytt eget alfabet införs för jättar och bergtroll här. |
| High Valyrian | Latinsk transkription med Constructium | Bevara `ā ē ī ō ū ȳ ñ`. Valyriska logogram ingår inte; se avgränsningen nedan. |
| Dovahzul | Drakskrift med Comic Dragon Runes | Fontens egen tangentkodning; specialrunor måste matas in särskilt. |
| Solresol | Siffrorna 1–7 eller stavelser med Constructium; även teckenstöd | Bevara ordgränser. `do re mi fa sol la si` motsvarar `1 2 3 4 5 6 7`. |
| Láadan | Latinsk ortografi med Constructium | Bevara tonmarkeringar, exempelvis `á é í ó ú`. |
| Lojban | Latinsk standardortografi med Constructium | Vanlig text, med språkets betydelsebärande apostrofer och punkter. |
| New Ithkuil | Ithkuil Basic; latinsk läsversion med Constructium | Fontens kompositionskodning efter morfologisk analys; inte vanlig romaniserad text direkt. |
| Toki Pona | sitelen pona med nasin nanpa; latinsk läsversion | Latinska ord med ligaturer eller UCSUR-tecken. |
| Lingua Ignota, fri rekonstruktion | Litterae Ignotae; latinsk läsversion | Latinska tangenter väljer teckengestalterna. Fonten återskapar inte en förlorad grammatik. |
| Enochian | EnochianOpen; latinsk läsversion | Fonten kodar 21 bokstäver på latinska versaler. Textriktning och layout behöver hanteras separat. |

## Inmatning och kontrollerbara prov

### Tengwar och Cirth

Alcarin följer en egen utvidgning av Free Tengwars privata kodning. Använd [Alcarins teckenkarta](https://github.com/Tosche/Alcarin-Tengwar/tree/a4530d430ea01871b0b0a54d1de218d2ffde0ea5/Character%20mapping) och [manual](https://github.com/Tosche/Alcarin-Tengwar/blob/a4530d430ea01871b0b0a54d1de218d2ffde0ea5/PDFs/Alcarin%20Tengwar%20User%20Manual.pdf). Tangentbordslayout för macOS finns i samma uppströmsprojekt. I en Unicode-teckenväljare kan tecknen väljas efter kodpunkt och klistras in i dokumentet.

För ett tekniskt visningsprov, klistra in `` och välj Alcarin Tengwar. Kodpunkterna är `U+E000 U+E001 U+E002`. Detta är tre tecken, ingen översatt mening.

Constructiums Cirth följer det privata området som redovisas i [CSUR/UCSUR-registret](https://www.kreativekorp.com/ucsur/). Klistra in `` och välj Constructium: `U+E080 U+E081 U+E082`. [Constructiums karta](https://www.kreativekorp.com/charset/font/Constructium/) visar tecknen. Välj därefter rätt ljudvärden för det Cirth-läge som används.

Privata kodpunkter är inte standardiserade Unicode-bokstäver. Alcarins utvidgningar överlappar dessutom andra skrifters områden i Constructium. Använd rätt font för varje textstycke; anta inte att ett fontbyte bevarar samma tecken. De tidigare lokala Glǽmscribe-bildernas interna kodning är inte direkt utbytbar mot dessa fonter.

### Drakskrift

Skriv `drem yol lok` med Comic Dragon Runes för ett enkelt prov med grundtecken. Fonten använder latinska tangentplatser, även siffror och versaler för andra tecken; dessa är inte nödvändigtvis bokstäver eller tal i den skrivna draktexten. Vanliga bokstavspar som `aa` ersätts inte automatiskt med en enda specialruna i det kontrollerade provet. Använd fontens tangentkarta, inte en allmän sök-och-ersätt-regel från ett annat draktypsnitt.

[Upphovspersonens presentation via Thuum.org](https://www.thuum.org/?page=16), daterad 2014-12-03, länkar till [fontens distributionssida](https://fontlibrary.org/en/font/comicdragonrunes) och tangentkarta. Font Library anger OFL; samma licens anges inne i den medföljande fonten och i arkivets licensmeddelande. Den lästa presentationen identifierar upphovspersonen som hiith. Tangentkartans äldre forumlänk gav 403 vid uppföljningen; [det lokala teckenprovet](teckenprov.svg) visar därför också fontens versaler och siffertangenter för manuell jämförelse. Full translitterering är inte språkgranskad.

### Sitelen pona

Välj nasin nanpa och skriv `toki pona` med OpenType-ligaturer aktiverade. Provet ska bli två ordtecken. Alternativt kan UCSUR-formen `󱥬󱥔` klistras in: `U+F196C U+F1954`. Den vanliga 4.0.2-filen som medföljer stöder både inmatningssätten. Helvetica-varianten från uppströmsprojektet ingår inte.

[Upphovsprojektets instruktion](https://github.com/ETBCOR/nasin-nanpa/tree/6273da70477b17a58fb3f98e605360df178cf3e9) beskriver även kombinationstecken och namnkartuscher. Tidigare arbetsanteckningars OFL-etikett var felaktig för denna font: paketets LICENSE och fontens licensfält anger **MIT**.

### New Ithkuil

Ithkuil Basic använder särskilda inmatningssekvenser för huvudtecken, tillägg och diakritiska tecken. Exempelvis väljer `p` ett konsonanttecken; `^` och `_` används för positionering. OpenType-funktionen `ccmp` behövs för kompositionen. Följ [upphovspersonens teckenkarta](https://github.com/shankarsivarajan/IthkuilBasic/blob/0e94738ecfe5f3b89f5533b243b555d038500c65/documentation/character_mapping.pdf).

En vanlig romaniserad mening måste först analyseras och kodas till skriftens struktur. Fonten gör inte den grammatiska analysen. `p` i vårt teckenprov verifierar inmatningsmekanismen, inte en fullständig mening. Licens och upphov finns i den faktiska TTF-filens metadata; de har även återgivits i en läsbar licensfil. Fontens versionsfält saknar versionsnummer, varför manifestet låser Git-revisionen.

### Litterae Ignotae och Enochian

Med Litterae Ignotae kan `A B C` användas som teckenprov. Upphovspersonens tillstånd ligger i fontens copyrightfält och följer oförändrat med som separat text. [WurdBendurs ursprungssida](https://www.deviantart.com/wurdbendur/art/Litterae-Ignotae-Font-173602275) gav 403 vid uppföljningen; licensbedömningen bygger på meddelandet i den bevarade lokala fontfilen, inte på en fontkatalogs etikett.

EnochianOpen kodar `A B C D E F G H I L M N O P Q R S T U X Z`. Skriv exempelvis `ABC` för att kontrollera tre tecken. Fonten saknar kodad vanlig blankstegsglyf; mellanrum och interpunktion behöver en annan font eller separata textrutor. J/V och andra transkriptionsvarianter måste normaliseras medvetet. Fonten sköter inte automatiskt höger-till-vänster-layout: behåll en logisk latinsk läsversion och sätt skriftbildens teckenordning separat. [Luke Meyers beskrivning](https://gitlab.com/lukem/enochian-font/-/blob/main/README.md) anger manuskriptmodell och bokstavsmappning. Ingen ny font baserad på den tidigare lokalt använda Digital Type Foundry-fonten har skapats.

## Avgränsningar och källkontroll

High Valyrians egna tecken har undersökts genom Petersons teckenunderlag och [Dercomais presentation av Valyrian Advanced](https://www.reddit.com/r/HighValyrian/comments/1ep4lp9/a_high_valyrian_glyph_font/). Den tidigare provfonten saknar licensmeddelande i de kontrollerade metadatafälten, och någon tillåtande återdistributionslicens har inte verifierats. Därför medföljer en fungerande latinsk transkription via Constructium, men ingen valyrisk font. Detta är en kvarvarande granskningsfråga, inte ett påstående om att ingen sådan licens kan finnas.

Läst underlag omfattar de distribuerade licensfilerna, fontmetadata, relevanta inmatningsavsnitt och teckenkartor. [Manifestet](manifest.json) pekar ut de exakta fontrevisionerna; [granskningen](../sprakprov/granskning.md) redovisar kontrollerna. Typsnittslicenserna ger inte i sig rätt att importera ordböcker, läromedel eller bilder från språkens ursprungsverk.

[Teckenprovet](teckenprov.svg) är satt från de medföljande fontfilerna. Det visar att tecknen kan återges och hur inmatningarna skiljer sig. Det är inte en samling validerade språktexter.
