# Placera spelmaterial i rätt bok

Bokindelningen följer användarens titelval och uppdelning mellan magiska och mundana varelser. [Bokindexet](https://github.com/matslil/fornvyr/blob/main/story/bocker/README.md) anger de elva titlarna och deras kataloger under `story/bocker/`. [Besluts- och flyttunderlaget](../../knowledge/bokindelning.md) redovisar tillämpning, källor och granskning.

## Välj innehållets hem

- Grundregler, rollpersonsskapande och formulär hör till **Ars Ludendi**. Spelledarråd, kampanjförberedelse och äventyr hör till **Ars Narrandi**.
- **De Natura** äger magins grundfundament och samband, framställda inifrån världen för att bevara bokens stämning. Håll boken så regelfri som möjligt; sammanfattningar av spelmekanik hör till **De Usu**. Där beskrivs tillämpningen: tillåtelse, handlingar, omfattning, villkor och spelmekanik för människor, väsen och gudar. Ändringshistorik och diskussioner om spelets utveckling hör till knowledge, inte till speltexten.
- **Scientia Stirpium** (föreslagen titel) äger spelbara släkten inklusive människan, deras igenkänningstecken, bilder och mötesprofiler. Människors regionala spelarinriktade utgångspunkter finns här; utförlig kultur stannar i Gentium. Detta val har företräde framför magisk/mundan indelning. **Ars Magica — De Creaturis** beskriver övriga magiska och övernaturliga mötesvarelser, exempelvis den eldsalamander användaren nämner. **Scientia Creaturarum** beskriver mundana varelser. Klassificera efter varelsens egenskaper i Mundor, inte enbart efter vad som finns i verkligheten eller om varelsen är intelligent. Ett enskilt förtrollat djur behöver inte flytta hela sin art till den magiska boken.
- Varelseböckerna beskriver varelser som hör till Mundors värld, normalt med anknytning till verkliga världens legender och sägner för de övernaturliga väsena, och till djurlivet för mundana varelser. Ett väsen skapat enbart för ett visst äventyr hör lokalt till det äventyret i **Ars Narrandi**, tillsammans med sina egenskaper och spelvärden. Att det förekommer i ett äventyr gör det inte till en etablerad varelsetyp i världen. Ett äventyr får använda en etablerad varelsetyp genom hänvisning till varelseboken; individens särdrag stannar i äventyret.
- Geografi, atlasoriginal, lokala kartor, naturmiljöer, klimat och övergripande historisk orientering hör till **Scientia Mundi**. Världens varelsers egna beskrivningar hör till varelseböckerna; naturmiljön kan hänvisa dit.
- Kulturer, samhällen, sociala strukturer, språk och relationer hör till **Scientia Gentium**. Dyrkan, religioner, gudar och heliga relationer hör till **Scientia Religionum**. Samma varelsetyp kan tillhöra flera kulturer; ett samhälle kan omfatta flera typer av varelser.
- **Index Verborum — Ordregistret** är den gemensamma registerboken. Termer och beskrivna namn får uppslag med länkar till sina sakböcker, och flera definierande steg får varsin aspektbeskrivning. Definitionerna flyttas inte till registret. Underhåll och validering vid tillägg, ändring, namnbyte, flytt och borttagning följer [maintain-index](../maintain-index/SKILL.md).

## Regionala varianter och hänvisningar

Ge varje etablerad varelsetyp i världen ett huvudsakligt hem i rätt varelsebok. Ange vilket namn som används i vilken region. Verkliga artvarianter får separata porträtt, också när mycket är gemensamt. Skilj dessa från regionala synonymer, könsformer, hamnar och ämbetstitlar. Varje spelbar art får ett särskiljande kännetecken, en kort beskrivning av typiskt utseende samt bild av man och kvinna när båda kön finns. Kön styr bildurvalet men behöver ingen egen förklarande text. Regionala former kan ha mycket gemensamt enligt användarens beslut; liknande namn ensamma räcker inte för att slå samman skilda traditioner. Dokumentera den historiska jämförelsen och Mundors val i knowledge. Äventyrslokala väsen hålls i äventyret och får inget påhittat utbredningsområde för att passa in i en varelsebok.

En gud eller ett väsen kan behöva beskrivas ur flera perspektiv. Låt religionsboken äga dyrkan och relationerna, varelseboken det konkreta mötets egenskaper och magiboken de gemensamma reglerna. Använd hänvisningar så att samma spelvärden och regler inte får flera konkurrerande original. **Ars/Scientia är bokgrupper, inte en uppdelning mellan fiktion och forskningsbelägg.** All speltext anger vad som gäller i Mundor.

Forskningsunderlag, källor, osäkerheter och öppna designalternativ stannar i `knowledge/` enligt [forskningsunderlag och speltext](forskning-och-speltext.md). Processer stannar i skills och tekniskt byggunderlag i engineering. En ny bokkatalog är inte en beställning att fylla alla dess framtida kapitel.

## Vid flytt eller delning

Flytta innehåll med bevarad innebörd och Git-historik. Uppdatera inkommande och utgående länkar, rubrikfragment, kunskapskopplingar, bokindex, Sphinx-innehållsförteckning och berörda assetvägar. Bevara `mundor-atlas-1280.svg` som enda gällande kartoriginal; landsutsnitt använder dess vyer. Kontrollera bygget och de publicerade länkarna. Förändra inte en regel eller ett historiskt anspråk enbart för att det byter katalog.

Uppdatera samtidigt Index Verborums hänvisningar, inklusive alternativa namn och länkar till deldefinitioner. Kontrollera att målstycket fortfarande definierar det uppslag och den aspekt som länken anger.
