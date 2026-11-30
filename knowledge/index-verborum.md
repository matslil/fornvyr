# Index Verborum: urval, underhåll och granskning

## Beställning och avgränsning

Efter merge av PR #26 beställer användaren ett termregister med definitionslänkar och ett namnregister till spelböckerna. När en definition byggs i steg ska varje definierande aspekt få en beskriven länk. Exempelnamn ska inte tas med. En egen bok är tillåten, med ett latinskt titelförslag. Användaren efterfrågar sedan ett kortare namn i samma stil som de befintliga. **Index Verborum — Ordregistret** är agentens kortare arbetsförslag; det ersätter det första förslaget Index Rerum et Nominum.

Inventeringen utgår från de tio befintliga sakböckernas 140 Markdown-kapitel efter PR #26. Bok-README är navigering; knowledge, skills och engineering är inte källor till spelregistrets uppslag. Kartans beskrivna orter och landskap inventeras genom landsatlasens rader. Bildtexter och porträttens namnbruk ingår när de beskriver en företeelse. Bildernas motiv blir inte självständiga definitioner.

[Termregistret](../story/bocker/index-verborum/termer.md) och [namnregistret](../story/bocker/index-verborum/namn.md) är de underhållna originalen. Tillfälliga inventerings- och granskningsfiler ligger under `tmp/register/`; de är inte generatorer som projektet ska installera eller fortsätta köra. Inget nytt programverktyg införs.

## Urvalsbeslut

- Termregistret samlar spelbegrepp, de sexton färdigheterna, definierade förmågor, metafysik, värv och förklarade bruk. Vanliga ord tas inte upp bara för att de förekommer. Böjda former och äldre benämningar, exempelvis fakta och aspekt, kan ge flera sökingångar till samma betydelse.
- Namnregistret samlar porträttens släkten och arter, lärda och regionala namn, atlasens land och beskrivna platser, kulturkretsar, språk, religioner, regenter och fasta äventyrsaktörer. Djur och växter som får en regional förekomstbeskrivning har hänvisningar till den gemensamma ekologiska texten; registret uppfinner inga artporträtt åt dem.
- Namn som bara nämns som jämförelse eller som ett ännu obeskrivet annat väsen är inte ett beskrivet släkte. Exempelvis Nunnehi förs inte in som en synonym till Yunwi Tsunsdi. Iblīs hänvisar till den uttryckliga namnmässiga och teologiska avgränsningen i Satanporträttet, inte till en påstådd identitet.
- Lokala och svenska ortnamn får sökingångar var för sig. Samma namn på olika företeelser skiljs med typ eller tydliga länktexter. Kinnara leder till både fågel- och hästkroppens namnbeskrivning; Mujina till de två uttryckliga regionala användningarna. Det är ingen sammanslagning av arterna.
- Liv, Siv, Tor som exempelrollperson, Runa, Kettil, Eira, Brokk, Ilva och Neris förs inte in som exempelpersoner. Namngivna exempel på fakta eller den demonstrerade förmågan Lånad varghamn får inte egna namnuppslag. Tor som gud har däremot en egen beskrivning utanför exemplen. Neris tas med som flod i Litauen, med länk till atlasen; det är inte exempelrollpersonen med samma namn. Ragn, Elin, Syster Mara och Vadställets väktare är fasta aktörer i det spelbara äventyret och tas med som sådana. Att Mara förekommer i ett faktaexempel gör inte äventyrets självständiga personbeskrivning till ett bortval.
- Flera definitionssteg länkas separat när de tillför betydelse, exempelvis faktumets grundbetydelse respektive poängkostnad, eller andens natur respektive regler för kontakt. Rena upprepningar och varje omnämnande behöver inte egna länkar. Kapitelrubriker som bara beskriver läsordningen är inte automatiskt uppslagsord.

Registret ändrar inte böckernas sakuppgifter eller fyller historiska luckor. Ingen ny historisk forskning ingår. Det är en redaktionell inventering, inte ett bevis för att världen eller folktron har uttömmande beskrivits.

## Underhåll och process

[maintain-index](../skills/maintain-index/SKILL.md) är en repositorylokal skill. Den nås från AGENTS, skillindexet, handle-request, develop-story, develop-rules, verify-output och bokindelningen. Nya termer och beskrivna namn samt fördjupningar, namnbyten, delningar, flyttar och borttagningar kräver samtidig registerändring. Validering går åt båda håll mellan saktext och register, och följs av dokumentationsbygge och kontroll av byggda fragmentlänkar.

Processändringarna är förslag för granskning, inte självutfärdad mänsklig godkännandestatus. Ingen oberoende agentutvärdering eller mänsklig användarprövning påstås.

## Omslag

Omslaget har skapats med det inbyggda `image_gen.imagegen`, med Scientia Stirpiums omslag som stilreferens. [Full prompt och slutfil](index-verborum-bildprompt.json) anger proveniensen. Motivet är en medeltida skrivare som söker i en uppslagen bok. Agenten har visuellt kontrollerat seriestil, motiv och texten Fornvyr, Index Verborum och Ordregistret. Projektkopian är WebP, 1024 × 1536; bildverktygets original behålls på sin lagringsplats.

## Kontrollresultat

Inventerad bas är merge av PR #26, `b102db448ad38ebb097b2d870c2cd03d34ed8efd`. Resultatet innehåller **330 termuppslag, 1 804 namnuppslag och 2 534 definitionslänkar**. Alternativa benämningar räknas som egna uppslag; antalet uppslag är därför inte ett antal unika företeelser.

| Sakbok | Inventerade kapitel |
| --- | ---: |
| Ars Ludendi | 8 |
| Ars Magica — De creaturis | 19 |
| Ars Magica — De natura | 3 |
| Ars Magica — De usu | 6 |
| Ars Narrandi | 3 |
| Scientia Creaturarum | 13 |
| Scientia Gentium | 4 |
| Scientia Mundi, inklusive Norden | 13 |
| Scientia Religionum | 1 |
| Scientia Stirpium | 70 |
| **Summa** | **140** |

Inventeringen kombinerar genomläsning av regler, prosa och tabeller med tillfälliga inventeringslistor och strukturella kontroller. En separat kontroll av de färdiga Markdown-registren fann uppslag för samtliga 98 varelseporträtt, 100 förekomster av lärda namn, atlasens 67 landsposter och 825 lokala/svenska platsnamnsförekomster. Reglernas färdigheter, förmågor och definierade tillstånd har också gåtts igenom. Kapitel utan egna nya definitioner behöver inte bli länkmål: *Möten och mystik* är genomläst, men dess råd kräver inget eget uppslag utöver begreppen som definieras i sakböckerna.

Särskilda kontroller gäller faktumets, livsviljans och ankarets definitionssteg; Kinnara och Mujinas skilda namnbruk; Mara som art respektive äventyrsperson; Tor som gud respektive exempelperson; samt Neris som atlasflod respektive exempelperson. Dessa kontroller passerade. En första kontroll som uteslöt strängen Neris oavsett betydelse var för grov och rättades så att floden uttryckligen ska finnas kvar. Bokstavsordningen kontrolleras för de bokstäver som har uppslag, utan krav på tomma avsnitt.

Utförda tekniska kontroller:

- Dokumentationsbygge med `rtk make docs`, med varningar som fel, passerade. Efterföljande text- och ankarkorrigeringar byggdes med samma Sphinx-inställningar.
- Alla lokala fil- och fragmentmål i de 199 byggda HTML-sidorna kontrollerades utan fel. De elva omslagskopiorna överensstämmer med originalen; sju font- och licensfiler matchar befintligt checksummeunderlag.
- Webbläsarkontroll vid 1 440, 390 och 320 pixlars bredd passerade för registeringången, båda registrens bokstavslänkar, definitionslänkar och bokhyllans elva omslag. Ingen vågrät överströmning av sidan eller JavaScript-fel upptäcktes. Skärmbilder av registren granskades visuellt.
- `skill-creator`-skillens formatvalidering av `skills/maintain-index` passerade. Diffens blanksteg kontrollerades med `rtk git diff --check`.

### Skrivbordsgenomgång av underhållsinstruktionen

Följande fall har följts genom instruktionen, utan att ändra sakböckerna som prov. Det är agentens egen genomgång, inte en oberoende agentutvärdering eller ett genomfört användartest.

| Fall | Vad instruktionen kräver |
| --- | --- |
| Ny förmåga beskrivs i en tabell, utan egen rubrik | Ta med termen och länka till det avsnitt som omfattar definitionen; rubriksökning ensam räcker inte. |
| En term byter namn | Uppdatera uppslagsord, länktext och mål. Behåll den gamla sökingången endast om dess betydelse fortfarande förklaras. |
| Ett definitionssteg flyttas till en annan bok | Sök samtliga gamla hänvisningar, ändra rätt aspektlänk och bevara de andra definitionsstegen. |
| Definitionen tas bort men rubriken finns kvar | Läs målstycket och ta bort den förlorade hänvisningen. En tekniskt fungerande länk får inte räknas som godkänd. |
| Samma namn används både i exempel och för en beskriven företeelse | Bedöm varje betydelse separat, som för Neris och Tor; inget generellt strängfilter. |
| Två arter delar regional benämning | Länka till båda avgränsningarna med tydliga länktexter, som Kinnara och Mujina. |

Innehållstäckning kräver fortsatt redaktionell läsning: varken en rubriksökning eller ett lyckat Sphinx-bygge bevisar att varje begrepp i löptext har hittats. Ingen mänsklig läsarprövning, historisk expertgranskning eller provspelning har genomförts inom detta registerarbete.
