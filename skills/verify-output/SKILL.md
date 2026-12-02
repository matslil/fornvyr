---
name: verify-output
description: Granska Fornvyrs ändrade speltexter, underlag, processer eller verktyg med kontroller anpassade till resultatet.
---

# Granska resultatet

Läs uppdraget, ändringen och dess berörda beroenden. Välj kontroller efter vad som kan gå fel; upprepa eller bredda dem först när en ny ändring, ett fel eller en konkret lucka motiverar det.

| Resultat | Relevant kontroll |
| --- | --- |
| Värld och äventyr | Kontinuitet, aktörers motiv, ledtrådar, möjliga val och bestående följder |
| Regler och magi | Vanligt fall, gränsfall, misslyckande, räkneexempel och andra rollpersoners bidrag |
| Historiskt underlag | Påstående mot källa, tid/plats, senare traditioner, slutsatser och skapade världsval |
| Topal-verktyg | Faktiskt språkstöd, reproducerbar byggning och relevanta tester mot behov och spelregler |
| Skills och processer | Upptäckt från AGENTS, avgränsning, referenser och realistiska normala/felaktiga/undantagna fall |

För spelmaterial används [forskningsunderlag och speltext](../referenser/forskning-och-speltext.md). Kontrollera både att referenserna har rätt hem och att underlagets koppling till speltexten håller. En sökning efter URL:er hittar inte alla källhänvisningar. En sådan sökning ska avse spelkapitlen, inte förbjuda processreferenser i story/skills.

Tillämpa [1280 och rimlig utfyllnad](../referenser/1280-och-rimlighet.md): verifiera belagd historia och återgivningen av källor, och validera extrapoleringar och skapade detaljer mot tidens och platsens förutsättningar. Bedöm källstatus och rimlighet separat. Underkänn inte en detalj enbart för att exakt stöd från 1280 saknas; rätta däremot en känd historisk motsägelse. Undantag måste följa Mundors etablerade premiss eller ett uttryckligt användarbeslut, inte bara vara bekväm utfyllnad. Omklassificera inte äldre belägg till säkrare fakta genom den nya bedömningen.

För skapad eller ändrad text ska [språkgranskningen](../referenser/sprakgranskning.md) vara genomförd. Läs den slutliga texten och kontrollera att samma benämning behåller samma betydelse i berörda böcker.

Kontrollera relativlänkar, diffens blanksteg och relevant navigering. Läs [AI-användning](../../AI-USAGE.md) och redovisa vad agenten faktiskt har skrivit eller granskat; mänsklig review ändrar inte ursprunget. Bevara befintliga licensvillkor.

Landsbeskrivningar granskas mot [landsmallens läsarärenden](../referenser/landsbeskrivning.md#röst-och-kontroll). Kartändringar granskas med [kartunderhåll](../referenser/kartunderhall.md), inklusive gemensamma koordinater, gränser, omstridda områden, ledändpunkter och samtliga påverkade utsnitt. En godkänd världsvy ersätter inte kontroll av landsbladets etiketter.

Vid ändrade termer eller beskrivna namn ska [maintain-index](../maintain-index/SKILL.md) vara genomförd. Kontrollera åt båda håll: saktextens ändringar ska återfinnas i registret, och registerlänkarna ska leda till rätt definition och utlovad aspekt. Ta med namnbyten, flyttar och borttagna definitioner; en fungerande länk till en sida som inte längre förklarar ordet är ett fel.

Vid flytt mellan böcker, följ [bokindelningen](../referenser/bokindelning.md): kontrollera att innehåll och regler bevaras, att regionala varianter inte försvinner, att kunskapsunderlaget följer nya mål och att byggda länkar samt kartvyer fortfarande fungerar.

Kontrollera att varelseböckerna beskriver varelser som hör till världen och att äventyrsspecifika väsen med sina individuella spelvärden ligger hos äventyret. En lokal äventyrsaktör ska inte ges status som allmän varelsetyp genom sin placering i bokstrukturen.

Vid fel: avgör om resultatet är fel eller om kontrollen bygger på en inaktuell avsikt. Rätta den berörda kedjan och kontrollera på nytt. Ett godkänt räkneexempel visar inte att reglerna är balanserade eller begripliga för en nybörjare.

Redovisa basrevision, omfattning, metod, resultat och begränsning i PR eller tillhörande knowledge. Använd vid behov WoW:s statusar pass, fail, inconclusive, not-applicable och pending-human för enskilda frågor. Påstå inte att egen genomläsning är oberoende granskning eller provspelning.

Färdigställ och kontrollera hela det beställda resultatet före leverans. En PR är ett granskningsförslag; agenten godkänner eller mergar inte sina processförändringar. Se [anpassningen](../anpassning.md).
