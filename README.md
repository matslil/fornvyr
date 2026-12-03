# Fornvyr

Fornvyr är ett svenskt bordsrollspel om människor som tillsammans förändrar sin värld. Reglerna utgår från Fate Condensed. Världen heter Mundor: en medeltida värld där gudar, väsen och andra övernaturliga krafter är verkliga. En ny kampanj börjar normalt år 1280; därefter avgör spelgruppens handlingar vad som händer.

**Version 0.1 är ett spelbart förslag för provspelning.** Användarens grundidéer finns i [projektdefinitionen](knowledge/projekt.md). Speltexten beskriver vad som gäller i Mundor, oavsett företeelsernas historiska ursprung. Forskningsunderlag, referenser och designresonemang samlas i `knowledge/`. Kulturernas underlag är ett första urval med global räckvidd, inte en fullständig katalog över världens alla traditioner.

## Börja spela

1. Läs [Att spela Fornvyr](story/bocker/ars-ludendi/borja-har.md), följt av [Fakta — det som är sant och spelar roll](story/bocker/ars-ludendi/fakta.md). Fortsätt sedan till [snabbstarten](story/bocker/ars-ludendi/snabbstart.md) för det första tärningsslaget.
2. Skapa grupp och rollpersoner med [grundreglerna](story/bocker/ars-ludendi/grundregler.md), [gemensamma historiesegment](story/bocker/ars-ludendi/gemensam-bakgrund.md) och [rollformuläret](story/bocker/ars-ludendi/rollformular.md). Använd [historiekort](story/bocker/ars-ludendi/historiekort.md) för det ni skickar mellan er.
3. Läs [Börja använda magi](story/bocker/ars-magica/magi.md) om du vill spela en magisk utövare. Välj sedan förankring och avgränsade förmågor inom rollpersonens vanliga förmågeplatser.
4. Spela [Klockan under vadstället](story/bocker/ars-narrandi/aventyr/klockan-under-vadstallet.md), en kort startsituation med flera möjliga lösningar.

Vill du spela alv, älva, dvärg eller ett annat väsen? Välj bland [68 spelbara släkten i Scientia Stirpium](story/bocker/scientia-stirpium/inledning.md) och följ [Spela ett väsen](story/bocker/ars-ludendi/spela-ett-vasen.md), med tre kompletta exempelpersoner. Förteckningens historiska täckning och senare belägg redovisas i [underlaget](knowledge/scientia-stirpium.md).

För mänskliga rollpersoner finns [78 kulturporträtt](story/bocker/scientia-stirpium/manniskornas-hembygder.md#kulturvarianter-i-bokstavsordning) med egna bilder, utseende, klädsel och lokala särdrag.

Söker du ett ord eller namn? [Index Verborum — Ordregistret](story/bocker/index-verborum/inledning.md) leder till definitioner och beskrivningar i alla spelböcker.

## Lär känna Mundor

- [Mundor år 1280](story/bocker/scientia-mundi/mundor.md): världens förutsättningar, geografi, historia och resandens villkor.
- [Mundors gällande världskarta i SVG](story/bocker/scientia-mundi/kartor/mundor-atlas-1280.svg): länder, vatten, terräng, platser och färdleder, med öster uppåt.
- [Landsförteckning och landsutsnitt](story/bocker/scientia-mundi/landatlas.md): 67 länder och kartregioner med platser, vegetation och färdleder. Alla landsutsnitt använder världskartans gemensamma SVG-original.
- [Karttecken i SVG](story/bocker/scientia-mundi/kartor/karttecken.svg): berg, markslag, skogar och landmärken i större skala.
- [Ars Sacra — Mundors religioner](story/bocker/ars-sacra/inledning.md): 45 alfabetiska kapitel med gudabilder, läror, riter, förpliktelser och regionala skillnader samt [ingångar från alla atlasens land](story/bocker/ars-sacra/religioner.md).
- [Kulturer och traditioner](story/bocker/ars-sacra/traditioner.md): människor, heliga platser och övernaturliga krafter i världens olika delar.
- [Länder och kulturkretsar](story/bocker/scientia-gentium/lander-och-kulturkretsar.md): atlasens samtliga 67 landsposter med kulturer, religioner och sociala normer, följda av en [översikt över 36 kulturkretsar](story/bocker/scientia-gentium/kulturkretsar.md).
- [Scientia Septentrionis — Norden](story/bocker/scientia-septentrionis/inledning.md): jämförelse mellan grannländerna, gemensamma färder, historia, tro och vardag.
- [Scientia Sueciae — Sverige](story/bocker/scientia-sueciae/inledning.md): atmosfär, hushåll, makt, lag, betalning, seder, detaljerade platser, resor och kungaföljd.
- [Mallen för värld, region och land](skills/referenser/landsbeskrivning.md): innehållslista, kapitelordning och ansvar mellan böckerna.

## Utveckla Fornvyr

[Fornvyrs tolv böcker](story/bocker/README.md) samlar spelmaterialet i Ars- och Scientia-serierna. Varje bok har en egen katalog och innehållsingång.

År **1280** styr den historiska utgångspunkten. När exakt kunskap saknas får dokumentation före eller efter året användas för extrapolering, och luckor fyllas med rimliga detaljer. Andra aspekter kräver mindre exakt årtalsöverensstämmelse. [1280 och rimlig utfyllnad](skills/referenser/1280-och-rimlighet.md) beskriver hur principen används vid skapande, verifiering och validering.

Bygg all dokumentation, inklusive `knowledge`, med `make docs` (Python 3.14 och GNU Make). HTML-resultatet finns i `_build/html/index.html`; `make docs-serve` startar en lokal förhandsvisning. [Bygganvisningen](engineering/documentation/README.md) beskriver installation, underhåll och Read the Docs-konfigurationen.

Bygg en separat PDF av varje spelbok med `make docs-pdf`. Filerna hamnar i `_build/pdf/` och har egna innehållsförteckningar samt tryckta bok- och sidhänvisningar. Även enskilda bokmål, som `make pdf-scientia-sueciae`, bygger hela serien för att hålla sidnumren samordnade. Knowledge och utvecklingsdokument ingår inte. [PDF-anvisningen](engineering/documentation/pdf/README.md) beskriver beroenden, sidlayout och länkar mellan böcker.

Den gemensamma mörka bokmallen visar tolv illustrerade omslag, gotiska rubriker och ett [anfangprov i snabbstarten](story/bocker/ars-ludendi/snabbstart.md). [Formunderlaget](knowledge/dokumentationsform.md) redovisar inspiration och typsnittsval.

[AGENTS.md](AGENTS.md) ger ingången och de gemensamma ramarna. [Skillindexet](skills/README.md) leder till de konkreta arbetsflödena, och [WoW-anpassningen](skills/anpassning.md) förklarar deras ursprung och lokala ändringar. [Story-skills](story/skills/README.md) hanterar spelmaterialet; [engineering-skills](engineering/skills/README.md) hanterar eventuella framtida verktyg, som ska skrivas i Topal.

[Kunskapsindexet](knowledge/README.md) samlar underlagen. [Kulturunderlag](knowledge/kulturunderlag.md) och [underlag för värld och regler](knowledge/varldsunderlag.md) skiljer historiska belägg från världsval. [Tregrunden och alternativen](knowledge/magins-grund.md) prövar magins modell och dess gränser.

[Skrifter och hälsningar omkring 1280](knowledge/skrifter/README.md) visar historiska skrifter från hela världen och väsendespråkens tecken, med läshjälp, betydelse och märkta rekonstruktioner.

[Designval och Fate-jämförelse](knowledge/designval.md), [källförteckning](knowledge/kallor.md) och [granskning och provspelningsplan](knowledge/granskning.md) gör underlaget granskningsbart. [AI-användning](AI-USAGE.md) redovisar omfattningen av denna leverans.

Projektets material omfattas av [LICENSE.md](LICENSE.md), med tredjepartsuppgifter i [erkännanden](ERKANNANDEN.md). För bidrag gäller [CONTRIBUTING.md](CONTRIBUTING.md).
