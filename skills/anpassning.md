# WoW-anpassningen för Fornvyr

## Ordregister, beställning efter PR #26

Användaren beställer ett register över termer och beskrivna namn samt varaktiga agentinstruktioner för tillägg, namnbyte och borttagning. Den lokala skillen [maintain-index](maintain-index/SKILL.md) gör underhåll och validering till en del av samma ändring som saktexten. Den nås från AGENTS, skillindexet, handle-request, develop-story, develop-rules och verify-output. Det är en lokal utvidgning, inte ett påstående om att motsvarande skill finns i WoW.

Valideringen går från ändrad saktext till register och från register tillbaka till faktiskt definitionsinnehåll. Sphinx-bygget kontrollerar länkar, men kan inte avgöra om en förklaring saknas eller om ett namn endast tillhör ett exempel. [Registerunderlaget](../knowledge/index-verborum.md) redovisar första inventeringen och processprövningen. Registrets Markdown är original; inget nytt programverktyg eller parallellt generatororiginal införs. Instruktionerna är ett kontrollerat processförslag för mänsklig granskning i PR och ger ingen ny publiceringsbefogenhet.

## Ursprung och rättelse

Metodkälla: [matslil/wow](https://github.com/matslil/wow/tree/fc5408cb617114cd8ec8ae030bd94f25c2e7e88a), revision `fc5408cb617114cd8ec8ae030bd94f25c2e7e88a`. Den revisionen användes i grundutkastet och kontrollerades igen 2026-11-16. WoW:s LICENSE är Unlicense. Lokala skills är egna svenska bearbetningar; inget fullständigt mallträd eller externa kunskapsbibliotek har importerats.

I PR #1 sammanfattades arbetssätten i arbetsformer.md, AGENTS och projektdefinitionen. Skills, index och ett konkret flöde från agentinstruktion till arbetsuppgift saknades, trots att WoW:s adoption uttryckligen beskriver dem. Den redovisningen var otillräcklig som processinförande. Detta är rättelsen av den bristen.

Användaren meddelade 2026-11-16 att PR #1 och #2 är mergade och efterfrågade skills, dokumenterad anpassning och processstöd för forskningsuppdelningen. Detta dokument skiljer användarens krav från lokala implementeringsval. Det påstår inte att merge innebär historisk expertgranskning, mänsklig provspelning eller separat godkännande av varje designval.

## Vad har behållits och vad har ändrats?

Sökvägarna i första kolumnen avser WoW-revisionen ovan.

| WoW-underlag | Lokalt hem | Anpassning och skäl |
| --- | --- | --- |
| AGENTS.md, skills/README.md, workflows/adopt-existing-project.md | [AGENTS](../AGENTS.md), [skillindex](https://github.com/matslil/fornvyr/blob/main/skills/README.md), [projektdefinition](../knowledge/projekt.md) | Uppdrag väljer ett arbetsflöde; instruktionerna finns i repot och kan läsas utan global skillinstallation. Befintliga dokument återanvänds. |
| core/authority.md och core/change-workflow.md | [AGENTS](../AGENTS.md), [handle-request](handle-request/SKILL.md) | Användarens mandat, avgränsade uppdrag och granskade ändringar behålls. Svar på frågor kräver ingen PR. Redan beställd implementation fortsätter utan upprepade tillståndsfrågor; processförslag granskas i PR. |
| skills/research-knowledge/SKILL.md | [research-knowledge](research-knowledge/SKILL.md) | Källkritik specialiseras för kultur, plats och tid omkring 1280. Tro och praktik skiljs från verklig övernaturlig verkan, som är ett världsval. |
| skills/verify-output/SKILL.md | [verify-output](verify-output/SKILL.md) | Räkneexempel, begriplighet, alternativa handlingar och kontinuitet ersätter programtester för speltext. Teknisk kontroll kan inte bevisa spelglädje. |
| skills/run-methodology-retrospective/SKILL.md | [run-methodology-retrospective](run-methodology-retrospective/SKILL.md) | Används vid visad processbrist, exempelvis uteblivna skills. Motivering och följder hålls här; ingen automatisk ändring av WoW eller extern återkoppling. |
| story/skills/develop-story/SKILL.md och story/knowledge/guidelines.md | [develop-story](../story/skills/develop-story/SKILL.md) | Värld, kulturer och äventyr behandlas som spelbart material. Aktörers motiv, ledtrådar, oväntade val och bestående följder får egna kontroller. |
| Samma story-skill: regler, förgrenat innehåll och användbarhet vid spelbordet | [develop-rules](../story/skills/develop-rules/SKILL.md) | Egen lokal specialisering för användarens pedagogiska mål: syfte → procedur → exempel → undantag. Regel- och magiföljder prövas separat från berättarteknik. |
| engineering/README.md, engineering/core/ och develop-system-increment | [develop-tool](../engineering/skills/develop-tool/SKILL.md) | Behov → krav → realisering → verifiering behålls, liksom livscykelfrågor. Aktiveras först för ett faktiskt verktyg och använder Topal. |
| core/output.md: modulstruktur och kunskapsägare | [kunskapsindex](https://github.com/matslil/fornvyr/blob/main/knowledge/README.md), scoped skills | Spelunderlag samlas i befintliga knowledge. Verktyg får eget tekniskt underlag under engineering när de finns. Inga tomma moduler skapas. |
| core/output.md: AI-ursprung och tillfälliga filer | [AI-USAGE](../AI-USAGE.md), [verify-output](verify-output/SKILL.md), [handle-request](handle-request/SKILL.md), tmp/ i .gitignore | Befintlig avgränsning för AI-arbete respekteras; inget antagande om äldre författarskap. Enligt användarens precisering 2026-11-28 ska tillfälliga arbetsfiler och verktygscacher ligga under repositoryts ignorerade tmp/, inte systemets potentiellt RAM-baserade /tmp. |

## Viktiga lokala avgränsningar

**Två domäner.** Regler är en del av rollspelsverket. Story-spåret behöver inga programvarufaser, EARS-krav eller releasegrindar. Engineering använder spelregler som källa men äger endast verktyg och deras tekniska underlag.

**Engineering före första verktyget.** WoW:s sju livscykelsteg sammanfattas som relevanta utfall i develop-tool. Separata fas-, roll-, SysML- och profilträd införs inte i ett repo utan programverktyg. Tydliga prövbara krav behövs när ett verktyg byggs; EARS och SysML föreskrivs inte generellt. Behov av formella fasbeslut eller oberoende granskare avgränsas för ett konkret större verktygsuppdrag. Detta är en förenklad lokal process, inte ett påstående om full överensstämmelse med WoW:s engineering eller någon standard.

**Topal.** Användarens språkval ersätter WoW:s exempel på Rust-profiler. Utvecklaren ska undersöka verkligt Topal-stöd vid arbetstillfället. En skill är en instruktion, inte en beställning att skapa verktyg.

**Forskning och fiktion.** WoW:s råd att hålla belägg nära ägande implementation anpassas till två läsare: underlaget länkar till spelkapitlet, men spelkapitlet behöver ingen källhänvisning tillbaka. Verkliga kulturers historiska belägg granskas i knowledge; det som står i Mundors speltext gäller där. Forskningsluckor ska inte fyllas med obelagda historiska påståenden.

**Riktår och rimlighet.** Användarens precisering 2026-11-28 införs i [1280 och rimlig utfyllnad](referenser/1280-och-rimlighet.md). Källkritiken behålls, men avsaknad av exakt årtalsbelägg ska inte fungera som ett allmänt underkännande. Historien prioriteras; dokumentation från före och efter året kan ge motiverade extrapoleringar, och luckor kan fyllas med rimliga världsval. Verifiering av belägg och intern överensstämmelse skiljs från validering av rimligheten. AGENTS och berörda skills leder till samma instruktion.

**Granskning och mandat.** WoW:s skilländringar kan förberedas, kontrolleras och föreslås utan att arbetet stannar före ett granskningsbart resultat. Mänskligt accepterande registreras när det finns; agenten får inte själv ge sitt förslag sådan status. Användarens uttryckliga beslut gäller redan och kräver ingen extra bekräftelse för att tillämpas. Publicering eller merge av framtida material följer uppdragets mandat.

**Upptäckt.** Lokala skills nås via AGENTS och skillindexen. Vi påstår inte att mappar med namnet skills automatiskt blir registrerade i alla agentklienter. Här ligger den bestående kopplingen i repositoryts agentinstruktioner.

**Ett hem för varje instruktion.** AGENTS ger ingång, gemensamt mandat och bestående användarkrav. Skills beskriver hur uppgifter utförs; gemensamma detaljinstruktioner ligger i skills/referenser. Detta dokument redovisar ursprung och anpassningsskäl. Den tidigare arbetsformer.md har integrerats i dessa hem och tagits bort eftersom den huvudsakligen upprepade innehållet.

## Hur beslut om forskningsuppdelning tillämpas

Den operativa regeln finns i [forskningsunderlag och speltext](referenser/forskning-och-speltext.md), så att olika skills inte behöver egna konkurrerande versioner.

| Vid vilket arbete? | Tillämpning |
| --- | --- |
| Uppdrag tas emot | handle-request identifierar berörd speltext, underlag och process vid ändrad avsikt |
| Källa undersöks | research-knowledge anger exakt stöd, datering, osäkerhet och skapade tillägg |
| Värld eller regel skrivs | develop-story/develop-rules håller källkommentarer i knowledge och skriver företeelsen direkt i speltexten |
| Leverans granskas | verify-output kontrollerar både spårbarhet i knowledge och referensfri speltext |
| Felet återkommer | run-methodology-retrospective undersöker instruktion och upptäckt, utan att automatiskt skapa nya generella regler |

## Besluts- och ändringshistorik

**Precisering vid granskningen av PR #18:** användaren vill hålla De Natura så regelfri som möjligt och lägga regelmekaniken i De Usu. Ändringshistorik och diskussioner om tidigare versioner hör till knowledge. Bokindelningen och den gemensamma presentationsinstruktionen förtydligas för att hindra att sådana avsnitt återkommer i speltexten. Detta dokumenterar användarens uttryckliga avgränsning; instruktionernas formulering lämnas för granskning i samma PR.

**Bokindelningen:** spelmaterialets tidigare kataloger för regler, värld och äventyr ersätts av nio bokkataloger. [Bokindelningen](referenser/bokindelning.md) styr innehållets hem och regionala varelsevarianter. Arbetsflödenas ansvar är fortsatt skilt från boktitlarna: regler hör till berättelsespåret, källor till knowledge och tekniska verktyg till engineering. Detta följer användarens bokbeställning; den konkreta processanpassningen är agentens genomförande och inte ett separat mänskligt godkännande.

| Datum/underlag | Status och innebörd |
| --- | --- |
| Ursprungligt uppdrag, dokumenterat i [projektdefinitionen](../knowledge/projekt.md) | Användarkrav: WoW som mall, separata domäner, pedagogiska regler och Topal för verktyg |
| Instruktionen inför [PR #2](https://github.com/matslil/fornvyr/pull/2) | Uttryckligt användarbeslut: forskning med referenser i knowledge, sanna företeelser utan sådana hänvisningar i speltexten |
| Återkoppling 2026-11-16 | Användaren konstaterar saknade skills och efterfrågar spårbar anpassning; kompletteringen fullföljer ursprungsuppdraget |
| Denna komplettering | Sju lokala skills, index och gemensam presentationsinstruktion. Uppdelningen och processförenklingarna är redovisade lokala implementeringsval; ändringen lämnas i en ny PR för granskning. |
| Följdfråga om arbetsformer.md | Den separata sammanfattningen tas bort i samma PR. Mandat samlas i AGENTS, leveransinstruktionen i handle-request och övriga arbetsflöden finns redan i respektive skill. |
| Precisering 2026-11-28 om år 1280 | Uttryckligt användarbeslut: historisk korrekthet prioriteras, rimlig extrapolering och skapade tillägg tillåts. Instruktionens formulering och innehållsjusteringarna lämnas i PR; beslutet tillskrivs användaren, inte agentens granskning. |
| Precisering 2026-11-29 om varelseböcker | Uttryckligt användarbeslut: världens varelser och äventyrsspecifika väsen ska hållas isär; Vadställets väktare hör lokalt till äventyret. Den tidigare bokindelningsinstruktionen tillät felaktigt ett sådant väsen i en varelsebok bara genom platsanknytning. Bokindelning, develop-story och verify-output förtydligas; formulering och flytt lämnas i PR för granskning. |

Vid nästa processändring: ange berörd instruktion, problem, ändring, underlag och status. Registrera uttryckligt accepterande med hänvisning till det faktiska beslutet när det ges; skriv inte en påhittad godkännare eller revision.

Kontroller och begränsningar för kompletteringen finns i [granskningsunderlaget](../knowledge/processgranskning.md).

Genomgången vid införandet av årtalsprincipen finns i [granskningen 2026-11-28](../knowledge/1280-genomgang.md).

**Spelbara släkten 2026-11-30:** användaren beställer en egen Scientia-bok, människors regionala skillnader, särskiljande artdrag, geografiskt namnbruk, separata artvarianter och könsbilder. Scientia Stirpium är agentens latinska titelförslag; serien får tio böcker. De uttryckligen bortvalda väsendena stannar som mötesvarelser i De Creaturis. Bokindelning och porträttmall har anpassats för detta uppdrag. Processformuleringarna är genomförandeförslag för mänsklig granskning, inte mänskligt godkända av agenten.

**Utseende i porträtten 2026-11-30:** på användarens uttryckliga korrigering ersätts Kön och gestalt med Typiskt utseende. Bildurvalet kan fortfarande ge ett par, men det motiveras inte med köns- eller fortplantningsförklaringar i speltexten. Porträttmall och bokindelning har anpassats; deras formuleringar är agentens genomförande av användarens instruktion.

**Landsböcker efter Index Verborum:** användaren beställer separata värld-, region- och landsböcker, skarpa gränser samt synkroniserade kartor. [Landsmallen](referenser/landsbeskrivning.md) och [kartunderhåll](referenser/kartunderhall.md) införs som gemensamma referenser från AGENTS, handle-request, develop-story och verify-output. Inget nytt programverktyg införs. GeoJSON, TSV, JSON och SVG är underhållna original/underlag som ändras tillsammans; tillfälliga bearbetningar i tmp är inte en installerad generator. Instruktionernas formulering är ett granskningsförslag och inte ett av agenten givet mänskligt godkännande.

**Lokala kartbilder 2026-12-01:** användaren tillåter uttryckligen separata bildytor som återanvänder världskartans fil och lager. Kartunderhållet kompletteras med SVG-vyer i `img`, gemensamma proportioner och beroenden, kontroll på skärm och vid utskrift samt regler för eventuella framtida exportbilder. Formuleringen är ett genomförandeförslag för granskning; inget nytt programverktyg införs.

**Bok-PDF:er efter PR #28:** användaren beställer separata PDF-utgåvor utan knowledge. Kartunderhållet kopplas till det nya PDF-byggets härledda exportbilder, deras kontrollsummor och granskning i PDF. Detta är en precisering av befintligt synkroniseringskrav, lämnad för mänsklig granskning; agenten registrerar inget eget mänskligt godkännande.

## Språkgranskning och bokrevision efter PR #30

Användaren beställer uttryckligen språk- och grammatikkontroll vid skapande av text, med konsekventa befintliga termer och namn. [Språkgranskningen](referenser/sprakgranskning.md) samlar steget; AGENTS, handle-request, develop-story, develop-rules och verify-output leder dit. En allmän prepositionsregel får inte ersätta kontext och etablerat språkbruk. Arbetsgången tillämpas även på rubriker, tabeller, kartetiketter och register.

Användaren slår samtidigt ihop De Natura och De Usu till Ars Magica. Bokindelning och skrivinstruktioner skiljer nu perspektiven mellan natur- och regelkapitel, i stället för mellan två böcker. Kartunderhållet kräver en riktningstydlig skalstock och PDF-kontrollen omfattar bok- och sidreferenser från samma byggda utgåva. Detta genomför uttryckliga krav; instruktionernas formulering lämnas för mänsklig granskning i PR och ges inte status som mänskligt godkänd av agenten.

## Religionsboken efter PR #31

Användaren beställer en egen religionsbok och föreslår Ars-serien. Bokindelningen och landsmallens hänvisning ändras därför från Scientia Religionum till **Ars Sacra**. Titeln och 45-kapitelsindelningen är agentens genomförandeförslag; det äldre traditionskapitlet bevaras och antalet böcker förblir tolv. Forskningsunderlag ligger fortsatt i knowledge och magiregler i Ars Magica. Inga nya arbetsflöden eller programverktyg införs. Ändringen lämnas för mänsklig granskning i PR och ges inte status som mänskligt godkänd av agenten.

## Ortsblad efter PR #35

Användaren beställer en gemensam ortsmall, kartor som motsvarar bilderna, vardagsliv, byggnadsplaner och personuppgifter. [Ortsmallen](referenser/ortsbeskrivning.md) kopplas från AGENTS, landsmallen och develop-story. Kartunderhållet skiljer nu schematiska lokala blad från världskartans geografiska projektion; båda använder samma SVG-original och publiceringskedja. Underlagets personfält redovisar även luckor. Formuleringarna är ett genomförandeförslag för mänsklig PR-granskning, inte ett självregistrerat mänskligt godkännande. Tillfälliga rit- och granskningsskript under tmp är inga nya programverktyg i projektet.
