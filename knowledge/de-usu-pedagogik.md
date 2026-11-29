# De Usu: regelkoppling till De Natura och pedagogisk omarbetning

## Uppdrag och bas

Efter merge av PR #20 beställer användaren att De Naturas samband beskrivs regeltekniskt, struktureras pedagogiskt för en ny spelare och skrivs in i De Usu. Användaren anger uttryckligen att De Usu ska använda begripligt bruksspråk, inte en samtida lärd mans berättarröst.

Bas: `0cba3a70fb52edb8b0124cf078252dd9580bea4f` på `main`, arbetsgren `feat/de-usu-pedagogik`. Ändringen omfattar De Usu, dess navigation, närliggande ingångar och formulär samt denna spårning. De Naturas tre kapitel bevaras. Äventyrsspecifika väsen flyttas inte till världens böcker.

## Pedagogisk disposition

Den tidigare sammanhängande magitexten blandade tillgång, omfattning, kostnader och många specialfall. Den nya läsordningen är:

1. [Börja använda magi](../story/bocker/ars-magica-de-usu/magi.md): mål, förklarade termer, faktum–förmåga–färdighet, ett genomräknat kontaktförsök och sedan kopplingen till tregrunden och de fyra ursprungen.
2. [Välj och beskriv dina förmågor](../story/bocker/ars-magica-de-usu/formagor.md): utgå från ett önskat verk eller mänskligt värv, välj en färdig förmåga eller skriv en tydligt avgränsad ny. Egen natur och lärande behandlas här.
3. [Använd magi i spel](../story/bocker/ars-magica-de-usu/magi-i-spel.md): handling → tillåtelse → omfattning och villkor → motstånd → utfall. Lika, misslyckande och förbrukade fria användanden förklaras uttryckligen.
4. [Ritualer och bestående magi](../story/bocker/ars-magica-de-usu/ritualer-och-bindningar.md): större arbeten, gruppens bidrag, priser, ankare, föremål, motmagi och det befintliga ritualexemplet.
5. [Andar, gudar och andra magiska fenomen](../story/bocker/ars-magica-de-usu/fenomen.md): uppslag efter aktuell fråga, från kontakt och bistånd till sinnen, kropp, död, färd och landskap.

Introduktionen går att använda tillsammans med den valda förmågan utan att hela uppslagskapitlet måste läsas först. Bokens första URL är fortsatt `magi.html`, så generella inkommande länkar och omslagsnavigation har samma mål. Val av förmågor och Sivs förmågeförteckning får mer precisa länkar. README används fortsatt bara i repot.

Värvstabellen samlar de mänskliga rollerna i De Natura efter deras spelbara funktioner; den skapar inte yrkesklasser. En prästtitel, läsning, språk eller hantverk ger inte automatiskt magisk tillgång. Egen natur behöver däremot inte beskrivas som inlärd invigning. Därför har ordet ”inlärda” tagits bort från grundreglernas korta Vävkunskapsbeskrivning och formulärets förankring breddats.

## Spårning från De Natura

Underlag är [tregrunden](../story/bocker/ars-magica-de-natura/tregrunden.md), [verkningssätten](../story/bocker/ars-magica-de-natura/verkningssatt.md) och [människornas värv](../story/bocker/ars-magica-de-natura/manskliga-utovare.md). Deras historiska underlag ligger kvar i respektive knowledge-fil. Uppdraget utvecklar spelregler och förklaringar utifrån befintlig fiktion; ingen ny historisk forskning eller nya anspråk om praktik 1280 tillförs.

| Samband i De Natura | Regelmässig tillämpning och hem |
| --- | --- |
| Form, livsvilja och väv | Introduktionens tre frågor avgör metod, självständig vilja och samband; inga tre nya färdigheter eller energipooler. |
| Egen natur | Förmågekapitlet skiljer kroppslig förutsättning, ständig övernaturlig egenskap och aktiverat verk. Ett artnamn ger inte allmän magi. |
| Övad konst, namn, sång och språk | Förankring och avgränsad förmåga behövs. Metoden kan anpassas med gruppen men ger inte fler handlingar; språkkunskap ensam ger ingen makt över talaren. |
| Alkemi, smide, bilder och ristningar | De nio förmågorna bevaras; ritualkapitlet skiljer tillverkning, användning, ankare och fortsatt försörjning. |
| Inre övning och mänskliga värv | Välj ett konkret verk och förmåga, inte ett paket av alla traditionens krafter. Lärande följer grundreglernas utveckling. |
| Andekontakt, förfäder och svaga kroppsliga band | Fenomenkapitlet skiljer osynlig ande från framträdande spöke, kontakt från svar och själens verkliga plats från graven. |
| Bistånd, förbund och tvång | Olika mål med olika tillåtelse och färdighet. Ingen obligatorisk kedja av fem slag; lyckad förhandling ger det avtalade. Gåva till ande är inte automatiskt gudstillbedjan. |
| Gudakraft, tillbedjan, många/få mottagare | Stadig gåva, större ritual och enastående under skiljs. Ingen automatisk anhängarbonus eller dolt samtyckesslag efter framgång. |
| Änglar, helgon, reliker och naturgudar | Ange faktisk aktör och förmedlingsband; fler mellanled ger inga extra turer eller bonusar. Platsande och naturgud är inte samma mål. |
| Bunden verkan, föremål, eder och förbannelser | Effekt, utlösare, ankare, varaktighet, försörjning och brytvillkor anges. Bunden verkan är inte en femte kraftkälla. |
| Skapade tjänare, rörelse utan vilja | Bundet mönster, hinder eller fara skiljs från en självständig person. Direktstyrd hjälpare använder styrarens tur. |
| Hamnskiftning och förstening | Konkreta kroppsliga möjligheter och återväg; inga automatiskt nya färdigheter, läkta skador eller extra turer. Fullständig besegring kan inte köpas med ett övertag. |
| Illusion, osynlighet och dold närvaro | Påverkade sinnen och avslöjande anges. Sken bär inte vikt, osynlighet stoppar inte alla andra sinnen och genomskådande ger inte andesyn. |
| Sinne, musik, rädsla och begär | Vanlig påverkan skiljs från övernaturlig. Direkt skada kräver attacktillåtelse; tvång följer avtalade insatser och gruppens gränser. |
| Drömmar, bud, minnesspår, spådom och öde | Begränsad fråga och faktisk förbindelse. Framgång ger användbar sanning; framtida fria val förblir öppna. Lycka/olycka måste ha konkret verkan. |
| Läkande, sjukdom och livstärande | Orsak, band och kvarstående skada skiljs. Ordinarie behandling och tider gäller; livsvilja blir inte överförbara blodpoäng. |
| Död, själens mottagande och återkomst | Levande vård, spöke, rörligt lik och återförande skiljs. Stort projekt behöver just själens kontinuitet, vilja, boning, kropp och väg. Fenix är inget generellt läkande undantag. |
| Andefärd, portar och stjärnor | Kropp, återväg, konkret färd och omfattning. Andefärd till annan värld kringgår inte stor magi. En redan tillgänglig passage kräver inte att resenären kan skapa den. |
| Eld, väder, växtlighet och plats | Avgör vad som faktiskt ändras och vem som verkar. Vanliga följder skiljs från magisk utbredning; samma exponering ger inte dubbel omedelbar skada. |
| Förmågor att tåla, angripa och hindra | Salamander, drake och basilisk används för att förklara avgränsning, upptäckbara motdrag och handlingsregler, inte för att skapa nya artvärden. |

## Vad som bevaras och vad som preciseras

De nio ursprungliga förmågornas tabell, omfattningstabellen och hela det tidigare ritualexemplet har jämförts maskinellt med bastexten och är ordagrant bevarade. Grundmotstånden +2/+4/+6, högsta-värdet-regeln, gruppattackens fördelade marginal, två upprätthållna effekter, två aktiva permanenta föremål, ordinarie återhämtning, priser och risken för frivilligt accepterad kostsam framgång består.

De tidigare avsnitten har följande hem: tillgång i introduktion/förmågor; fem steg och omfattning i magi i spel; villkor och bestående effekter i ritualer; startförmågor i förmågor; mirakel och gränsfall i fenomen, med motmagi i ritualer. Avsnittet om misslyckande ligger nu tillsammans med de vanliga utfallen. Materialet om skydd, priser och återkomst har inte tagits bort för att det flyttats.

Följande är nya eller uttryckligare regelpreciseringar, inte enbart layout:

- **Ständiga egenskaper:** en avgränsad övernaturlig rollpersonsegenskap använder en specialförmåga men ingen plats för upprätthållen besvärjelse. Den lånas inte automatiskt ut eller utvidgas. Kroppslig natur skiljs från en aktiverad effekt. Detta följer De Naturas skillnad mellan salamanderns natur och ett nygjort skydd.
- **Hamnskiftning:** det nya fullständiga exemplet *Lånad varghamn* visar aktivering, ankare, återgång, sinnen, utrustning och bevarade spelvärden. Det upptar en vanlig förmågeplats och en underhållsplats medan det verkar. Det är en ny föreslagen avgränsning, inte en tidigare speltestad förmåga. Vargskinnets ankare är ett Mundorval inom redan etablerade hamnskiftesmotiv.
- **Fortsatt kontakt:** en magisk samtalsförbindelse som behöver hållas öppen räknas bland upprätthållna effekter. Vanlig fortsatt konversation eller avslutad kontakt gör det inte. Egenskap, aktivering och kvarvarande verkan ska inte dubbelräknas.
- **Föremålsanvändare:** en färdig effekt kan lånas enligt föremålets uttryckliga villkor utan att användaren lär sig tillverka den. Startutrustning ger ingen gratis katalog; den befintliga gränsen om två aktiva permanenta föremål gäller även reliker och gåvor.
- **Villkorlig verkan:** förbannelser och löften får tydlig utlösare och följd. Fördröjning kringgår inte omfattning och underhåll, och en kvarstående utlösare ger inte oändliga attacker.
- **Förvandling och motdrag:** kroppsliga möjligheter ändras utan automatisk omfördelning av färdigheter, stress eller konsekvenser. Ständiga skydd behöver fungerande motmetoder, inte godtyckligt höga slag. Särskilda väsensförlopp måste beskrivas uttryckligen.
- **Passage:** att besöka en redan öppen väg skiljs från att skapa den. Världspassage är stor magi även i andegestalt. Kropp och ande ger inte två turer åt samma spelare.
- **Förtydligad kostnad och tillgång:** README:s tidigare uppmaning att välja två magiska förmågor ersätts med val inom vanliga platser. Reglerna krävde redan en avgränsad förmåga för ett verk, inte två. Hög svårighet, exempelvis vid upplösning eller behandling, förväxlas inte med stor omfattning.
- **Engångsritual:** ett särskilt verk som etableras genom berättelsen måste uttryckligen ange utförare, tillåtelse och förutsättningar. Det är ingen genväg från en funnen bok till återkommande egna krafter; sådana följer den ordinarie utvecklingen.

Grundreglernas handlingsutfall återges kort som läshjälp och länkas till det normativa avsnittet. De numeriska grundreglerna ändras inte. Ett undantag från dem ska anges i en särskild förmåga, inte döljas i en allmän beskrivning av ett folks natur eller religion.

## Skrivbordsprövning

Detta är agentens räkning och egen regelgranskning, inte mänsklig provspelning.

| Fall | Kontroll och utfall |
| --- | --- |
| Första kontakten | Vävkunskap 3 + tärningssumma 0 = 3 mot 2, marginal 1: begriplig kontakt. Ingen automatisk sanningsplikt. |
| Misslyckad kontakt | 3 − 2 = 1 mot 2: misslyckande. Erbjudet större pris kan avböjas. Ingen automatisk stress. |
| Ingen risk eller tillåtelse | Möjlig kontakt utan meningsfull osäkerhet kräver inget slag. Saknad förmåga blir inte möjlig av +6 eller ödespoäng. |
| Lokal attack | Resultat 5 mot max(2, 4) = 4 ger 1 skada. Med försvar 0 gäller max(2, 0) = 2 och 3 skada. |
| Gruppattack | Tillåten gruppförmåga, ritualvillkor uppfyllda. 7 mot max(4, 2, 3, 5) = 5 ger totalt 2 skada att fördela. |
| Lika och stil | Attack 2 mot 2 ger ingen skada och en tillfällig fördel; 5 mot 2 ger 3 skada eller 2 och en tillfällig fördel. Nytt övertag vid lika ger ingen full bestående spärr. |
| Magiskt försvar | En reaktion med passande förmåga, inte två slag. En angripares magiska grundmotstånd gäller fortsatt; skyddets faktum ger ingen extra automatisk +2. |
| Stark bindning | Lokal upplösning av bindning med värde 4 möter 4, men blir inte automatiskt en utvidgad egen effekt. Rätt förmåga, känd funktion och åtkomligt ankare behövs. Äventyrets +4-fall bevaras. |
| Omfattning | En person/en scen: lokal 2. Grupp/en scen: utvidgad 4. Grupp/till soluppgång: stor 6 med projekt. |
| Ritualexemplet | Siv 3 + 0 + repets fria 2 = 5 mot max(4, 3) = 4, marginal 1. Skydd och ett fritt användande; en underhållsplats. Utan repet: 3 mot 4, misslyckande, silverringen redan förbrukad. |
| Pris som konsekvens | Ledig plats krävs; går inte att flytta till stress eller läka genom samma ritual. Pris ger ingen extra bonus. |
| Förbrukat fritt användande | En lyckad skyddsruna är fortfarande sann efter åberopandet. Kapad/förstörd bärare följer angivet brytvillkor, inte ett dolt extra motstånd. |
| Två pågående effekter | En tredje kräver att en tidigare släpps. En ständig inneboende egenskap är ingen tredje aktiv besvärjelse. En slutförd permanent förtrollning lämnar skaparens underhållsplatser. |
| Hamnskiftning | En scen, en person: lokal. Befintlig skada och färdighetsvärden följer med; ingen ny kropp återställer dem. Frivillig återgång använder en handling, kräver inget nytt slag eller tillgång till skinnet och avslutar underhållsplatsen. Förstört skinn eller scenens slut avslutar automatiskt. Ett bortfört men helt skinn är inte detsamma som ett förstört ankare. |
| Kroppslig metod | Osynlig kropp kan höras eller lämna spår; ett svärd kan inte skära en kroppslös ande utan ett annat verksamt samband. Hög bonus ersätter inte metoden. |
| Läkebön | Måttlig konsekvens behandlas mot 4; 5 lyckas och inleder ett helt följande spelmötes läkning. Självbehandling mot 6. Svår konsekvens mot 6 innebär inte automatiskt ett stort projekt. |
| Gudagåva | Bön inom etablerad gåva använder dess villkor. Anhängarantal ger ingen sifferbonus; större begäran behandlas öppet före slaget. Framgång dras inte tillbaka genom dolt samtycke. |
| Färd | Avlägsen känd plats via band: en utvidgning. Dessutom till soluppgång: två, alltså stort projekt. Annan värld är stor passage även utan kroppen. |
| Död | Spöksamtal och rörligt lik ger inte levande återkomst. Projektet måste nå rätt själ och hantera gudens beslut; inget färdigt generellt uppväckande tillförs. |
| Utan egen magi | Liv kan förbereda rep och Tor vårda eller bidra med kunskap. Ett fungerande fysiskt angrepp på ankaret kräver inget efterföljande magislag. |

## Verifiering och kvarvarande frågor

`make docs` passerade med Sphinx `--fail-on-warning --keep-going`. Befintlig lokal länkkontroll (`tmp/docs-review/links.py`) granskade **73 HTML-sidor och 9 651 länkar/resursreferenser utan fel**; även nio omslag och sju font-/licenskontrollsummor passerade. De fem kapitlens föregående/nästa-länkar och kapitelstart kontrollerades i byggd HTML. Omslag finns bara vid första kapitlet; README-filer är fortsatt uteslutna.

De nio förmågorna, omfattningstabellen och ritualexemplet har jämförts ordagrant med bastexten. De Naturas filer saknar diff mot basen. Ändringarna i grundregler och äventyr har granskats separat: förmågelänkar och den breddade kortbeskrivningen av Vävkunskap, inga ändrade spelvärden. Formuläret har tydligare förankring och plats för de redan begränsade permanenta föremålen. Genomläsning och riktad textsökning fann inga forskningsreferenser eller ändringsdiskussioner i De Usu. `git diff --check` passerade.

Historisk expertgranskning är inte genomförd; uppdraget tillför inga nya historiska sakanspråk. **Mänsklig nybörjarläsning och provspelning återstår.** Be särskilt en läsare att skilja faktum från förmåga, välja rätt omfattning, hantera lika vid skapande av skydd och förstå vad ett förbrukat fritt användande betyder. Pröva även hamnskiftningens användbarhet och ständiga egenskapers balans i en verklig grupp. Egenkontrollen visar sammanhängande tillämpning, inte bevisad pedagogisk effekt eller balans. Faktiskt Read the Docs-bygge efter merge är inte verifierat här.
