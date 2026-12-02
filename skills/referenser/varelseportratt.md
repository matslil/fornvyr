# Mall för varelseporträtt

Använd samma grundordning i Scientia Creaturarum, Ars Magica — De Creaturis och Scientia Stirpium.
Varje varelsetyp får en egen sida. Äventyrsspecifika individer hör till äventyret.

```markdown
# Svenskt namn

*Latinskt namn: Vetenskapligt artnamn eller lärd benämning.*

<!-- Lägg här en MyST-image med alt-text, bredd 240px och klassen creature-portrait. -->

**Hemvist:** Landskap, region och miljö.

**Förekomst:** Hur vanlig varelsen är där den hör hemma.

**Levnadssätt:** Ensam, par, familj eller flock; viktiga undantag.

## Kännetecken och lynne

Utseende, föda, beteende och mötet med människor. Vad väcker angrepp?
Vad får varelsen att dra sig undan? Skriv som en lärd i Mundor omkring 1280.

## Det förunderliga

Endast för övernaturliga varelser: beskriv vad som skiljer dem från vanliga
djur, var kraften kommer ifrån och dess villkor enligt Ars Magicas naturkapitel.

<!-- Lägg här en MyST-admonition med titeln Regelruta och klassen creature-rules. -->

**Fakta:** Två eller tre konkreta egenskaper med både möjligheter och begränsningar.

**Färdigheter:** Relevanta färdigheter och värden.

**Tålighet:** Kroppslig och själslig stress samt tillgängliga konsekvenser.

**Handlingar:** Angrepp och försvar. För specialförmågor: utlösare,
handling, mål, motstånd, utfall, varaktighet och begränsning.

**Att möta varelsen:** Upptäckbara tecken och minst en möjlighet utöver strid.
```

Bildsyntax:

````markdown
```{image} bilder/varelsens-namn.webp
:alt: Kort beskrivning av djurets synliga kännetecken.
:width: 240px
:class: creature-portrait
```
````

Regelrutans syntax:

````markdown
```{admonition} Regelruta
:class: creature-rules

**Fakta:** **Exempel på faktum**.

Här står reglerna på enkel nutida svenska.
```
````

## Redaktionella kontroller

- Latinska artnamn för verkliga djur är en läsarhjälp, inte ett påstående om
  medeltidens systematik. Sägnernas namn är lärda benämningar, inte biologiska taxa.
- Ange kvalitativ förekomst för Mundor omkring 1280. För inte över nutida
  rödlistning, utrotning eller införda bestånd till världen.
- Håll historiska belägg, osäkerhet, bildprompter och skapade tillägg i Knowledge.
  Speltexten beskriver vad som är sant i Mundor.
- Knyt varje porträtt till källunderlaget. Skilj rädsla för ett djur från
  verklig aggressivitet och från äldre felaktiga föreställningar.
- Använd grundreglernas färdigheter, stress och faktum. Ett faktum ger inte
  automatiskt +2. Räkna ut stress från Styrka och Vilja.
- Ange vilka konsekvensrutor den förenklade spelledarpersonen faktiskt har.
  Ett exemplar kan få andra värden i ett äventyr.
- En övernaturlig förmåga ska ha en begriplig gräns och ett möjligt gensvar.
  En kroppsegenskap är inte automatiskt aktiv magi; följ Ars Magicas natur- och regelkapitel.
- Kontrollera läsbarhet och bilder i både smal och bred dokumentationsvy.

Mallen är ett redaktionellt förslag som granskas tillsammans med sin tillämpning i PR.

## Spelbara släkten

Scientia Stirpium kompletterar mallen med **Namn och bygder**, **Typiskt utseende**, **Så känner den lärde igen släktet**, **Samhälle, språk och färder** samt **Som rollperson**. Beskriv kort kroppens form, storlek, yta och synliga drag under Typiskt utseende. Ange geografiskt namnbruk och håll verkliga artvarianter i egna porträtt. Kännetecknet skall skilja också människolika arter åt; skapade drag redovisas i knowledge.

Använd två MyST-figure med bildtexterna Man och Kvinna när båda kön finns, i en container med klassen `creature-gallery`; annars används den bild eller gestalt som passar varelsen. Detta styr bildurvalet och behöver ingen förklarande könstext i porträtt, inledning eller bildtexter. Övriga bildtexter beskriver det avbildade, exempelvis träkroppens fogar eller ängelns vingar. Bildernas dräkt och värv är exempel på individer. Mötesvärden och rollpersonsskapande hålls isär; tre förmågeplatser och vanlig färdighetspyramid gäller. Övriga mötesvarelser får inget stycke Som rollperson.
