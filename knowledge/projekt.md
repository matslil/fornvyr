# Projektdefinition och leveransens omfattning

## Givet av användaren

- Fornvyr är ett svenskt bordsrollspel löst baserat på Fate, med den egna världen Mundor.
- Gemensamt skapande av en intressant, spännande historia och en central roll för spelgruppen är viktigast.
- Reglerna ska ge flyt och tillräcklig förutsägbarhet. Förklaringen ska prioritera pedagogik.
- Världen inspireras av medeltida västerländska världsbilder och kartor. Övernaturliga väsen, krafter och gudar finns på riktigt.
- Kampanjer börjar normalt 1280. Historien därefter får förändras av både grupp och spelledare.
- Skriftförteckningen ska ha global täckning. Precisering 2026-11-28: undersök provluckor djupare och exkludera de prov som fortfarande inte kan färdigställas. Närliggande belägg, såsom thai 1283, räknas som tillgängliga 1280; äldre, inte längre använda skrifter är också relevanta för fynd och lämningar. Källornas faktiska dateringar och skillnaden mellan belägg och överföring bevaras i [skriftunderlaget](skrifter/fordjupning.md).
- Precisering 2026-11-28: Mundor ska återspegla världen 1280, med högsta möjliga korrekthet för historien och lägre krav på exakt årtalsöverensstämmelse för andra aspekter. Saknas exakt kunskap används dokumentation före eller efter året för extrapolering. Där korrektheten är okänd får rimliga detaljer skapas och skarvas in utifrån tidens förutsättningar. Detta styr skapande, verifiering och validering genom [den gemensamma årtalsprincipen](../skills/referenser/1280-och-rimlighet.md).
- WoW ska vara processunderlag. Berättande och engineering ska hållas åtskilda. Eventuella implementerade verktyg ska använda Topal.
- Svensk Fate Condensed och dess länkade engelska motsvarighet ska granskas.
- Magi ska kunna omfatta gudomlig kraft, mirakel, ritualer, besvärjelser, fenomen, andar, runor, alkemi och andra världar.
- Livskraft, fysisk form och magisk väv är en idé att pröva, inte ett redan beslutat universellt facit.
- Efter publiceringen av grundutkastets PR ska forskningsunderlag och referenser samlas i `knowledge/`, med tydlig redovisning av vad som är historiskt förankrat. Världs- och regeltexten ska sakna sådana referenser. Allt som anges där gäller inom Mundor, oavsett om ursprunget är historiskt eller skapat för världen.
- Uppdelningen ska levereras i en andra PR, efter grundutkastets PR.
- Återkoppling 2026-11-16: de två PR:erna är mergade. Processanpassningen ska vara åtkomlig som skills och dokumentera både WoW-anpassningen och hur forskningsuppdelningen tillämpas.
- Rollpersonsskapandet ska innehålla en process inspirerad av Fate där spelarna skriver historiesegment och byter dem mellan varandra.
- Efter merge av PR #5: förteckna samtalsdugliga väsen som kan behöva egna språk, undersök befintliga skapade språk och föreslå parningar utifrån språkens och väsendenas karaktär. Språkens ursprungliga genre behöver inte överföras till Mundor.
- Efter merge av bokindelningen: skapa omkring en minuts text för var och en av de 17 språkkandidaterna, med eget skriftsystem när sådant finns, och en ljudfil per föreslagen talartyp. Användaren tillåter märkta rekonstruktioner, väljer en självständig rekonstruktion för Neo-Khuzdulprovet och ville först ansluta en rösttjänst för levande röster. Efter följdfrågan om att skapa ljudet utan sådan tjänst framställs lokala syntesprov. [Provsammanfattningen](https://github.com/matslil/fornvyr/blob/main/knowledge/sprakprov/README.md) redovisar arbetets omfattning och slutsatser; provfilerna bevaras lokalt. Tillfälliga arbetsfiler och verktygscacher ska ligga under repositoryts `tmp/`, inte systemets `/tmp`.
- Efter provlyssning: ta bort Esperanto (för likt samtida språk), original-Khuzdul (prioritera Neo-Khuzdul) och Klingon (passar inte världen). Förbättra rösternas naturlighet i korta prov på omkring tio sekunder, först Sindarin och Neo-Khuzdul, för användarens bedömning innan fler språk görs om. Användaren preciserade sedan att försöket ska använda generativ AI för ljudet, vilket ersätter det påbörjade Piper-försöket. Användaren anslöt därefter ElevenLabs via MCP och beställde fortsatt generering där. Efter de första två proven beställdes även liknande kortprov för drakspråksalternativen Dovahzul och High Valyrian. Tidigare beslut om självständig Neo-Khuzdul-rekonstruktion gäller fortsatt.
- Efter drakproven: Dovahzul väljs för drakar och High Valyrian för ett jinnhov. Jättar och bergtroll får dela Dothraki; orsaken ska ge de lärda något att fundera över och lämnas olöst. Dokumentera slutsatserna och skapa en PR utan behov av ljudfiler. Inkludera typsnitt med tillåtande licenser för de kvarvarande språken. [Språkunderlaget](vasen-och-sprak.md) skiljer beslut från förslag; [typsnittsunderlaget](https://github.com/matslil/fornvyr/blob/main/knowledge/typsnitt/README.md) anger täckning och inmatning.
- Världskartan ska på sikt innehålla samma detaljer som landskartorna och fungera som deras gemensamma SVG-original. Geografi och utseende ska inspireras av hur världen föreställdes omkring 1280. Första försöket ska versionshanteras och granskas lokalt utan PR; [kartunderlaget](kartunderlag.md) dokumenterar omfattning och kvarvarande arbete.
- Den utökade kartbeställningen omfattar landsvisa plats- och landskapslistor, vegetation, färdvägar och lokala namn med svenska motsvarigheter. Modern geografi får fylla luckor i tidsenlig information. [Atlasunderlaget](https://github.com/matslil/fornvyr/blob/main/knowledge/atlas/README.md) dokumenterar omfattning, källstatus och arbetsvalet att behålla rundkartan jämte en separat detaljerad färdkarta.
- Efter atlasleveransen beslutade användaren: **”Låt mundor-atlas-1280.svg vara den karta som gäller”**, och beställde en PR. Atlasen är därmed Mundors gällande geografiska original och grund för fortsatta landskartor. Den äldre rundkartan bevaras som arkiverat utkast och styr inte längre geografin. Det tidigare kravet på enbart lokal leverans är ersatt för detta kartarbete; forskningsreferenser och osäkerheter ligger fortsatt i knowledge.

## Arbetsantaganden för version 0.1

**Regelpedagogik, beställning 2026-11-29:** användaren beskriver aspekter som svåra att förstå både på grund av ordet och begreppets genomgripande användning. Uppdraget är att bedöma ”faktum” och andra benämningar samt skriva ett förklarande kapitel efter spelpresentationen, innan begreppet behövs. Användaren anger att Öde använde ”faktum” för att betona vad som faktiskt är. Agentens förslag använder **faktum/fakta** och läsordningen spelpresentation → faktakapitel → snabbstart → grundregler; ordvalet är ännu inte ett separat användarbeslut. [Underlaget](fakta-och-pedagogik.md) redovisar motivering, kontroller och kvarvarande behov av nybörjarläsning.

**Dokumentationsnavigering, precisering 2026-11-29:** alla README-filer används endast i repot. I dokumentationsbygget ska en boktitel öppna boken med omslaget följt av första kapitlet; kapitlets egen innehållslänk ska gå direkt till kapiteltexten. [Byggunderlaget](../engineering/documentation/knowledge.md) beskriver tillämpningen.

**Varelseböckernas omfattning, precisering 2026-11-29:** de ska beskriva varelser som hör till världen, typiskt med anknytning till verkliga världens legender och sägner. Vadställets väktare hör däremot till ett visst äventyr och ska bara beskrivas lokalt tillsammans med det. [Bokindelningsinstruktionen](../skills/referenser/bokindelning.md) skiljer världens varelser från äventyrsspecifika aktörer och behåller uppdelningen mellan övernaturliga och mundana varelser.

**Bokindelning efter titeldiskussionen:** användaren har valt Ars-titlarna för spel, magi och berättande samt Scientia Mundi, Scientia Gentium och Scientia Religionum. Varelseboken delas i **Ars Magica — De Creaturis** för magiska/övernaturliga väsen och **Scientia Creaturarum** för mundana varelser. Magiböckernas undertitlar förkortas till **De Natura** och **De Usu**. Uppdraget omfattar en katalog per bok och omplacering av befintligt spelmaterial när namnen är överenskomna. Ars Narrandi tas med enligt användarens tidigare gillande av Ars-titlarna. [Bokunderlaget](bokindelning.md) anger de nio böckerna, avgränsningar och flyttens omfattning; [bokindexet](https://github.com/matslil/fornvyr/blob/main/story/bocker/README.md) är läsarens ingång.

Målgruppen är nya och vana rollspelare som vill spela utan att först studera Fate. Förslaget använder 2–5 spelare och en spelledare. Vanliga rollpersoner har betydelsefulla men lokala förmågor. Större magi kräver gemensamma insatser och spelade förutsättningar.

Grundmodellen gör övernaturliga fenomen verkliga men lämnar yttersta teologiska förklaringar öppna. Medeltida kartor ger världsstruktur och bildspråk; en faktisk världskarta och fullständig regional geografi ingår inte i uppdragets första regelsyntes.

Kulturförteckningen söker global bredd och redovisar källornas begränsningar. Ingen ändlig översikt kan verifiera all tro hos alla grupper år 1280. Specifika, hittills obehandlade traditioner ska prövas mot modellen när de introduceras, inte antas passa utan granskning.

## Resultat att kunna granska

| Beställd del | Leverans | Kontroll |
| --- | --- | --- |
| Processer | [Skills](https://github.com/matslil/fornvyr/blob/main/skills/README.md), [WoW-anpassning](../skills/anpassning.md), skilda story- och engineering-skills | Upptäckt via AGENTS, dokumenterade avsteg och [processgranskning](processgranskning.md) |
| Anpassade och pedagogiska regler | [Grundregler](../story/bocker/ars-ludendi/grundregler.md), [snabbstart](../story/bocker/ars-ludendi/snabbstart.md), formulär | Regel- och räkneexempel; faktisk nybörjarprovspelning återstår |
| Gemensamt rollpersonsskapande | [Bakgrundsprocess](../story/bocker/ars-ludendi/gemensam-bakgrund.md), [historiekort](../story/bocker/ars-ludendi/historiekort.md) | [Källjämförelse och genomgång](gemensam-bakgrund.md) av aspektägande, spelarantal och medgivande |
| Väsen och skapade språk | [Förteckning och matchningar](vasen-och-sprak.md) | Källstödda egenskaper och förslag skiljs från användarens språkval; de beslutade relationerna finns i Scientia Gentium |
| Kulturvis översikt | [Kulturer](../story/bocker/scientia-religionum/traditioner.md), [kulturunderlag](kulturunderlag.md), [källor](kallor.md) | Numrerade kulturavsnitt kopplar speltext till belägg och världsval |
| Referensfri speltext | [Mundor](../story/bocker/scientia-mundi/mundor.md), regler och [världsunderlag](varldsunderlag.md) | Forskningsreferenser i knowledge; företeelserna gäller som sanna i speltexten |
| Prövning av tregrunden | [Magins grund](magins-grund.md) | Fenomenmatris, motexempel och alternativ |
| Användbar magi | [Magiregler](../story/bocker/ars-magica-de-usu/magi.md), [startäventyr](../story/bocker/ars-narrandi/aventyr/klockan-under-vadstallet.md) | Deklaration, kostnad, motstånd, utfall och samarbete |

## Beslut och kvarvarande osäkerhet

Användarens presentationsbeslut ovan gäller fortsatt och tillämpas genom [den gemensamma skillinstruktionen](../skills/referenser/forskning-och-speltext.md). Processkompletteringens ursprung och status finns i [WoW-anpassningen](../skills/anpassning.md). Den valda metafysikens slutliga utformning är fortfarande under utveckling. Att speltexten anger vad som är sant i Mundor är en annan fråga än slutgodkännande av en bokutgåva. Alla huvudförslag går ändå att provspela tillsammans. Prioriterade designfrågor är om livskraft ska vara en självständig substans, hur långt mirakel ska kunna överskrida vanlig magi och hur vanlig verksam magi ska vara i samhället. [Alternativjämförelsen](magins-grund.md) ger konkreta val, och [granskningen](granskning.md) beskriver vad provspelningen behöver avgöra.
