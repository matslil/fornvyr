# Granskning av skriftförteckningen

Datum: 2026-11-28. Basrevision: `9b9f793aaf5aeec66e07ec7816a814f4fecb9092` (`origin/main` vid grenstart). Arbetsgren: `fornvyr-skriftoversikt`. Beställning: global förteckning omkring 1280 och en sida med hälsningar i respektive språk och skrift. De tidigare väsendespråken och deras beslutsstatus har återanvänts. Denna revision omfattar också användarens precisering: djupare undersökning av luckor, bortval av ofärdiga prov, närliggande dateringar och äldre fynd.

## Omfattning och metod

- **72 poster:** 58 historiska skrifttraditioner eller regionala bruk samt 14 väsendespråk. Åtta historiska poster gäller äldre fynd. En separat forskningslogg redovisar bortval och övrig täckning; talen är inte antal unika Unicode-skrifter.
- **72 teckenbilder:** korta hälsningar, välgångsönskemål eller uttryckligt rituella salutationer med latinsk läshjälp och svensk betydelse. High Valyrians bild är latinsk reservform, inte dess egna logogram.
- **Sju av sjutton tidigare luckor fyllda, tio prov borttagna.** [Fördjupningen](fordjupning.md) redovisar resultat per post. Dessutom har thai, Jawi och åtta äldre skriftprov lagts till. Alla galleriposter har nu en bild; detta betyder inte att alla historiska osäkerheter är lösta.
- Källkontrollen skiljer äldre textställen, moderna ordboksdefinitioner, forskningssammanställningar och egna sättningar. Läst omfattning anges i [källorna](kallor.md). Sökträffar räknas inte som fullständig genomläsning.
- SVG-konturer har satts från licensierade fonter med HarfBuzz och fontTools; New Ithkuil har komponerats från grammatisk analys med @zsnout/ithkuil 0.1.122. Alla arbetsfiler, hämtningar och tillfälliga bilder ligger under repositoryts `tmp/`.

## Kontroller och resultat

| Kontroll | Status | Resultat och räckvidd |
| --- | --- | --- |
| Avstämning mot språkbeslut | pass | Dovahzul, High Valyrian och Dothrakis fördelning bevarad. Kandidater har inte upphöjts till beslut. Bortvalda språk återinförs inte. |
| Historisk avgränsning | pass med öppna sakfrågor | Modern förenklad kinesiska och Hangul dateras inte till 1280. Thai 1283 och Jawi 1303 inkluderas enligt närhetsprincipen; äldre fynd behöver inte ha fortsatt bruk 1280. Källdateringar ändras inte. Alla exakta lokala bruk är inte verifierade. |
| Rekonstruktioner | pass | Zarun och vela markeras som egna ord. New Ithkuils Wattáu är ett gemenskapsprov, Enochians Zorge en tolkad rituell hälsning. |
| Tecken och register | pass | 72 unika poster och 72 giltiga SVG-bilder; inga tomma provkort. Alla käll-ID och bildreferenser finns. Sättningen gav inga saknade glyfer. Samtliga SVG har titel, tillgänglighetskoppling och konturer utan externa fonter eller skript. Detta verifierar inte språkens historiska riktighet. |
| Visuell egenkontroll | pass | De tidigare 55 bilderna granskades i första revisionen. De 17 nytillkomna bilderna har granskats i en separat kontaktkarta. Upptäckt fel i mongolisk vertikalsättning och Cirth-kodning rättat. Ingen full paleografisk expertbedömning påstås. |
| Dokumentationsbygge och lokala länkar | pass | Sphinx/MyST med varningar som fel passerar. Sphinx/MyST-bygget med varningar som fel passerar efter fördjupningen. Över 1 400 lokala länkar och bildreferenser på tio berörda HTML-sidor har kontrollerats inklusive målankare; galleriet visar samtliga 72 bilder. Första byggets fel i källankare och en namnkonflikt med atlasen rättades. |
| Blanksteg och leveransomfång | pass | Diff- och filkontroll genomförd. Inga ljudfiler, nya fontbinärer eller nya programverktyg i leveransen. |
| Mänsklig språk- och paleografisk granskning | pending-human | Inte utförd. Modern tryckform, korrekt Unicode och en fungerande parser är inte tillräckliga belägg för historisk riktighet. |

## Särskilda sättningskontroller

Tengwar-provens kodpunkter har jämförts med Alcarins dokumenterade grundtecken och tehta-positioner. För Cirth har Angerthas Morias ljudvärden kopplats till CSUR:s teckengestalter; det felaktiga antagandet att alla certh-nummer kan omvandlas genom en enda konstant offset har tagits bort. Dovahzulfrasen använder enbart fontens kontrollerade grundbokstäver. Sitelen pona använder U+F196C.

Arabisk och syrisk skrift har formats med sammanfogning; höger-till-vänster-proven har kontrollerad visningsordning. Enochian använder logisk latinsk inmatning men omvänd visningsordning. Mongolisk skrift och ’phags-pa sätts samman horisontellt med respektive Noto-fonts sidvända konturer och roteras till vertikal läsning. Det rättar det första försöket, där vertikala mått gav glest åtskilda tecken.

New Ithkuils parser accepterar Wattáu och ger rot `tt`, stam 1, version `PRC` och deklarativ illokution `DEC`; [analysdata](ithkuil-analys.json) bevaras. Detta kontrollerar komposition och versionsval, inte att uttrycket är språkets enda eller officiella hälsning. Ranjana använder uttryckligen DU-fontens devanagarikodning. Kawi använder sina egna kodpunkter med konjunkttecknet U+11F42. Ingen av bilderna är en facsimilkopia av en daterad handskrift.

Fontmetadata kontrollerades. Den först prövade systemfonten Jomolhari hade GPL-villkor i sin metadata, trots en preliminär OFL-etikett i arbetsanteckningen; den ersattes före leverans av Noto Serif Tibetan med kontrollerad OFL. Rättighetsnoterna gäller de faktiskt levererade dokumentbilderna. Nya historiska fontbinärer följer inte med.

## Kvarvarande begränsningar

Den globala inventeringen är ett arbetsunderlag, inte bevis för fullständighet. Lokala skrivhänder, kommersiella förkortningar, teckentraditioner med osäker datering och skriftens gräns mot bild och minnesstöd behöver fortsatt fackgranskning. Att en hälsning saknas i galleriet betyder varken att den var omöjlig att uttrycka eller att kulturen saknade skrift.

Extern länkåtkomst har kontrollerats separat. Flera källsidor kan läsas genom söktjänstens textåtergivning men blockerar direkta HTTP-anrop med 403/406/429, och vissa kräver JavaScript. Detta är inte redovisat som ett godkänt heltäckande externt länktest. Källregistret anger läst omfattning; bland annat mandaiska och några tidsmässiga gränsfall har svagare underlag än de direkta textställena.

De tio bortvalda historiska proven och High Valyrians logogram finns inte i galleriet. High Valyrian har fortsatt ett latinskt prov. De sju fyllda luckorna har olika källstyrka: fornnubiska och fornuiguriska har konkreta brevformler, medan Nôm och chamisk typform överförs uttryckligen från senare dokumentation. Tanguts namo är en läshjälp från sanskritförlagan, inte ett rekonstruerat tangutiskt uttal. För flera andra poster har en uttryckligt normaliserad eller extrapolerad form valts i stället för exakt manuskriptortografi. De kan användas som jämförelseprov i projektarbetet, men ska inte beskrivas som expertvaliderade repliker från 1280.

## Kontroller av fördjupningen

De nya skriftprovens bokstäver och kodpunkter har jämförts med fontstöd och teckennamn. Akkadisk ul kontrollerades särskilt mot ORACC: tecknet heter U GUD i Unicode. Fornuiguriska sätts horisontellt från höger till vänster med Noto Serif Old Uyghur. Hieroglyfprovet använder den belagda kortföljden S34–U28–S29 i en egen linjär uppställning. Alla nya fontmodeller har OFL i metadata. Befintliga väsendespråks text, läsning, parningsstatus, anmärkning och källhänvisningar jämförs maskinellt med ingångsversionen; endast High Valyrians rubrik förtydligas till latinsk läsversion.
