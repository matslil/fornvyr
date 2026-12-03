# Granskning av ortsblad

Basrevision: `95e6c7e8b536`. Arbetet omfattar 41 orts- och anläggningsblad, 60 byggnadsblad och 19 personporträtt. De 101 schematiska kart- och planvyerna ligger i atlasoriginalet; geografiska koordinater och landgränser ändras inte.

## Inventering och avgränsning

[Ortsinventeringen](ortsinventering.json) anger ort, stabilt plats-ID, kapitel, vy, bild och hus-ID:n. [Byggnadsinventeringen](byggnadsinventering.json) anger ortens kartnummer, plan, analogi och personanknytningar. [Registerändringarna](registerandringar.json) förtecknar nya fördjupningar och sökingångar.

Trettiotalet byar, köpbygder, städer och hamnar kompletteras med åtta kungsgårdar, kloster och borgar samt tre bergsarbetsplatser. Birka, Helgö, Ismantorp och Eketorp är fortsatt ruiner; Omberg är ett berg. Världsatlasens övriga orter ingår inte i denna antagna Sverigeomfattning.

## Kontroller

Agentens egen genomläsning omfattar orternas vardagsförlopp, alla personporträtt, byggnadsbladens rum och tillträde, ortsmallen och registerfördjupningarna. Historiska luckor och extrapoleringar redovisas i [underlaget](underlag.md) och [personfälten](personfalt.md). [Bildjämförelsen](bildjamforelse.md) beskriver de tolv miljöbildernas landmärken och byggnadsgrupper.

| Kontroll | Resultat |
| --- | --- |
| Ort och byggnad | Pass: 41 blad med samtliga åtta underrubriker efter namn/läge; 246 numrerade besöksmål; 60 byggnadsplaner med 360 förklarade rums-/funktionsnummer. |
| Personfält | Pass för redovisning: 19 porträtt × 13 efterfrågade fält, inklusive uttryckliga kunskapsluckor. Detta är inte 247 belagda uppgifter. |
| Bild och plan | De tolv miljöbilderna och de två korrigerade bilderna har lästs visuellt. Alla 101 lokala vyer har granskats i kontaktark; korrigerade och avvikande planer även i full storlek. Kontrollen avser läsbarhet, byggnadsform, passagemöjlighet, bildens huvudgrupper och kartnummer. |
| SVG och publicering | Pass: unika SVG-ID:n, alla 101 nya kartbilder finns i PDF-underlaget, ingen text utanför kartbladen vid Chromium-rendering. Världsatlasens tidigare innehåll är identiskt efter borttagning av tilläggen och normalisering av blankrader. |
| HTML och PDF | Pass: strikt HTML-bygge utan varningar. Samtliga tolv PDF-böcker byggda utan varningar; sidreferenserna stabiliserades efter två omgångar. Scientia Sueciae: 309 sidor, inga olösta sidreferenser eller textblock utanför sidkanterna; samtliga 106 kartbildtexter (101 nya, fem regionala) och 120 nya namngivna mål finns i PDF. Visuella stickprov omfattar ortskarta, rumstabell, Alsnö, Lund, Sankt Olof, Ragnhildsholmen och personporträtt. |
| Register | Pass: 165 hänvisningar till orter, byggnader, porträtt, familjeanknytningar, gillen och termer finns i registret och leder till byggda HTML-mål. Innehållets samband har granskats mot den utlovade fördjupningen; dubbletter efter ankarrättningen togs bort. |
| Språk | Egen genomläsning. Bland rättelserna finns tappade bisatser efter semikolon, formuleringen om vagnshjul och hovar samt en metakommentar om hantverksskrån som ersatts med speltext. Etablerade ortnamn behålls. |
| Diff | `git diff --check` utan fel. |

Granskningen rättade även Näs tornläge, trähusfärgen på Torsångs kyrka, bron i Örebro, landläget för Adelsö kyrka och tornformen på Ragnhildsholmen. Alsnös plan skiljer källare, bottenvåning och övre sal. Sankt Olofs kyrka fick lokal planform efter läst museirapport; Lund fick korsarmar och separat kryptvy. Korsformiga kyrkors kyrkogårdslinje flyttades utanför byggnaden.

Den sista jämförelsen av bild och karta gjordes i tolv bildpar. Kalmars fyra murtorn, Näs trähägnad och Torsångs raka träkor rättades och återexporterades före den slutliga PDF-kontrollen. Kalmars korrigerade karta kontrollerades även i slut-PDF.

Kartorna är schematiska spelunderlag. De garanterar inte arkeologisk exakthet, mätta avstånd, alla historiska fastigheter eller individuella lägen för varje skymt tak i en målning. Möblering och många innerväggar är skapade enligt redovisade analogier. Personundersökningen är begränsad till de lästa källorna; varken fullständig diplomgenomgång eller personförteckning över husens hela historia påstås.

Ingen mänsklig historisk expertgranskning, oberoende review eller provspelning har genomförts inom detta arbete. Processändringarna är förslag i PR.
