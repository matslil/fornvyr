# Granskning av språkbeslut och typsnittsleverans

Datum: 2026-11-28. Bas: `9b8bd204a9ac`, efter merge av PR #11. Granskningen gäller denna PR:s dokumentation, speltext och sju typsnitt. Tidigare lokala manus, ljudkontroller och skriftbilder ligger kvar i arbetsarkivet enligt [provsammanfattningen](https://github.com/matslil/fornvyr/blob/main/knowledge/sprakprov/README.md).

## Beslut, kontinuitet och faktisk återkoppling

Agenten har jämfört texten med användarens bortval och senare språkbeslut: Dovahzul för drakar, High Valyrian för ett jinnhov samt Dothraki för jättar och bergtroll. Original-Khuzdul, Klingon och Esperanto står kvar endast som historik över bortvalen. Neo-Khuzdulspåret skiljs uttryckligen från den självständiga provrekonstruktionen och från The Dwarrow Scholars material. De övriga kandidaterna har inte omklassificerats till beslutade världsspråk.

Den nya speltexten placerades i Scientia Gentium och kontrollerades mot grundreglernas språkkunskap och magins begripliga andekontakt. Den innehåller inga forskningsreferenser. Jättarnas och bergtrollens gemensamma språk och skilda taltraditioner redovisas som skapade världsval i knowledge. Ursprungsgåtan lämnas öppen även för spelledaren. Moderna språkmodeller är medvetna tillägg till Mundor, inte historiska belägg från 1280.

**Mänsklig återkoppling:** användaren har lyssnat och uttryckt att Dovahzul passade bättre som drakspråk. Ingen fullständig språkgranskning, historisk expertgranskning eller provspelning har genomförts. Agentens egen kontinuitetsgranskning är inte oberoende review.

## Komplettering med sparad drakröst

Kompletteringens bas är `3795db30a6e4` på PR #12. Användarens val av **ny röst 3** i den mer gutturala omgången har jämförts med Voice Designs svar och det efterföljande sparsvaret. Tjänsten bekräftade profilnamnet **Fornvyr – drake**, röst-ID `6xDqi6MKfjiqqRXRu6Cg` och profillänken. Beskrivningen och provtexten i [provsammanfattningen](https://github.com/matslil/fornvyr/blob/main/knowledge/sprakprov/README.md) återger genereringens inmatning. Provlängden kommer från tjänstens metadata.

Detta är kontroll av dokumentation och sparad profilidentitet. Agenten har inte gjort en egen genomlyssning av de nya förslagen. Användaren har valt rösten för dess klang; korrekt Dovahzul-uttal har inte bedömts med den nya rösten. Ljudfiler och signerade provlänkar ingår inte i kompletteringen.

## Typsnitt och teknisk kontroll

- Sju fontfiler har lästs med fontTools. Familjenamn, version, upphov och licensfält har kontrollerats mot medföljande licensmeddelanden och relevanta uppströmskällor. Fontfilerna är oförändrade; manifestets SHA-256 jämfördes med de hämtade eller tidigare lokalt bevarade filerna.
- nasin nanpa 4.0.2 anger **MIT**, inte OFL. Både paketets licens och fontens metadata har kontrollerats. Ithkuil Basics OFL-text och upphov samt Litterae Ignotaes uttryckliga tillstånd har extraherats till läsbara meddelandefiler utan att fonten ändrats.
- HarfBuzz har format de elva raderna i [teckenprovet](../typsnitt/teckenprov.svg) utan saknade glyfer. Sitelen pona via latinska ligaturer och via UCSUR ger samma två tecken. Ithkuil Basics `p` och rotationssekvensen `p'` har kontrollerats; ingen automatisk översättning av romaniserad Ithkuil påstås.
- Constructium täcker specialtecknen i de kontrollerade latinska proven, bland annat High Valyrians långa vokaler och ñ. Cirth och Tengwar har testats med angivna privata kodpunkter. Detta visar tekniskt teckenstöd, inte korrekt stavning för varje språk och skriftläge.
- Teckenprovet har rasteriserats och granskats visuellt av agenten. Typsnittstexterna klipps inte och de två sitelen-inmatningarna ser likadana ut. Provet innehåller inga teckengestalter från de äldre lokala fonter vars villkor är oklara.
- Inmatningsanvisningarna redovisar särskilda begränsningar: privat kodning, drakfontens specialtangenter, Ithkuils kompositionskodning samt EnochianOpens begränsade teckenurval och behov av separat layout. Installation har inte testats i varje operativsystem eller skrivprogram.

**Kvarstående fontfråga:** ingen tillåtande återdistributionslicens har verifierats för High Valyrians egna tecken. Den tidigare provfonten medföljer därför inte; Constructium ger stöd för den latinska formen. WurdBendurs ursprungssida och drakfontens äldre forumkarta gav 403; dokumentationen skiljer dessa åtkomstluckor från de licensmeddelanden som faktiskt kunnat läsas i filerna.

## Leveranskontroller

Relativa fillänkar, manifestets filer och licensmeddelanden, SVG:s XML och diffens blanksteg har kontrollerats. Dokumentationen har byggts med `make docs`, med Sphinx-varningar som fel. De sju nedladdningsbara fontfilerna och deras länkade licensmeddelanden har jämförts med kopiorna i det byggda resultatet.

PR:ns filurval har kontrollerats för att utesluta ljudfiler, tillfälliga cachefiler och det lokala arbetsarkivet. Inga regler eller nya programverktyg har införts. Bestående instruktionen om repositoryts `tmp/` dokumenteras i AGENTS och berörda skills enligt användarens uttryckliga korrigering; dess formulering lämnas för mänsklig PR-granskning och betecknas inte som självständigt godkänd av agenten.

Tekniska kontroller ersätter inte språkexpertis. Fortsatt arbete kan granska fullständiga språktexter och ortografier, utforma ett eventuellt gemensamt handelsspråk samt göra nya röstprov för jinner och bergtroll om sådana beställs.
