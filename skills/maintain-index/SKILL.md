---
name: maintain-index
description: Uppdatera och validera Index Verborum när en term eller ett beskrivet namn införs, ändras, döps om, delas, flyttas eller tas bort i Fornvyrs spelböcker.
---

# Underhåll ordregistret

Registrets original är [termer](../../story/bocker/index-verborum/termer.md) och [namn](../../story/bocker/index-verborum/namn.md). Följ [läsarens avgränsning](../../story/bocker/index-verborum/inledning.md). Definitioner ägs av sina sakböcker; registret länkar till dem och inför ingen egen regel eller världsuppgift. Underhåll görs i samma ändring som saktexten, inte som en senare uppgift.

## Avgör vad ändringen kräver

Läs diffen och de berörda avsnitten, också tabeller, regelrutor och namn i löptext. Sökning efter rubriker eller fetstil är en hjälp, inte en fullständig inventering.

- **Ny term:** lägg in den när texten ger en betydelse, avgränsning eller regel. Vanliga ord utan särskilt definierad betydelse behöver inte ett uppslag. Färdigheter, namngivna förmågor och definierade tillstånd räknas.
- **Nytt namn:** ta med det när en person, varelse, art, plats, land, folkgrupp, språk eller annan namngiven företeelse beskrivs. En tabellrad med platsens karaktär är en beskrivning. Ta inte namn som endast används i exempel, provslag eller exempelrollpersoner. Fasta äventyrsaktörer är med; märk dem så att läsaren känner igen äventyrsmaterialet. Samma namn kan vara ett exempel på ett ställe och en verklig gud eller person på ett annat: granska betydelsen, inte bara strängen.
- **Fördjupning:** behåll grunddefinitionen och lägg till en länk för varje nytt definierande steg. Ange konkret vad länken tillför, exempelvis ”Grundbetydelse”, ”Kostnad och poängöverföring” eller ”Brytvillkor”. Lägg inte till varje omnämnande.
- **Namnbyte eller synonym:** uppdatera uppslagsord, länktexter och mål. Behåll det gamla ordet som sökingång endast om det fortfarande förklaras i böckerna. Lokala namn och svenska former får egna sökingångar till samma beskrivning; regional användning ska framgå av målet. Slå inte samman skilda arter eller personer för att de delar ett namn.
- **Flytt, delning eller borttagning:** sök alla registerhänvisningar till den gamla filen, rubriken och benämningen. Byt till rätt definitionsställe, dela hänvisningarna eller ta bort dem. Behåll inget uppslag vars sista beskrivning försvunnit. Kontrollera även delvis borttagna förklaringar där fil och rubrik finns kvar.

Följ befintliga tvåkolumnstabeller och svensk alfabetisk ordning, Å–Ä–Ö sist. Namnens typ skiljer exempelvis en stad från ett rike och en gud från en exempelperson. Böjningsformer kan dela betydelse; geografiska och lärda alternativ får egna sökbara uppslag när de finns förklarade. Använd relativa `.md`-länkar till den närmaste rubriken som verkligen omfattar definitionen. Om avsnittet blir för långt för en användbar hänvisning, sätt en beständig rubrik eller ett MyST-mål vid definitionen och länka dit.

## Validera efter uppdatering

1. **Från text till register:** lista de nya, ändrade och borttagna definitionerna och beskrivna namnen i arbetsunderlaget. Kontrollera att varje ändring har rätt motsvarighet i registret. Ange skäl för bortval som exempel eller rena omnämnanden.
2. **Från register till text:** öppna varje tillagd eller ändrad hänvisning och läs målstycket. Kontrollera att det faktiskt förklarar uppslaget och den aspekt länktexten lovar. Fungerande URL räcker inte. Kontrollera synonymer, namnkollisioner, borttagna definitionssteg och dubbletter.
3. **Teknik:** kör `rtk make docs` från reporoten; bygget ska passera med varningar som fel. Följ ändrade länkar i byggd HTML och kontrollera att rätt avsnitt visas, även fragmentlänkar. Kör `rtk git diff --check`. Vid ändrad registerstruktur kontrolleras även bokstavsnavigering, bokhylla och smal skärm.
4. **Redovisa:** ange berörda uppslag, metod, resultat och kvarstående brister i PR eller relevant knowledge-underlag enligt [verify-output](../verify-output/SKILL.md). Skilj länkars tekniska giltighet från innehållstäckning. Inget bygge bevisar att alla begrepp i löptext har hittats.

Kontrollera hela registret vid större omflyttningar eller om dess struktur ändras. Vid en lokal ändring räcker berörd text, uppslag och beroenden tillsammans med det vanliga dokumentationsbygget. Skapa inget nytt programverktyg enbart för detta redaktionella arbete; tillfälliga inventeringsfiler hör till repots `tmp/`. Registret har inget parallellt generatororiginal att uppdatera.
