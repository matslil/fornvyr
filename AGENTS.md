# Arbetsinstruktioner för Fornvyr

@/home/mats/.codex/RTK.md

## Läs och välj arbetsflöde

1. Läs [README](https://github.com/matslil/fornvyr/blob/main/README.md) och [projektdefinitionen](knowledge/projekt.md). Användarens instruktioner styr uppdraget.
2. Välj relevant arbetsflöde i [skills/README.md](https://github.com/matslil/fornvyr/blob/main/skills/README.md) och läs dess SKILL.md. Vid nytt eller korrigerat uppdrag används [handle-request](skills/handle-request/SKILL.md).
3. För värld och äventyr används [develop-story](story/skills/develop-story/SKILL.md); för regler används [develop-rules](story/skills/develop-rules/SKILL.md). För faktiska programverktyg används [develop-tool](engineering/skills/develop-tool/SKILL.md).
4. Vid skapad eller ändrad text, genomför [språkgranskning](skills/referenser/sprakgranskning.md): kontrollera grammatik och språkbruk mot sammanhanget och håll etablerade termer och namn konsekventa.
5. Läs bara berört underlag via [knowledge](https://github.com/matslil/fornvyr/blob/main/knowledge/README.md). Granska resultat med [verify-output](skills/verify-output/SKILL.md). Vid processfrågor eller processändringar, läs [WoW-anpassningen](skills/anpassning.md).
6. Vid ändringar av spelböckernas termer eller beskrivna namn, använd [maintain-index](skills/maintain-index/SKILL.md). Nya definitioner, fördjupningar, namnbyten, flyttar och borttagningar ska uppdatera Index Verborum i samma ändring. Validera därefter både täckning och hänvisningarnas innehåll samt byggda länkar.
7. För värld, region och land används [landsmallen](skills/referenser/landsbeskrivning.md). Vid ändring av kartor eller geografiska uppgifter följs [kartunderhåll](skills/referenser/kartunderhall.md): gemensamt SVG-original, samordnade geodata, text och register samt kontroll av alla berörda skalor. Länder har skarpa gränser; verkligt omstridda områden lämnas utanför landspolygonerna.
8. För byar, städer, hamnar och deras byggnader används [ortsmallen](skills/referenser/ortsbeskrivning.md): karta samstämmig med miljöbilden, vardagsliv, verksamheter, byggnadsplaner och personuppgifter med historiskt underlag i knowledge.

Skills läses från repot via dessa länkar; de förutsätter ingen global installation. Deras existens innebär inte ett uppdrag att skapa ytterligare verktyg eller spelmaterial.

README-filer läses från den lokala utcheckningen när den finns. Deras GitHub-länkar gör hänvisningarna användbara även i dokumentationsbygget, där README-filerna inte publiceras.

Agenter får genomföra beställt arbete och göra rutinmässiga implementeringsval inom uppdraget. Processändringar dokumenteras i berörda skills och lämnas som kontrollerade förslag för mänsklig granskning i PR; de får inte ge sig själva status som mänskligt godkända. Uttryckliga användarbeslut gäller utan upprepad tillståndsfråga.

## Bestående användarkrav

Håll spelutveckling och programvaruutveckling åtskilda. Regler hör till berättelsespåret. Eventuella implementerade verktyg ska använda **Topal**.

Tillfälliga arbetsfiler ska ligga under `<reporoot>/tmp/`, inte under systemets `/tmp`, som kan vara RAM-baserat. Styr även hämtningar, uppackningar och verktygscacher dit när de behövs för arbetet. Katalogen är redan undantagen från Git.

Spelmaterialet är indelat i tolv böcker under `story/bocker/`. Använd [bokindexet](https://github.com/matslil/fornvyr/blob/main/story/bocker/README.md) och [bokindelningen](skills/referenser/bokindelning.md) för att välja rätt hem, skilja spelbara släkten från övriga magiska respektive mundana varelser och hantera regionala varianter. Knowledge, skills och engineering är fortsatt separata från spelböckerna.

**1280 är riktåret.** Håll historien så korrekt som möjligt. När exakt kunskap saknas får dokumentation före eller efter året användas för extrapolering, och luckor fyllas med rimliga tillägg. Andra aspekter har lägre krav på exakt årtalsöverensstämmelse. Tillämpa [1280 och rimlig utfyllnad](skills/referenser/1280-och-rimlighet.md) vid skapande, verifiering och validering; skilj kunskapsluckor från kända motsägelser.

Historiska belägg, forskningsreferenser och skillnaden mellan belagt och skapat hör till knowledge. Världs- och regeltexten beskriver det som är sant i Mundor utan sådana hänvisningar. Tillämpa [forskningsunderlag och speltext](skills/referenser/forskning-och-speltext.md) vid forskning, författande och granskning. Processfiler under story/skills är inte speltext.

Befintliga licens- och bidragsvillkor gäller. Läs [AI-USAGE](AI-USAGE.md) för berörd omfattning; erkännanden behålls på projektnivå. Redovisa faktisk granskning och kunskapsändringar. Mänsklig provspelning eller historisk expertgranskning får inte ersättas med ett påstående om att agentens kontroller passerade.
