# Bokform, omslag och anfanger

Beställt 2026-11-28: en ny mörk dokumentationsmall för lokala byggen och Read the Docs, mer tidsenlig form och typsnitt, omslag till alla nio böcker samt ett kapitelprov med anfang. Basrevision: `a83ec0dfa77fdc5f3f06caa8175b72755e7e4d14`. Mallen och bildvalen är AI:s genomförandeförslag inom uppdraget, inte mänskligt godkända historiska rekonstruktioner.

Efter förhandsvisningen gav användaren omdömet **”Det blev bra!”** och beställde att förändringen skulle slutföras och lämnas som PR. Det är positiv återkoppling på presentationen och beslut om leverans, inte historisk expertgranskning eller ett beslut att aktivera anfanger i alla kapitel.

## Förebild och avgränsning

Formen anknyter till illuminerade handskrifter omkring 1200-talet: färgade initialer, rubriker, miniatyrer och ornament som markerar textens delar. Den mörka skärmbakgrunden är användarens presentationsönskemål. Bokomslagen är moderna framsideskompositioner med handskriftsinspiration; de återger varken ett särskilt historiskt bokband eller en identifierad handskriftsida från exakt 1280.

[University of Nottingham, Decoration and illumination](https://www.nottingham.ac.uk/manuscriptsandspecialcollections/researchguidance/medievalbooks/decorationandillumination.aspx), läst 2026-11-28, beskriver hur initialer, illustrationer och bårder markerar textindelningar och hjälper läsaren. Översikten beskriver också bruket av guld, silver och färgpigment. Detta stöder valet av inramad anfang och guld-, blå- och rödfärgade ornament. Den exakta mörka paletten, ornamentens teckning och omslagens uppbyggnad är skapade för Fornvyr. Inga museibilder har kopierats.

## Typsnitt

**Grenze Gotisch** används i rubriker, boknamn och anfang. [Omnibus-Types originalprojekt](https://github.com/Omnibus-Type/Grenze-Gotisch), läst 2026-11-28, är källa för fontens identitet och gotiska formspråk. Det är ett modernt digitalt typsnitt, inte belägg för en viss skrivhand år 1280. Valet ger gotisk prägel utan att göra all löptext till tät handskriftsimitation.

**Gentium Plus** används i löptext, med separata filer för rak, kursiv, fet och fet kursiv. [SIL:s presentation](https://software.sil.org/gentium/), läst 2026-11-28, beskriver familjens läsbarhet, kalligrafiska drag och stöd för latin, grekiska och kyrilliska. Det är ett medvetet modernt läsbarhetsval. Skriftgalleriets egna teckenbilder och språkfonter ersätts inte av dessa webbtypsnitt.

Fem oförändrade TTF-filer har hämtats från Google Fonts distribution, låst till revision `5026800714d07231937d92eb4cceabf06e05d74e`. [Manifestet](../engineering/documentation/static/fonts/manifest.json) anger källadresser och SHA-256. Båda familjerna distribueras med sina SIL OFL 1.1-meddelanden. Upphov anges på projektnivå i [erkännandena](../ERKANNANDEN.md). Fontfilerna är inte AI-genererade eller modifierade.

Licensfilerna har normaliserade LF-radslut och saknar avslutande blanksteg; ordalydelsen är oförändrad. Manifestet bevarar även kontrollsummorna för uppströmsversionerna av licensfilerna.

## Omslagens motiv

Alla nio bilder är genererade med det inbyggda bildverktyget `image_gen`. Ars Ludendis omslag var bildreferens för övriga åtta. [De fullständiga prompterna](dokumentationsform-prompter.json) bevarar inmatningarna. Originalresultaten har kodats om till WebP med kvalitet 88 för webbvisning, utan beskärning; de distribuerade filerna är 1024 × 1536 pixlar. Bildverktygets titelskrift är en del av bilden, inte satt med webbplatsens fontfiler.

| Bok och omslag | Skapat motiv |
| --- | --- |
| [Ars Ludendi](../story/bocker/ars-ludendi/borja-har.md) | Tre människor vid ett bord med tärningar |
| [De Natura](../story/bocker/ars-magica/tregrunden.md) | Träd med rötter och grenar mellan sol och måne |
| [De Usu](../story/bocker/ars-magica/magi.md) | Lärd med bok, örter och eldskål |
| [De Creaturis](../story/bocker/ars-magica-de-creaturis/inledning.md) | Bevingad drake i bestiarieform |
| [Ars Narrandi](../story/bocker/ars-narrandi/moten-och-mystik.md) | Berättare och lyssnare under ett träd |
| [Scientia Mundi](../story/bocker/scientia-mundi/mundor.md) | Symboliskt världslandskap med berg, vatten och stad |
| [Scientia Gentium](../story/bocker/scientia-gentium/folk-och-vardag.md) | Resenärer som möts vid en stadsport |
| [Scientia Religionum, arkiverat omslag](bokomslag/scientia-religionum.webp) | Öppen bok, ljus och valvbåge |
| [Scientia Creaturarum](../story/bocker/scientia-creaturarum/inledning.md) | Hjort, räv och fåglar bland bladverk |

Miniatyrerna är tematiska illustrationer, inga nya regler eller bestämningar av världens metafysik. Tärningarna på omslaget är dekorativa vanliga tärningar; spelets ödestärningar beskrivs i reglerna. Scientia Mundis omslagsbild ersätter inte den gällande atlasen och ska inte läsas som geografi. Religionernas bok får ett gemensamt handskriftsmotiv, inte ett påstående att alla Mundors religioner delar en rit eller en helig bok. Västerländsk bokkonst är seriens valda formram, inte en bild av all världens bokproduktion.

## Anfang och granskning

[Snabbstarten](../story/bocker/ars-ludendi/snabbstart.md) är enda aktiverade kapitelprovet. Det markerade inledningsstyckets D blir större, guldfärgat och inramat mot en rödbrun yta. Hela ordet och stycket finns kvar som vanlig text i läsordningen. Formen kan tillämpas på fler kapitel med samma markering enligt [bygganvisningen](https://github.com/matslil/fornvyr/blob/main/engineering/documentation/README.md#prov-med-anfang).

AI har granskat alla nio omslag i en gemensam bildöversikt samt läst titlar och motiv. Teknisk och visuell egenkontroll av webbsidor, mobilvisning, typsnitt och anfang redovisas i [bygggranskningen](../engineering/documentation/knowledge.md). Det är inte mänsklig paleografisk expertgranskning, tillgänglighetscertifiering eller provspelning.

## Sammanslaget magiomslag efter PR #30

Ars Magica använder trädmotivet från De Natura. Det inbyggda bildverktyget fick instruktionen att behålla texten FORNVYR och Ars Magica, trädet, sol/måne, färger och bård, men ta bort undertiteln De Natura och fylla ytan med motsvarande mörka bakgrund. Den nya bilden sparas i magibokens katalog; de två tidigare omslagen bevaras i `knowledge/bokomslag/`. [Bokrevisionen](bokrevision-och-tryckutgavor.md) redovisar leveransen.
