# Forskningsunderlag och speltext

Ursprung: användarens instruktion inför PR #2. Den gäller fortsatt; detta dokument gör den till en gemensam arbetsinstruktion för berörda skills.

## Vem läser vad?

| Material | Placering | Innehåll |
| --- | --- | --- |
| Värld, kulturer, religioner och varelser | Respektive bok under `story/bocker/`, enligt [bokindelningen](bokindelning.md) | Det som gäller i Mundor, beskrivet direkt |
| Regler, exempel och formulär | `story/bocker/ars-ludendi/` och `story/bocker/ars-magica/` | Hur spelet fungerar, utan forskningshänvisningar eller ändringshistorik |
| Magins natur och samband | `story/bocker/ars-magica/` | En stämningsbärande framställning inifrån världen, så regelfri som möjligt; spelmekaniken hör till Ars Magicas regelkapitel |
| Spelledarstöd och äventyr | `story/bocker/ars-narrandi/` | Spelbara förhållanden, personer, hemligheter och möjliga följder |
| Forskningsunderlag och designresonemang | `knowledge/` | Referenser, stödets räckvidd, osäkerheter och skapade världsval |
| Processinstruktioner | `skills/`, `story/skills/`, `engineering/skills/` | Hur agenter arbetar; dessa är inte speltext |
| Licenser och erkännanden | Projektroten | Tredjepartsuppgifter och upphov; behåll dem |

Speltextens utsagor gäller inom Mundor oavsett historiskt ursprung. En person i världen kan tro fel eller ljuga; skriv då vems föreställning det är. Forskningsosäkerhet ska inte formuleras som att en redan etablerad företeelse kanske inte finns i Mundor. Öppna designalternativ hör till knowledge tills ett alternativ används i speltexten.

Ändringshistorik, tidigare benämningar och diskussioner om hur spelet utvecklats hör till knowledge. Skriv speltexten för den som möter spelet för första gången och behöver förstå vad som gäller nu.

## När en företeelse införs eller ändras

1. Hitta dess underlag via [kunskapsindexet](https://github.com/matslil/fornvyr/blob/main/knowledge/README.md). Länka från underlaget till den konkreta speltexten och ange avsnitt, nummer eller annat stabilt kännetecken. Speltexten behöver ingen länk tillbaka.
2. För historiska anspråk: ange vad källan stöder, referens, tid, plats och begränsning. Skilj daterat föremål eller text från en senare tolkning, muntlig tradition eller egen slutsats. Skriv vad som faktiskt har lästs, även om det bara är ett abstract.
3. Ange vad som är skapat för Fornvyr: exempelvis verksam magi, dess villkor, namngivna personer eller förenklande metafysik. Uppgifter om historisk tro är inte belägg för faktisk övernaturlig verkan.
4. Skriv världens företeelse och reglernas procedur direkt i speltexten. Ta inte med forskningsreferenser, källnoter eller etiketter som ”historiskt belagt”, ”senare uppteckning” eller ”påhittat för spelet”.
5. Vid omarbetning: flytta relevanta referenser och reservationer till knowledge innan de tas bort ur speltexten. Uppdatera kopplingen till det nya avsnittet; behåll evidens som fortfarande är användbar.

Om forskning inte ger tillräckligt stöd, dokumentera luckan. En företeelse kan ändå skapas inom uppdragets ramar och gälla i Mundor; beskriv den då som ett världsval i knowledge. Att skapa en ny världsdetalj kräver inte ett historiskt belägg. Tillämpa [1280 och rimlig utfyllnad](1280-och-rimlighet.md) för extrapolering från tidigare eller senare dokumentation och rimlighetsbedömning av tillägg. Det ska framgå vad källan stöder och vad överföringen till startåret tillför.

## Exempel som skiljer uppgifterna

En historisk relik och föreställningar om helgonförbön kan ha källstöd. Att just en relik läker människor som deras gemenskap avvisat är Fornvyrs världsval. Knowledge dokumenterar båda delarna med olika status. Speltexten beskriver relikens verkan och villkor.

Om ett nytt forskningsresultat ändrar dateringen av en ritual, rätta underlaget och bedöm följden enligt årtalsprincipen. Senare bevarande är inte samma sak som senare uppkomst. En belagd anakronism väger däremot tyngre än avsaknad av exakt datering. Vid en beställd genomgång av världen rättas sådana konflikter inom uppdraget; rimliga extrapoleringar behöver inte tas bort.

## Kontroll före leverans

Kontrollera att ändrade historiska anspråk har relevanta referenser och att de inte säger mer än källorna. Följ kopplingen till speltexten och kontrollera att även skapade delar redovisas som sådana i underlaget.

Granska de ändrade filerna i `story/bocker/` efter forskningshänvisningar, även fotnoter, bibliografiska parenteser och ursprungsmarkeringar utan URL. Interna länkar mellan spelkapitel är tillåtna. Processfiler i `story/skills/` och projektets erkännanden ska inte omfattas av ett generellt förbud mot länkar eller referenser.
