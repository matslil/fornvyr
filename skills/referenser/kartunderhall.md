# Håll Mundors kartor och platsbeskrivningar samstämmiga

Använd vid varje ändring av karta, gräns, platsnamn, platsläge, ruinstatus, vatten, terräng eller färdled. Detta gäller även en ändring som börjar i löptext.

## Gemensamma original

`story/bocker/scientia-mundi/kartor/mundor-atlas-1280.svg` är gällande kartoriginal. Region-, lands- och detaljkartor är namngivna `<view>` i samma SVG. Lägeskartor visar samma geografi och markerar ett utsnitt; de är inte egna geografiska original. Håll samtliga bildlänkar till detta original. Eventuella exportbilder är härledda och skall förnyas tillsammans; kopiera aldrig ett utsnitt och börja underhålla dess geografi separat.

Visa lokala kartblad som egna `<figure class="kartblad">` med `<img src="…/mundor-atlas-1280.svg#vy-id">` och en länk till samma vy för förstoring. Detta återanvänder fil och kartlager men ger varje utsnitt en separat bild i boken. Ange `aspect-ratio` som vybredd/vyhöjd enligt `kartberoenden.json`, beskrivande alternativtext och bildtext med orientering. Ändras en vys mått skall också bildens proportioner uppdateras. Registrera alla inbäddningar i beroendefilen; använd det publicerade gemensamma originalet, inte en kopia i `_images`.

Kontrollera fragmentbeskärningen i byggd HTML på bred och smal skärm samt vid utskrift. Att bilden laddas räcker inte: jämför synliga orter med motsvarande fristående vy och kontrollera att flera utsnitt på samma sida förblir olika. Om en ny publiceringsform inte stöder SVG-vyer skall separata härledda bilder exporteras från samma original. Dokumentera då originalets revision eller kontrollsumma, vy-ID, utsnitt och exportinställningar; förnya alla berörda exporter i samma ändring och jämför dem visuellt. Det behövs inga rasterexporter för den nuvarande HTML-publiceringen.

PDF-utgåvorna använder automatiska rasterexporter enligt [PDF-anvisningen](https://github.com/matslil/fornvyr/blob/main/engineering/documentation/pdf/README.md). Vid ändrat original, vy-ID eller lagerregel: bygg berörda böcker på nytt och kontrollera kartorna i själva PDF:erna. Vid ny inbäddning skall vy-ID:t också finnas i `PDF_MAP_VIEWS`. Exportens mått hämtas ur SVG-originalet; kopiera inte koordinater till PDF-konfigurationen. Kontrollsumma, vyparametrar och Playwright-version sparas med exporterna under `_build/pdf-maps/`; den låsta Playwright-versionen bestämmer Chromium-versionen.

`knowledge/atlas/platser.tsv` håller stabila plats-ID:n, namn, typ, koordinater och källstatus. `fardleder.json` håller ändpunkter och färdlinjer. `politiska-omraden.geojson` håller den nordiska gränsgeometrin, och `kartberoenden.json` förtecknar berörda vyer och kapitel. Filerna och SVG ändras tillsammans; dokumentationsbygget ritar inte om dem. Geografiska koordinater använder longitud, latitud; SVG använder originalets dokumenterade projektion. En etikett får flyttas utan att ortens punkt flyttas.

## Skalstockar

Lokala ortsblad och byggnadsplaner enligt [ortsmallen](ortsbeskrivning.md) kan ligga som egna vyer utanför världsvyns koordinatyta i samma SVG-original. Deras lokala koordinater anger samband inom bladet och får inte tolkas genom världens latitud- och longitudprojektion. Den geografiska kopplingen är ortens befintliga plats-ID och överordnade kartblad. Dokumentera vy, inbäddning, bildens hus och planens underlag. Markera schematiska blad med `typ: schematisk` i skalmanifestet och utan påhittad kilometerskala. PDF exporterar samma vy ur originalet.

Varje geografisk vy i originalet ska ha en synlig skalstock längst ner. Anpassa längd och enhet till utsnittet; använd km eller uttryckligen mil om 10 km, inte en odefinierad historisk mil. Uppdatera `knowledge/atlas/skalor.json` tillsammans med SVG. Kartnyckeln är ingen avståndskarta.

Atlasens horisontella axel följer latitud. Skalstocken gäller därför nord–syd; öst–västlig skala varierar med breddgrad och får inte framställas som konstant. Vid ändrad projektion måste skalornas beräkning omprövas. Vid ändrat utsnitt ska skalstocken flyttas och läsbarheten kontrolleras. Kontrollera direkt SVG, inbäddad HTML och exporterad PDF; bara den aktuella vyns skalstock ska visas. Arkiverade, schematiska kartor får ingen påhittad exakt skala.

## Gränser och årtal

Länder har skarpa gränser i Mundor. Förklara inte detta som en förenkling i speltexten. Om ett område har verkligt konkurrerande territoriella anspråk lämnas det utanför ländernas polygoner och får en egen områdespost med tom landstillhörighet. Sådana bygder är inte obebodda eller rättslösa: deras människor, egna bruk och makthavare beskrivs. Kulturutbredning, kyrkoprovins, skatt, förbund och rikstillhörighet är skilda saker och får inte ritas som samma gräns.

Avgör platsens tillstånd vid 1280, inte vid besöksmålets nutida namn. En äldre bosättning utan senare belägg får enligt användarbeslut behandlas som ruin om inget ersatt den. Senare omnämnande får extrapoleras bakåt när platsen rimligen bör ha funnits. Kontrollera känd förstörelse, flytt, ersättningsbebyggelse och byggnadsfaser innan antagandet används. Bevara evidens och motivering i knowledge; tystnad i källorna blir inte ett nytt belägg för övergivande.

När väg eller sjöled saknar exakt äldre sträckning, jämför yngre stråk med terräng, vad, hamnar, landhöjning, våtmarker och kända ombyggnader. Undanta moderna kanaler, dammar, järnvägsbankar, motorvägar och utdikningar. Rita överfart och omlastning där sådan behövs. En sjöled får inte dras genom ett känt fall som om det saknades.

## Arbetsgång vid ändring

1. Läs berörda poster och `kartberoenden.json`. Lista vad som ändras och vilka bokkapitel, kartvyer, närliggande platser, ledändpunkter och registeruppslag som påverkas. Sök också namnet och ID:t i hela repot; beroendeförteckningen är inte ett skäl att bortse från nya hänvisningar.
2. Uppdatera sakuppgift, geodata och SVG i samma ändring. En delad gräns använder samma koordinater i båda landspolygonerna. Omstritt land skall inte samtidigt ligga inne i något land. Behåll stabila ID:n vid namnbyte och ändra länkar vid faktisk ID-flytt.
3. Kontrollera världsbild, regionbild, landsbild, lägesbild och detaljblad. En ny ort får inte försvinna utanför ett för snävt utsnitt; flytta etiketten med hänvisningslinje om det behövs. Ett mindre utsnitt får visa färre etiketter för läsbarhet men får inte ge andra lägen, namn eller tillhörigheter.
4. Kontrollera XML, unika ID:n, fragmentmål, koordinater mot registret, polygonernas giltighet och överlapp, färdleders ändpunkter, land-/vattenpassage, symboler och symbolförklaring. Läs plats- och reseskildringen mot kartan. Vid borttagning skall inga linjer peka på en försvunnen plats.
5. Bygg med `rtk make docs` och följ de berörda kartlänkarna i webbläsare. Granska samtliga påverkade skalor visuellt, även smal skärm och täta etiketter. Kontrollera att det byggda SVG-originalet överensstämmer med källan. En XML-kontroll bevisar varken läsbarhet eller historisk riktighet.
6. Uppdatera [Index Verborum](../maintain-index/SKILL.md), underlagets ändringslogg, kartberoenden och faktiska kontrollresultat. Ange om en uppgift är belagd, extrapolerad eller skapad. Leverera kartor, text och underlag tillsammans.

## Gränsfall att pröva

- By blir ruin: ändra symbol, platsbeskrivning, boendemöjlighet och färdledens serviceuppgift, inte bara namnet.
- Hamn flyttas: uppdatera platsprick, ledändpunkt och kustkontakt; en flyttad etikett räcker inte.
- Land delas: uppdatera båda polygonerna, grannskap, uppbörd, tillträde, samtliga utsnitt och lokal text.
- Område omtvistas: ta bort det ur alla berörda landspolygoner; bevara dess orter, folk och lokala ordning.
- Bara typsnitt eller etikettläge ändras: geografin kan vara oförändrad, men läsbarheten skall kontrolleras på alla berörda skalor.
