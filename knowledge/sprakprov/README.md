# Språkval efter text- och röstprov

Sammanfattning 2026-11-28. [Väsen och språk](../vasen-och-sprak.md) är det samlade underlaget; de överenskomna förhållandena finns i [Scientia Gentium](../../story/bocker/scientia-gentium/vasendenas-sprak.md). [Typsnitt och inmatning](../typsnitt/README.md) gör det möjligt att skriva med de tillgängliga teckensystemen.

## Det vi kommit fram till

| Fråga | Beslut och omfattning |
| --- | --- |
| Drakspråk | **Dovahzul** föredrogs efter jämförelsen med High Valyrian. |
| High Valyrians roll | **Ett jinnhovs språk**, särskilt för lärdom, arkiv och diplomati. Det behöver inte vara alla jinners modersmål. |
| Jättar och bergtroll | **Delar Dothraki.** De kan förstå varandra trots olika taltraditioner. Varför de delar språk är en olöst fråga för världens lärda. |
| Dvärgspråk | **Neo-Khuzdulspåret behålls**, original-Khuzdul utgår som separat kandidat. Användaren har valt en självständig Fornvyr-rekonstruktion för provet. Den är inte The Dwarrow Scholars större språkbygge. |
| Alvspråk | **Sindarin** behålls som prioriterat förslag och har fått ett kort röstprov. Quenya kvarstår som separat lärd eller ceremoniell kandidat. |
| Bortval | **Esperanto**, för likt samtida språk; **original-Khuzdul**, fokus flyttas till Neo-Khuzdul; **Klingon**, passade inte världen. |
| Gemensamt handelsspråk | Esperantos tidigare funktion har ingen utsedd ersättare. Detta är en öppen funktion, inte ett nytt språkval. |
| Rekonstruktioner | Tillåtna när underlaget inte räcker, men ska märkas tydligt och inte presenteras som belagda originaltexter. |
| Leverans | Dokumentera slutsatserna i PR och inkludera typsnitt med tillåtande licenser. Ljudfiler behövs inte i PR:n. |

Jättarnas långsammare berättartal, bergtrollens tätare frasering och gemensamma gamla eder är gestaltningar från samtalet. Gemensamt ursprung, språklån under en bortglömd tid och arv från ett tredje folk förblir konkurrerande förklaringar. Ingen av dem har valts som facit.

De övriga kandidaterna är Na’vi, Solresol, Láadan, Lojban, New Ithkuil, Toki Pona, Lingua Ignota och Enochian. Tillsammans med de sex ovan blir det **14 språk eller varianter**. Att en kandidat finns kvar eller har ett medföljande typsnitt betyder inte att alla dess föreslagna talare har blivit fastslagna i spelvärlden.

## Genomförda prov

Det första försöket omfattade 17 manus, skriftbilder och 30 omkring minutlånga lokala röstprov. Efter bortvalen återstod 14 manus och 21 sådana ljudprov. Rösterna framställdes med eSpeak NG och FFmpeg. De var jämförelsematerial med förenklat uttal, inte språkgranskade inspelningar.

Användaren bad därefter om mer naturliga röster och kortade målet till omkring tio sekunder. Ett lokalt Piper-försök förbereddes men avbröts när användaren preciserade generativ AI. Efter anslutning av ElevenLabs via MCP skapades följande originaltagningar med `eleven_v4`, utan efterföljande tempobearbetning:

| Språk och gestaltning | Biblioteksröst | Uppmätt längd |
| --- | --- | --- |
| Sindarin, alv | Bloom — Soft, Sweet & Feminine | 6,56 s |
| Självständig Neo-Khuzdul-rekonstruktion, dvärg | Magnus — Deep British Narrator | 7,92 s |
| Dovahzul, drake | Magnus, djup och raspig långsam regi | 8,48 s |
| High Valyrian, drake | Magnus, samma regi som Dovahzul | 9,68 s |

Användarens uttryckliga lyssningsomdöme var att **Dovahzul passade bättre som drakspråk**. Detta är ett estetiskt val, inte en validering av grammatik eller uttal. Inget nytt High Valyrian-prov som jinn och inget Dothraki-prov som bergtroll har skapats.

## Sparad drakröst: Fornvyr – drake

Efter språkvalet beställde användaren en egen drakröst genom ElevenLabs Voice Design. Den första omgångens röst 1 låg närmast önskemålet, men användaren ville ha en mer guttural och monsterlik klang. En ny omgång skapades med den kompletterade beskrivningen; det var nya röster, inte en direkt bearbetning av den första. Användaren valde **ny röst 3**, som sparades i ElevenLabs-röstbiblioteket.

| Uppgift | Sparat värde |
| --- | --- |
| Profilnamn | **Fornvyr – drake** |
| Röst-ID (`voice_id`) | `6xDqi6MKfjiqqRXRu6Cg` |
| Profil i ElevenLabs | [Öppna drakrösten](https://elevenlabs.io/app/voice-lab?voiceId=6xDqi6MKfjiqqRXRu6Cg) |
| Skapad med | Voice Design via MCP, modell `eleven_ttv_v3` |
| Valt prov | Tredje rösten i den andra genererade omgången |
| Provspråk | Engelska (`en`), efter användarens uttryckliga val |
| Provlängd | 11,9659 sekunder enligt tjänstens metadata; inte lokalt uppmätt |

Den exakta röstbeskrivningen var:

> En uråldrig, enorm drake. Mycket djup röst med kraftig bröstresonans, sträv klang och ett svagt mullrande undertonläge. Långsamt, tydligt och behärskat tal. Intelligens och auktoritet, med förmåga till både vänlighet och hot. Rösten ska vara mer guttural och mer monsterlik.

Provet använde den engelska översättningen av den tidigare Dovahzul-repliken, med följande exakta inmatning:

```text
[deep voice] [raspy] [slowly] Greetings, mortal. I do not wish to kill. I wish to understand. Speak with me.
```

För kommande drakrepliker väljs den sparade profilen i ElevenLabs eller anges dess `voice_id` i talgenereringen. `eleven_ttv_v3` är modellen som **skapade rösten**, inte ett fastslaget modellval för framtida talgenerering. Återanvändning förutsätter åtkomst till det ElevenLabs-konto eller den arbetsyta där rösten sparats; röstmodellen följer inte med repositoryt.

Valet gäller **röstens klang**, inte verifierat Dovahzul-uttal. Voice Designs språkkontroll avvisade det första försöket med Dovahzul och inga förslag skapades då. Användaren valde därefter engelska för att kunna bedöma klangen separat. Dovahzul återstår att prova med den sparade rösten och särskilt uttalsstöd. Rösten är genererad från beskrivningen och är inte en klon av en verklig talare.

Här sparas profilens identifierare, beskrivning och provtext. Inga nya ljudfiler eller tillfälliga signerade provlänkar ingår i PR:n.

## Lokalt arbetsmaterial och publicerad omfattning

De tidigare provfilerna har bevarats lokalt under `tmp/sprakprov-arkiv-2026-11-28/`, inklusive manus, betydelsebeskrivningar, skriftbilder, ljud, manifest och äldre granskningsanteckningar. Katalogen ingår inte i Git eller dokumentationsbygget. I den lokala kopian finns kortproven i underkatalogen `ljud/`. Sökvägen är en uppgift om arbetsarkivet, inte en nedladdningslänk eller ett löfte om att filerna följer med en kloning.

PR:n innehåller denna sammanfattning, språkbesluten, speltexten och licensgranskade typsnitt. Äldre skriftbilder med oklara återpubliceringsvillkor lämnas också i arbetsarkivet. För egna inskrifter används de medföljande typsnitten och deras dokumenterade inmatning.

Se [leveransgranskningen](granskning.md) för utförda kontroller och kvarvarande begränsningar.
