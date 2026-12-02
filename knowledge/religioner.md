# Ars Sacra: religionskartläggning, källor och granskning

Datum: 2026-12-02. Basrevision: `d70e3f066645`, main efter merge av PR #31. Användaren beställer en egen religionsbok, föreslår Ars-serien och anger innehållet för varje religion: namnbruk, illustrerade guds- och väsensporträtt, skapelse, andra religioner, levnadsregler, rätt, riter, ämbeten och regional variation.

## Bokval och täckning

Efter merge av denna grundboks PR har samtliga religionskapitel fått en [spelbar fördjupning](religioner-spelbar-fordjupning.md). Det underlaget redovisar den nya basrevisionen, nya världsval, registerändringar och aktuella kontroller. Resultaten längre ned på denna sida avser grundleveransen.

**Ars Sacra — Mundors religioner** är agentens titelval, ungefär ”den heliga konsten”. Titeln följer användarens föreslagna serieplacering; det är ingen ny regel om att all religion är magi. Boken ersätter Scientia Religionum och bevarar dess kapitel `traditioner.md`. Serien har fortfarande tolv böcker. Det gamla omslaget bevaras i `knowledge/bokomslag/`; det nya har rätt titel. Bokhylla, innehållsförteckningar, saklänkar och Index Verborum följer flytten.

[Religionsförteckningen](../story/bocker/ars-sacra/religioner.md) har 45 alfabetiska kapitel och en andra ingång från atlasens samtliga 67 land- och regionposter. [Täckningsinventeringen](religioner-tackning.json) bevarar jämförelsen med atlasens religionsuppgifter. De tidigare 25 traditionsavsnitten och tre ytterligare områdena finns kvar som lokala fördjupningar.

Detta är en kartläggning av hela den befintliga Mundoratlasens religionsfält, med namngivna religioner och regionala traditionsfamiljer. Det är **inte** en uttömmande förteckning över varje historisk lokalkult, varje hinduisk gudom eller varje kristet helgon. Samlingskapitlen för exempelvis Afrikas skogsland och Amazonas beskriver flera självständiga lokala förbund; de inför inte en gemensam kontinentalkyrka. Gudaporträtten omfattar de gestalter som boken väljer att presentera närmare. Personer som bara nämns som en släkting eller historisk bakgrund får inte därmed ett fullständigt porträtt. Denna skillnad måste bevaras även när resultatet sammanfattas.

Avgränsningen är redaktionell: världen har fler lokala namn än atlasen kan räkna upp. Samlingsnamnen gör den befintliga världens täckning synlig utan att påstå att senare etnografiska uppteckningar ger en fullständig karta över 1280. Jainism, mandeism, drusiska och yezidiska sammanhang preciserar luckor i den tidigare grova inventeringen. Alkemi, runkunskap och andemagi är inte automatiskt egna religioner. Talande släkten har ingen obligatorisk artreligion.

## Källmetod och 1280

Det befintliga [kulturunderlaget](kulturunderlag.md), [landsunderlaget](landsbocker-och-norden.md) och [underlaget om mänskliga magiutövare](manskliga-magiutovare.md) har återanvänts. Det innebär läsning av repoets sammanställningar, inte en ny fullständig läsning av varje verk de hänvisar till. De behåller sina tidigare reservationer. Följande kompletteringar lästes eller söktes under detta arbete.

| Källa och faktisk åtkomst | Användning och begränsning |
| --- | --- |
| Metropolitan Museum, Vidya Dehejia, [Hinduism and Hindu Art](https://www.metmuseum.org/essays/hinduism-and-hindu-art), 2007; artikeltext läst | Gudomlig mångfald, mål, bildspråk och medeltida konstexempel. Stöder inte varje nytt personlighetsdrag eller varje lokal straffpåföljd. |
| Metropolitan Museum, Dehejia, [Buddhism and Buddhist Art](https://www.metmuseum.org/essays/buddhism-and-buddhist-art), 2007; artikeltext läst | Buddha, upplysning och bildgestalter. Regionala skolor sammanförs med befintligt kulturunderlag. |
| Metropolitan Museum, Birgitta Augustin, [Daoism and Daoist Art](https://www.metmuseum.org/essays/daoism-and-daoist-art), 2011; artikeltext läst | Laozi, de tre rena, kosmologi och gudomliga ämbeten. Artikeln behandlar också senare tid; inte alla senare bildformer dateras till 1280. |
| Stanford Encyclopedia of Philosophy, [Jaina Philosophy](https://plato.stanford.edu/entries/jaina-philosophy/), 2023; inledning och religionsöversikt lästa | Ingen skapargud, själ, karma och befrielse. Praktiska plikter och ordensliv ges som sammanfattning, inte som en enda oföränderlig lagbok. |
| Encyclopaedia Iranica, Kurt Rudolph, [Mandaeans II: The Mandaean Religion](https://www.iranicaonline.org/articles/mandaeans/mandaeans-ii-the-mandaean-religion/), 2008, uppdaterad 2016; artikelns inledning och huvuddrag lästa | Namn, levande vatten, dop och präster. Texternas tillkomst och exakt medeltida utbredning är osäkra; Mundors lokala scener är extrapolering. |
| Encyclopaedia Iranica, Christine Allison, [Yazidis I: General](https://www.iranicaonline.org/articles/yazidis/yazidis-i-general-1/), 2004, uppdaterad 2017; ursprungsavsnitt läst, vidare detaljer i sökutdrag | Förbindelsen med Adi, sammansatt tradition och missvisande djävulsdyrkaranklagelser. Dagens fulla ämbetssystem och trosform förs inte oförändrade tillbaka till 1280. Kapitlets förbund är en försiktig rekonstruktion av en utvecklingsfas. |
| Encyclopaedia Iranica, Samuel N. C. Lieu, [Chinese Turkestan VII: Manicheism](https://www.iranicaonline.org/articles/chinese-turkestan-vii/), 1991, uppdaterad 2013; historisk översikt läst | Spridning i Centralasien och Kina. Inte ett belägg för att varje oas har en aktiv församling exakt 1280. |
| Te Ara, [Traditional Māori religion: origins and organisation](https://teara.govt.nz/en/traditional-maori-religion-nga-karakia-a-te-maori/page-1); artikeltext läst | Rangi, Papa, Tāne, Tangaroa, släktskap och varierande traditioner. Senare dokumentation av levande tradition; inte samtidig dokumentation från Aotearoa 1280. |
| National Museum of Australia, [Jukurrpa](https://www.nma.gov.au/exhibitions/yiwarra-kuju-canning-stock-route/artworks/jukurrpa); presentation och förklaring lästa | Förfäders färder, land och lag samt kunskapens lokala ansvar. Söderlandets kapitel är en skapad bred framställning, inte återgivning av invigd lokal kunskap. |
| Store norske leksikon, [Samisk religion](https://snl.no/samisk_religion); översikt läst | Regional variation och senare källäge. Gudanamn och uppgifter förs tillbaka med uttrycklig osäkerhet i underlaget, inte som en pan-samisk trosbekännelse från 1280. |
| Canadian Museum of History, [Myths and Legends](https://www.historymuseum.ca/capedorsetprints/themes/myths.php); Sednaberättelsen läst | Havskvinnans förlust av fingrar och de marina djurens uppkomst. Moderna konstverk och senare nedtecknad tradition, använda för extrapolering. Inga museibilder kopieras. |
| Fordham, [Fourth Lateran Council, 1215](https://sourcebooks.fordham.edu/source/lat4-select.asp); inledande lärotext läst och kanon 21 kontrollerad i sökutdrag | Samtida jämförelse för treenighet och årlig bikt/påskkommunion i latinsk kristendom. Östliga kyrkor ges inte automatiskt samma kyrkorätt. |
| Himalayan Art Resources, [Tonpa Shenrab, item 200003](https://www.himalayanart.org/items/200003); katalogtext läst | Namn och bildattribut. Föremålet är från 1800-talet; det är bildhistorisk inspiration, inte ett bildbelägg från 1280. |
| Thanissaro Bhikkhu, [Buddhist Monastic Code: Pārājika](https://www.dhammatalks.org/vinaya/bmc/Section0010.html); inledande regelavsnitt läst | De fyra förverkande ordensbrotten. Modern kommentar till äldre regler; lekmän underställs inte automatiskt samma ordensdisciplin. |
| National Folk Museum of Korea, [Mudang](https://folkency.nfm.go.kr/en/topic/detail/2100), uppdaterad 2020; artikelns definition och huvuddrag lästa | Ritualspecialister och lokala skillnader. Nutida geografiska fördelningar görs inte till exakta gränser 1280. |

Ytterligare sökutdrag användes som orientering: Yale eHRAF om [Chimú](https://ehrafarchaeology.yale.edu/traditions/se75/summary) och [Igbo](https://ehrafworldcultures.yale.edu/cultures/ff26/summary), Stanford om [Konfucius](https://plato.stanford.edu/entries/Confucius/), Sefaria om [Maimonides och Guds okroppslighet](https://www.sefaria.org/Mishneh_Torah%2C_Foundations_of_the_Torah.1?with=all), Mets material om islams fem pelare och Ifes konst samt Iranicas artiklar om Ahura Mazda och mongolerna. Även universitetsbeskrivningar av drusisk tro, museitext om Madagaskar och forskning om baltiska heliga platser söktes. Dessa är **inte fullständigt lästa verk**. Särskilt eHRAF:s Chimúsida gav en laddningsvy vid öppning; sökutdragets upplysning om svaga direkta belägg får inte upphöjas till en detaljrik rekonstruktion av Chimús teologi.

Komplettering vid slutkontrollen: Ahti och Henrik fanns redan i det äldre namnregistret och får nu också egna porträtt. Helsingfors universitets [kommentar till Agricolas gudalista](https://vvks.it.helsinki.fi/tekstit/1500_1_agricola/3b/selitykset.html), inledningen och uppslaget Ahti lästa, stöder vattenmakten men gäller ett 1500-talsmaterial. Ahtis utseende och bemötande är gestaltning; återföringen till 1280 följer den redan etablerade Mundorfiguren. Konstuniversitetets [genomgång av Henriklegendens dramaturgi](https://disco.teak.fi/teatteri/pyha-henrik-naytelman-kuviteltua-dramaturgiaa/), texten läst, skiljer kyrklig legend från folkdikt och konstaterar avsaknaden av en känd formell helgonförklaring. Henriks levnad återges därför som berättad helgonhistoria, utan att precisera en säker korsfärd eller dödsdag.

## Kapitelvis användning och skapade delar

”Kulturunderlag” nedan avser repoets befintliga regionala sammanställning, inklusive dess dateringsproblem. Alla gudars konkreta bemötanden av rollpersoner, verksam andemakt och typiska svar på löften är Mundorgestaltning. Personlighet härleds ofta ur berättelser och bildattribut men är inte ett historiskt verifierat psykologiskt faktum.

| Kapitel eller grupp | Underlag och vad som tillkommer |
| --- | --- |
| Afrikanska skogs- och jordförbund | Atlasens skogsland och kulturunderlagets lucka. Försoning, råd, tillträde och lokala andeförbund är skapad sammanhållande miljö; ingen ny belagd afrikansk enhetsreligion. |
| Amazonas flod- och skogsförbund | Befintlig Amazonasöversikt; **Flodmodern** är en skapad lokal Mundorgestalt, inte ett påstående om en all-amazonisk gudinna. |
| Andinska huacakulter | Befintligt andinskt underlag. Lokala huacor och vattenansvar fördjupas; senare inkastat förs inte tillbaka till 1280. |
| Annwns och sídhöjdernas förbund | Befintliga keltiska motiv och väsensporträtt. Arawns hov och heliga avtal är verkliga i Mundor; ingen landsomfattande historisk druidkyrka påstås. |
| Baltisk tro | Befintliga baltiska källor, orienterande sökning om heliga platser. Perkunas och Saule; lokal ritualrätt och bemötande extrapoleras. Litauisk, lettisk och preussisk sed likställs inte. |
| Buddhism | Met, Vinaya och befintligt Asienunderlag. Regionala skolor, ordensdisciplin och bildgestalter; inga senare Gelug-institutioner förs in. |
| Bön | Befintligt Tibetunderlag och den sent daterade Shenrabbilden. Kultgestaltning och lokala påföljder extrapoleras; bön är inte alla Tibets äldre bruk. |
| Chimús månkult | Befintligt Andernaunderlag samt eHRAF:s sökutdrag. Månens kult är inspirationsgrund; hov-, vatten- och straffbeskrivningarna är rimliga skapade fördjupningar med betydande kunskapsluckor. |
| Daoism | Mets översikt och kulturunderlaget. Quanzhen och Zhengyi skiljs; den himmelska förvaltningens konkreta svar skapas för Mundor. |
| Drusisk tro | Orienterande universitetsmaterial om 1000-talets ursprung och lärans huvuddrag. Återhållsam framställning av invigd lära; praktiska lokala ordningar extrapoleras. |
| Finsk-karelsk tro | Kulturunderlagets senare uppteckningar. Ukko, Tapio, Mielikki och Ahti gestaltas; Kalevala behandlas inte som en enhetlig bok redan 1280. |
| Hinduism | Met och kulturunderlaget. Flera gudscentrerade vägar, familjer och avatarer; personligt bemötande och konkreta lokala försoningar skapas. Ingen gemensam prästlag för hela Sydasien. |
| Igbojordens förbund | Orienterande eHRAF-material om Ala och befintlig regional översikt. Namn och jordmakt extrapoleras från senare tradition, liksom de lokala rådens ingripanden. |
| Inuitisk tro | Museets Sednamotiv och kulturunderlaget. Havskvinnan och fångstens ansvar extrapoleras; namnen Sedna och Nuliajuk görs inte universella. |
| Islam | Kulturunderlag, orientering om fem pelare och rättstraditioner. Rättsskolor, beviskrav och domarmakt hålls skilda; formuleringarna är översiktliga och ingen specifik orts kompletta strafflag. |
| Jainism | Stanford och indiskt kulturunderlag. Tirthankaror är frigjorda lärare, inte skapargudar; ordensbrott skiljs från världslig rätt. |
| Judendom | Kulturunderlag och Maimonidesutdrag. Rabbanitiska och karaitiska bruk, halakha och församlingsdisciplin; ingen allmän medeltida rabbinsk dödsstraffsrätt påstås. |
| Kamidyrkan | Befintligt Japansunderlag. Medeltida förbindelser mellan kami och buddhism bevaras; ingen modern statsshinto. |
| Kinesiska hushålls- och ortskulter | Kulturunderlaget och daoismöversikten. Förfäders, släkters och lokala gudars olika ansvar, med skapade vardagsföljder. |
| Konfuciansk rit och himmelsvördnad | Kulturunderlag och Stanfordorientering. Ritual och moralisk ordning beskrivs utan att göra Konfucius till skapargud eller alla hushåll till en separat kyrka. |
| Koreanska andetraditioner | Kulturunderlag och National Folk Museum. Senare dokumenterade roller används med regional försiktighet; bergsanden gestaltas för Mundor. |
| Kristendom | Befintligt kyrko- och Nordenunderlag samt Laterantexten. Nordiska helgon återanvänder befintliga levnadsuppgifter; individuella personligheter och gensvar är gestaltning. Ingen reformation införs. |
| Madagaskars förfäderstro | Kulturunderlag, musei- och forskningsutdrag om förfäder och Zanahary. Senare tradition extrapoleras; inga fasta moderna stats- eller gravritssystem läggs över hela ön. |
| Mandeism | Iranica. Levande vatten, ljusvärld, präster och Johannes skiljs från kristet dop och kristen treenighet; lokal fördelning extrapoleras. |
| Mandes förfädersförbund | Befintligt Mandeunderlag. Yrkesgrupper, släktansvar och grannskap med islam fördjupas genom skapade avtal; en enda gudalista påstås inte. |
| Manikeism | Iranica och befintligt Centralasienunderlag. Ljus och mörker, Mani, utvalda och hörare. Enskilda oasförsamlingar är inte exakt lokaliserade historiska fynd. |
| Mayatro | Befintligt mayaunderlag. Chaak och Itzamna ur olika traditioner; levande lokala former och praktiska förpliktelser är syntes och extrapolering. |
| Mesoamerikanska höglandskulter | Kulturunderlagets postklassiska motiv. Quetzalcoatl; inget senare aztekiskt imperium eller dess fulla institutionsordning år 1280. |
| Mississippiska traditioner | Befintligt arkeologiskt underlag. Fågel- och underjordsmotiv är inspirationsgrund; deras röster, moral och lokala domar är skapade, inte uttolkad säker teologi ur föremålen. |
| Nordisk tro | Befintliga Edda- och Nordenreferenser. Gudasagor skiljs från faktisk kultutbredning 1280. Privat bistånd från Loke eller Hel är ett Mundorval, inte ett påstående om belagda medeltida kyrkor åt dem. |
| Nordvästkustens husförbund | Befintligt senare etnografiskt underlag. Korpens motiv och husens ansvar extrapoleras; husens rätt till särskilda berättelser kan inte köpas genom ett föremål. |
| Polynesisk tro | Te Ara och kulturunderlaget. Māori-namn anges med regional räckvidd; andra öars namn är inte mekaniskt identiska gudar. Förfädersporträttet är ett skapat exempel. |
| Pueblotraditioner | Befintligt arkeologiskt och senare traditionsunderlag. Regn-, förfäders- och byansvar gestaltas återhållsamt; inga hemliga ceremonier återges som gemensam allmän kunskap. |
| Samisk tro | SNL och kulturunderlagets huvudsakligen senare källor. Beaivi och Sarakka har olika regional räckvidd; inget gemensamt samiskt panteon eller rättssystem fastställs. |
| Slaviska plats- och förfäderskulter | Befintliga äldre gudanamn och senare folkloristiska motiv. År 1280 är många riken kristna; privat bruk och Mundors kvarvarande gudaförbindelser skiljs från offentliga statsreligioner. |
| Sydliga bergs- och gräslandsförbund | Atlasens breda sydamerikanska region, med svagt lokalt underlag. Bild, förfädersband och försoningsordningar är avsiktligt skapad fördjupning, inte en historiskt namngiven enhetsreligion. |
| Sydostasiatiska plats- och förfäderskulter | Befintligt regionalt underlag. Nat och phi är lokala ingångar; inga senare standardiserade listor görs till hela fastlandets lära. |
| Söderlandets förfäderstraditioner | National Museum of Australia och kulturunderlaget. Lokala skapelsefärder, land och ansvar extrapoleras; illustrationerna kopierar inga lokala heliga mönster. |
| Södra Afrikas förfäders- och regnförbund | Befintligt Mapungubwe-/Zimbabweunderlag och atlasens breda region. Givare, förfäder och regnansvar är gestaltad syntes, inte en utläst enhetlig teologi ur arkeologin. |
| Tengritro | Befintliga turkiska/mongoliska källor och Iranicaorientering. Himmel, jord och härskaranspråk hålls regionala; de olika andekunnigas roller sammanförs inte till ett gemensamt kyrkoämbete. |
| Yezidiska förbund kring Lalish | Iranica, med den uttryckliga dateringsreservationen ovan. Tawus Meleks framställning och förbundens vardag är delvis senare traditionsstoff återfört med rimlighetsbedömning. |
| Yorubiska orishakulter | Kulturunderlag, Mets Ife- och orakelmaterial i sökutdrag. Orishaer och Ifas roll har äldre rötter, men konkreta personligheter och 1280 års lokala straff är inte individuellt verifierade. |
| Zoroastrism | Kulturunderlag och Iranicaorientering. Ahura Mazda, Mithra och Anahita; eld är heligt fokus, inte en skapargud i sig. Regionala rättsföljder är översiktlig extrapolering. |
| Öhavets lokala förbund | Befintlig bred Oceanienöversikt. Förfädernas och revets väktare är skapade exempel inom skilda öars ordningar, inte universella mikronesiska eller melanesiska gudar. |
| Östafrikanska platsförbund | Atlasen och kulturunderlagets luckor. Jord-, regn- och boskapsförbund är skapade lokala miljöer med rimliga försörjningsvillkor; ingen enhetlig historisk östafrikansk religion. |

De lokala påföljderna — ersättning, försoning, förlust av uppdrag och tillträde — är i många kapitel **skapade sociala ordningar**. De får inte citeras som belagd 1200-talsrätt för motsvarande verkliga folk. Där en skriftlig rättstradition behandlas skiljs synd, ordensdisciplin, religiös dom och världslig straffmakt. Faktiska religiösa lagar återges översiktligt; detta är ingen juridisk handbok.

Mundors fasta metafysik kommer från användarens tidigare beslut: gudarnas verklighet, tillbedjans band, själens möjligheter och den skivformade världen. Religionernas skapelseförklaringar presenteras som deras läror. Boken ersätter inte dessa fasta premisser med 45 oförenliga objektiva världsförlopp och ger inga nya parallella spelregler för gudakraft.

## Bilder och AI-ursprung

99 porträtt och symboliska framställningar samt ett nytt omslag har skapats med det inbyggda bildverktyget. [Bildmanifestet](religioner-bildprompter.json) anger motiv, prompt, fil och försöksstatus. Ett första Mahaviraförsök gav ingen bild; en separat, klädd bystframställning användes i stället. Den misslyckade prompten bevaras som försök, inte som en ytterligare levererad illustration. Bilderna har konverterats till WebP; inga museibilder har kopierats.

Bildspråket är en gemensam skapad bokestetik. Det är inte en samling autentiska kultbilder från 1280. Där traditionen inte ger gudomen en kropp används ljus, plats eller annan symbolisk närvaro. En bild på en förfaderskrets visar ett exempel; den fastställer inte alla människors eller makters utseende. Durgabilden visar uttryckligen en av gudinnans former, inte samtidigt Parvati och Kali. Förfäders- och platsbilder återger inga anspråk på specifik invigd konst.

AI har skrivit de nya kapitlen, ingressen, förteckningen, detta underlag, alternativtexterna och registertilläggen samt utfört egenkontrollerna. Användaren har beställt ämne, bok och innehållspunkter men inte granskat eller godkänt varje påstående. Befintliga licens- och bidragsvillkor och projektnivåns erkännanden består.

## Granskning

Granskningen omfattar text, regional täckning, tidsmässig rimlighet, språk, register, bilder, HTML och PDF. [Registerinventeringen](religioner-register.json) är ett arbetsunderlag över de nya hänvisningarnas mål; Index Verborums Markdown-filer är fortsatt original. Temp-skript har bara använts för denna redaktionella ändring och levereras inte som programverktyg.

| Kontroll | Resultat och räckvidd |
| --- | --- |
| Täckning | **Pass:** 45 alfabetiska kapitel, med samtliga efterfrågade ämnesdelar, och en explicit koppling från var och en av atlasens 67 poster. Samtliga kapitel nås från denna landsförteckning. Samlingskapitlen har den avgränsning som anges ovan. |
| Tid och värld | **Pass som egen rimlighetsgranskning:** senare imperier och institutioner förs inte in som rådande 1280. Befintliga metafysiska premisser och äldre traditionskapitel bevaras. Svaga belägg, senare uppteckningar och skapad lokal rätt är separat redovisade; de är inte historiskt verifierade bara genom detta resultat. |
| Språk och innehåll | **Pass som egen genomläsning:** de 45 kapitlen har lästs i sin helhet och jämförts med innehållspunkterna. Bland annat rättades gudsnamnets bruk i judendomen, förklaringen av bodhisattva, uttrycket för vördnad för föräldrar och förfäder samt böjningen ”ett eller flera huvuden”. Ahti och Henrik kompletterades efter jämförelse med tidigare register. |
| Registerinnehåll | **Pass för inventeringen:** 386 hänvisningar till Ars Sacra för 384 uppslag. Rubriker, löptextens förklaringar och alternativa namn har jämförts med målstyckena. Böjningar av prästämbeten förenades med befintliga grundformer; hänvisningar för präst och rabbin flyttades från tidigare omnämnanden till ämbetesförklaringarna. Erik och Olav kopplades till befintliga helgonuppslag, utan att slå ihop andra personer med samma namn. |
| Äldre register och bokstavsordning | **Pass:** alla ursprungliga registermål finns kvar efter namnbytet. De 39 tidigare uppslagen klassade som religion, gud eller helgon har ingång i Ars Sacra. Ø sorteras med Ö, Đ med D och Þ med T; Å–Ä–Ö ligger sist. En felaktig tillfällig specialrubrik för Ø togs bort före leverans. |
| Bilder | **Pass som motiv- och filkontroll:** 99 bildfiler och omslaget öppnade och visuellt granskade, de första bilderna genom kontaktkartor och de sista separat. Alla 99 används i boken och alla bildhänvisningar har en fil. Alternativtexter skiljer symbolisk närvaro från kroppsliga porträtt. Ingen oberoende ikonografisk expertgranskning påstås. |
| Webbvisning | **Pass för stickproven:** bokhylla och Ars Sacras omslag på bred skärm, Odens porträtt och registertabell vid 390 pixels bredd. Bild, rubrik, löptext och länkar förblir läsbara. |
| Bildexport till PDF | **Pass:** 100 härledda JPEG-filer, inklusive omslaget, har samma bildmått som originalen. Originalen används fortsatt på webben. Exporten minskar filstorleken; den visuella PDF-kontrollen avser också de komprimerade bilderna. |
| HTML och länkar | **Pass:** `make docs` med varningar som fel. 275 byggda HTML-sidor, 91 641 lokala länkar och bildhänvisningar kontrollerade mot filer och ankare, utan fel. Sidorna innehåller 328 bildförekomster. |
| Samordnad PDF-utgåva | **Pass:** `make docs-pdf` bygger alla tolv böcker med tom diagnostik och stabila sidreferenser. Ars Sacra har 172 sidor och är 35 606 298 byte, cirka 34 MiB. Dess 48 innehållsposter är 45 religionskapitel samt inledning, förteckning och det bevarade traditionskapitlet. |
| PDF-innehåll och hänvisningar | **Pass:** kapitelordning och kapiteltext jämförda med webbversionen för alla tolv böcker. 4 231 tryckta sidreferenser kontrollerade mot sidkartan och PDF-filernas faktiska destinationer. Inga saknade interna mål, bilder, tomma innehållssidor eller textrutor utanför sidytan hittades. De sista registertilläggen saknades i ett mellanbygge; hela serien byggdes om och slutjämförelsen passerade. |
| PDF-layout | **Pass för visuella stickprov:** Ars Sacras omslag, innehållsförteckning samt kristna, nordiska och östafrikanska kapitel. Därutöver Ars Ludendis regeltext, Scientia Stirpiums tabell och sjöråporträtt, Scientia Sueciaes karta, ämbetestabell och myntbilder samt Index Verborums uppslag för Ahti och Ganesha. Bilder, sista tabellkolumner och upprepade tabellhuvuden är läsbara. |
| Ändringskontroll | **Pass:** `git diff --check`. Det äldre traditionskapitlets filinnehåll är identiskt med basrevisionen. Tillfälliga kontroller och byggfiler ligger utanför leveransen. |

Mänsklig religionshistorisk expertgranskning, regional traditionsgranskning och läsarprövning är **pending-human**. Egen genomläsning, motivkontroll och fungerande länkar ersätter inte dessa.
