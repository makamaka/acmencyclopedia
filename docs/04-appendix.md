# 付録

## YAPC::NA 2012でアップされたAcme::\*

　YAPC::NA 2012においてCPANに自作モジュールをアップしようという趣旨のトーク[^1]があり、その際に大量のAcme::\*モジュールがアップされた。ここに当時CPANにあがっていたもので2018年も残っているものを掲載する。なお、本来本書では名前がACME（全て大文字）のものは取り上げないのであるが、例外的に全て取り上げた。

> ACME::MBHall
>
> ACME::YAPC::NA::2012
>
> ACME::ltharris
>
> Acme::AbhiIsNot
>
> Acme::BOATES
>
> Acme::Dyoung
>
> Acme::IAMB
>
> Acme::JANEZHANG
>
> Acme::JJCARMAN
>
> Acme::KJAM
>
> Acme::MTINBERG
>
> Acme::RohlfsC
>
> Acme::WTF
>
> Acme::WallisdsFirstModule
>
> Acme::ctreptow
>
> Acme::dwcarder
>
> Acme::kevinz
>
> Acme::phillup
>
> Acme::stickpin

## 果てしなく続く習作モジュール

　習作モジュールとしてAcmeモジュールをつくることはよくあるようで、本編でも歴史的経緯からAcme::\*FooBar\*::Utilsという名前の場合は取り上げている。

　2014年後半から2015年にかけてAcme::MyFirstModule::\*HogeHoge\* が大量にアップロードされている。たぶん勉強会やカンファレンスで推奨されたのではないかと思う。以下に現時点でCPANに残っているものの一覧のみを掲載する。

　基本的に空のサブルーチンfunction1とfunction2がある雛形か、それすら完全にない雛形のどちらかである。唯一Acme::MyFirstModule::MALLENだけがPerl 5.20を使っているかどうか判定するpingというメソッドを提供している。

> Acme::MyFirstModule::APIERRE
>
> Acme::MyFirstModule::ASTPL
>
> Acme::MyFirstModule::AUSTIN
>
> Acme::MyFirstModule::BWAGNER
>
> Acme::MyFirstModule::CARNIL
>
> Acme::MyFirstModule::DPAKPERL
>
> Acme::MyFirstModule::DRPENGUIN
>
> Acme::MyFirstModule::DRZIGMAN
>
> Acme::MyFirstModule::HEEB
>
> Acme::MyFirstModule::JWKEENE
>
> Acme::MyFirstModule::MALLEN
>
> Acme::MyFirstModule::NANDO
>
> Acme::MyFirstModule::RAYMONDJM
>
> Acme::MyFirstModule::SADAMS
>
> Acme::MyFirstModule::Tracers
>
> Acme::MyFirstModule::WWILLIS
>
> Acme::MyFirstModule::ddeimeke

　諸般の事情により、2016年版ではAcme::MyFirtstModule::DPAKPERLとAcme::MyFirtstModule::SADAMSについては本編で取り上げている。

☞[習作としてのAcmeモジュール](01-chapter1.md#習作としてのacmeモジュール)

## とあるAcmeモジュールの削除について

　2012年7月、とあるAcmeモジュールに対して削除要請が出され、CPAN上から削除された。本書筆者は一連の過程で提起された問題を重要なものと認識し、ここにMichael G Schwernによる記事”How Not To Highlight Women In Perl”[^2]の和訳を掲載する（本人了解済み）。囲みの中の脚注は全て訳者による。

> 「間違ったPerlコミュニティの女性の目立たせかた」
>
> 要約：ジェンダーの匿名性は防御である。男性が優位なコミュニティにおいては、多くの女性は安全性を優先させる。機械的に解析可能な女性CPANモジュール作者のリストは、たとえそのリストに載っていなくとも、匿名性に対する脅威となる。
>
> さらに短く：ジェンダーを強調することは先進的であり、軽々しく行うべきではない。
>
> あるモジュールが最近CPANにアップロードされた。そのモジュールの目的は女性のCPANモジュール作者の長大なリストを提供することであった。そのモジュールの作者は良かれと思い、少なくとも「好奇心から」という以上の意図は無かったのだと私は思っている。また、そのモジュールに対し気持ち悪いという反応があったこと、モジュールに対する削除要請がなされたことに対して、作者は大変困惑していると思う。幸いなことに、要請されて彼は自発的にそのモジュールを削除した。だが不幸なことに、このコミュニティはジェンダーポリティックスに関して充分には精通していないため、この種のことは再び起こりうるであろう。そうならないためにも、ジェンダーポリティクスについて語る良い機会である。
>
> そう、私はそのモジュールについて慎重に言及しないようにしてきた。そのデータに注目を浴びさせないために、またモジュールの作者を一層悩ませないために。うん、コメント欄にそのモジュールへのリンクを張らないで頂きたい。そのモジュール自体が論点ではないのだし、静かに消えていくのがベストであろうから。そしてどうかコメントをつける皆さん、もしもあなたのコメントが「検閲」や「表現の自由」についての話になるなら、他所でやってほしい。Perlの別のモットー（「試してみよう」）を讃えよう。そうして他の人がこの種の記事が呼び寄せるいつもの騒音でかき消されることなく何かに取り組めるようにしよう。もしあなたがどうしても語らなければならないなら、自分のブログに書いた上でコメント欄にリンクをはってもらいたい。あなたの自重に感謝。
>
> CPANのジェンダー情報は公に入手可能かもしれないが、一方、それはそのデータを欲する個々の人間が苦労して作者の名前を一つひとつ目で追い、その人らのジェンダーを推測することを要求する。このことがそのデータで何かしようとする際の障壁をもたらす。この障壁は次に上げる両方の道を断ち切る。それは人々が気まぐれで良いことをするのを妨げる。それはまた気まぐれでひどいことをするのを妨げる。
>
> ジェンダー情報を容易に扱える形式にまとめることはこの障壁を取り除いてしまう。残念ながら極端に男性優位なコミュニティにおいて人々は、データの主要な利用方法は女性のCPANモジュール作者を追跡することだと考えるだろう。特にFacebookやFoursquareのストーカーアプリの例に続くものとして。これが実際に起きようが起きまいが、それは知覚と感情であり、女性とって真に危険である。どれほど善意があろうともこれは変わらない。わずかな人口統計データはその代価に見合わないのだ。
>
> もしその意図が女性のCPANモジュール作者の意識を高め、女性の参加をいっそう促すことにあったのなら、正反対の効果を持つだろう。ある者はそれを見て肩をすくめるだろう。しかしそれ以上に「ストーカーアプリ」とみなすだろう。実際のプロセスが自発的であるかどうかに関わらず、多くの者がジェンダーを無意識のうちに際立たせるものとみなすだろう。誤ってなされたことで、いっそうコミュニティ内部の問題が女性たちにもたらされる。つまり、彼女らをPerl使いとしてみなくなり、「オープンソースの女性」問題に晒されるか、あるいは付け込まれるかする女性とみるようになることで。オープンソースコミュニティ内の女性は皆、女性を代表することを期待され、コーディングするだけではいられない、という「ユニコーンの法則」[^3]も参照されたし。
>
> ジェンダーバランスが崩れていればいるほど、我々はジェンダーについて敏感でなければならない。これはそういうシチュエーションの一つなのである。女性の側に力や意思表示の権利が少なければ少ないほど、彼女らは付け込まれることに用心深くならざるをえない。最初に考えることは防御であり、そして匿名性は防御なのである。逆に言えば、バランスがとれている状況であったなら、受け入れ可能であっただろう。少なくともいきなり削除要請が出たり、一笑に付されたりはしないだろう。ジェンダーパワーの偏ったバランスを正すこと、そうすれば我々はみな緊張を解くことができる。
>
> 正しく女性を目立たせる方法がある。This Is What A Computer Scientist Looks Like[^4]が一つの例だ。自発的であり、権限は委ねられており、そしてストーカー連中にとって使い勝手の悪いものだ（これを挑戦と受け取らないでくれ）[^5]。これは友好的で、本人に権利が与えられており、そして安全であるというメッセージを作りあげている。この作業は、我々のほとんどが持っておらず、また想像できない視点を必要としている。しかし我々はジェンダーに対していかにして敏感になるかを学ぶことはできる。それは先進的なことであり、軽々しく取り組めることではない。しかし取り組むべきことである……ただし、それはCPANにモジュールをアップすることによってではない。
>
> もしあなたが男であるなら、そして上記のように考えているのならば、週末に独りでいつもやってることをやるのではなく、何人かを集めて、事前にそれについて語って欲しい。意見表明してみて、何人かの女性に見てもらって欲しい。一人の女性ではなく（「僕の彼女はこれでokといったよ」では意味が無い）、特に主流コミュニティ外の女性に。もっとも重要なことはプロジェクトに女性を巻き込み、力を発揮してもらうことだ。彼女らに大きな決定権を与えることになり、あなたはぶつぶつ不満を言いながら作業をすることになるかもしれないが。女性に力を発揮してもらうプロジェクトをなしたいなら、そのプロジェクト内で女性に権限を与えることでその助けとなろう。

## Acme作家のPAUSEIDと名前

※2022年12月 下旬のデータを基に作成しています。

- AANOAA (Hyungsuk Hong)
- ABERGMAN (Artur Bergman)
- ABHIISNOT (Abhishek Shende)
- ABIGAIL (Abigail)
- ACE (yuichi tsunoda)
- ADAMK (Adam Kennedy)
- AITAP (Ivan Krylov)
- AJGOUGH (Alex Gough)
- AKIHIRO (Kodai Takahashi)
- AKIYM (Takumi Akiyama)
- AKXLIX (azuma, kuniyuki)
- ALECH (Alexander Klink)
- ALEXDEAS (Alex Deas)
- ALEXEY (Alexey Morar)
- ALEXM (Alex Muntada)
- ALGERNON (Gergely Nagy)
- ALYX (Alexandria Marie Wolcott)
- ANARION (Anarion)
- ANATOFUZ (Takahiro SHIMIZU)
- ANDY (Andrew Shitov)
- ANDYA (Andy Armstrong)
- APHILIPP (Andre Philipp)
- APIERRE (Alden Pierre)
- AQUILINA (Michael Aquilina)
- ARGRATH (SHIRAKATA Kentaro)
- ARODLAND (Andrew Rodland)
- ARUHI (Ryota Miki)
- ASAVIGE (Andrew J. Savige)
- ASCOPE (Aaron Straup Cope)
- ASHLEY (Ashley Pond V)
- ASKSH (Ask Solem)
- ASTPL (Adrian Steinmann)
- ATHREEF (Ahmad Fatoum)
- AUDREYT (Audrey Tang)
- AUGGY (Augustina Ragwitz)
- AUSTIN (Austin Naremore)
- AUTRIJUS (Audrey Tang)
- AVENJ (Jon Portnoy (PAUSE Custodial Account))
- AXP (Alex Panayotopoulos)
- BARBIE (Barbie)
- BAYASHI (Dai Okabayashi)
- BBB (Rob Brown)
- BBYRD (Brendan Byrd)
- BEAST (Marcus Del Greco)
- BEATNIK (Hendrik Van Belleghem)
- BEDOSHI (Bedoshi)
- BENNIE (Phillip Pollard)
- BERIKV (Berik Visschers)
- BILLH (William Herrera)
- BINGOS (Chris Williams)
- BJOERN (Bjoern Hoehrmann)
- BKB (Ben Bullock)
- BLACKJ (Jeffrey Black)
- BLGL (Bo Lindbergh)
- BLOM (Menno Blom)
- BLUEFEET (Aran Clary Deltac)
- BOATES (Brian Oates)
- BOBTFISH (Tomas Doran)
- BOFTX (Jim Bacon)
- BOOK (Philippe Bruhat (BooK))
- BRACETA (Luis Azevedo)
- BRADH (Brad Haywood)
- BRICAS (Brian Cassidy)
- BRTASTIC (Bartosz Jarzyna)
- BULKDD (Daniel Dragan)
- BURAK (Burak Gursoy)
- BWAGNER (Bernhard Wagner)
- BWARDEN (Brett T. Warden)
- BYTEROCK (John Scoles)
- CANTALUPO (Paul Cantalupo)
- CARMARK (Lei Xue)
- CARNIL (Salvatore Bonaccorso)
- CARWASH (Marcus Smith)
- CATATSUY (KANEKO Tatsuya)
- CAVAC (Rene Schickbauer)
- CCM (Charles McGarvey)
- CFEDDE (Chris Fedde)
- CHIBA (Masahiro Chiba)
- CHOROBA (E. Choroba)
- CHROMATIC (chromatic)
- CHRWIN (Christian Winter)
- CLAIRVY (NAGAYA Shinichiro)
- CODEHEX (Kei Kamikawa)
- COG (Jose' Alves de Castro)
- CONTRA (Thibault Duponchelle)
- COSIMO (Cosimo Streppone)
- CREIN (Chris Reinhardt)
- CSSON (Erik Carlsson)
- CTREPTOW (Craig Treptow)
- CWEST (Casey West)
- CYGA (Alexander Soudakov)
- CYGX (Christoph Gaertner)
- DAGOLDEN (David Golden)
- DAMEO (Takashi Higashigata)
- DANKOGAI (Dan Kogai)
- DAVIDNICO (David Nicol)
- DAVIDO (David J. Oswald)
- DAVIDRW (David Westbrook)
- DBR (Daniel)
- DCANTRELL (David Cantrell)
- DCONWAY (Damian Conway)
- DDEIMEKE (Dirk Deimeke)
- DEFCON (Mitch McCracken)
- DGL (David Leadbeater)
- DHOSS (Devin Austin)
- DLAND (David Landgren)
- DMAKI (Daisuke Maki)
- DMUEY (Daniel Muey)
- DOHERTY (Mike Doherty)
- DOLMEN (Olivier Mengue)
- DOMM (Thomas Klausner)
- DPAKPERL (deepak selva sundar)
- DRAEGTUN (Barry Walsh)
- DRAKO (Felix Bytow)
- DROLSKY (Dave Rolsky)
- DRZIGMAN (Robert Stone)
- DVINCI (Daniel Vinciguerra)
- DWCARDER (Dale W. Carder)
- DYOUNG (Dan Young)
- ELBEHO (Laurent Boivin)
- ELLEDNERA (Raphael Jong Jun Jie)
- ELLIOTJS (Elliot Shank)
- ESUMMERS (Ed Summers)
- ETHER (Karen Etheridge)
- FAYLAND (Fayland Lin)
- FERREIRA (Adriano Ferreira)
- FIREXFLY (Joe Daniel)
- FOOLISH (f00li5h)
- FRACTAL (Doug Hoyte)
- FREW (Arthur Axel 'fREW' Schmidt)
- FWIE (Frank Wiegand)
- FXN (Xavier Noria)
- GARU (Breno G. de Oliveira)
- GENE (Gene Boggs)
- GEOFF (Geoffrey Young)
- GFUJI (Goro Fuji)
- GLASSER (David Glasser)
- GLITCHMR (Konrad Borowski)
- GMCCAR (Greg McCarroll (deceased))
- GORTAN (Philipp Gortan)
- GRAY (gray)
- GREP (Christian Brink)
- GROMMEL (Geoffrey Rommel)
- GRYLLIDA (Svetlana Tkachenko)
- GUGOD (Liu Kang Min)
- HAARG (Graham Knop)
- HADFL (Dominik Hassler)
- HAGGAI (Alan Haggai Alavi)
- HANENKAMP (Andrew Sterling Hanenkamp)
- HAOYAYOI (Soshi Tamura)
- HAYAJO (Hayato Imai)
- HERNAN (Hernan Lopes)
- HERVE (Herve Perdry)
- HEYPANO (Pano Papadatos)
- HIDEHIGO (Akihide Higo)
- HINRIK (Hinrik Orn Sigurdsson)
- HLUBENOW (Hauke Lubenow)
- HONDALLIC (Daisuke Kubota (HONDALLICA))
- HTOUG (Henrik Tougaard)
- IAMB (brad barden)
- IAMCAL (Cal Henderson)
- IAN (Ian Langworth)
- IANK (Ian Kilgore)
- IBB (Ian Brayshaw)
- ILMARI (Dagfinn Ilmari Mannsaker)
- IMACAT (Yi Ma Mao)
- INGY (Ingy dot Net)
- IRONCAMEL (Naveed Massjouni)
- ISHIGAKI (Kenichi Ishigaki)
- ITRIVIZKI (Ido Trivizki)
- JACOBY (Dave Jacoby)
- JAITKEN (James Aitken (PAUSE Custodial Account))
- JALDHAR (Jaldhar H. Vyas)
- JANEZHANG (Jane Zhang)
- JAPA (Vinicius Miasato)
- JBERGER (Joel Berger)
- JCAP (John Cappiello)
- JEEN (Jong-jin Lee)
- JESSE (Jesse Vincent)
- JFORGET (Jean Forget)
- JHI (Jarkko Hietaniemi)
- JJCARMAN (James Jeremiah Carman)
- JJORE (Joshua ben Jore)
- JKUTEJ (Jozef Kutej)
- JLAVALLEE (Jeff Lavallee)
- JLMARTIN (Jose Luis Martinez Torres)
- JMADLER (Jordan M. Adler)
- JMASLAK (Joelle Maslak)
- JMATES (Jeremy Mates)
- JMOLLY (Alexandr Saenko)
- JNAGRA (Jasvir Nagra)
- JOSHR (Josh Rabinowitz)
- JPIERCE (Jerrad Pierce)
- JQUELIN (Jerome Quelin)
- JROCKWAY (Jonathan Rockway)
- JSMITH (James G Smith)
- JWALT (Joerg Walter)
- JWHEELER (Justin Wheeler)
- JWKEENE (John Keener)
- KAARE (Kaare Rasmussen)
- KANE (Jos Boumans)
- KARASIK (Dmitry Karasik)
- KASEI (Marty Pauley)
- KAZUHO (Kazuho Oku)
- KAZUPH (Kazuhiro Homma)
- KCOWGILL (Kent Cowgill)
- KEEDI (Keedi Kim)
- KEICHNER (Klaus Eichner)
- KENTARO (Kentaro Kuribayashi)
- KENTNL (Kent Fredric)
- KEVINRICE (Kevin J. Rice)
- KEVINZ (E. Kevin Zembower)
- KIANMENG (Kian Meng, Ang)
- KITAK (Keisuke Kita)
- KJAM (Keith Jamieson)
- KJETIL (Kjetil Skotheim)
- KMX (kmx)
- KOJIMAGI (Koji Takiguchi)
- KYLE (Kyle Hasselbacher)
- LBROCARD (Leon Brocard)
- LEEJO (Lee Johnson)
- LIKK (Likkradyus von Josefgard S Winston)
- LKUNDRAK (Lubomir Rintel)
- LNATION (Robert Acock)
- LTP (Luke Poskitt)
- LUKEC (Luke Closs)
- MAHITO (Hogeist)
- MAKAMAKA (Makamaka Hannyaharamitu)
- MALLEN (Mark Allen)
- MALTEU (Malte Ubl)
- MANDOLION (Julio de Leon)
- MANGARU (Diogo Neves)
- MARKF (Mark Fowler)
- MASAKYST (MASAAKI SAITO)
- MAUKE (Lukas Mai)
- MCARTMELL (Mike Cartmell)
- MCMAHON (Joe McMahon)
- MDMONSEN (Matt Monsen)
- MDXI (Shawn Boyette)
- MGV (Marius Gavrilescu)
- MIKEGRB (Michael Greb)
- MIKIHOSHI (KAN Fushihara)
- MITHALDU (Christian Walde)
- MIYAGAWA (Tatsuhiko Miyagawa)
- MOB (Marty O'Brien)
- MONMON (Nobuo Kumagai)
- MONS (Mons Anderson)
- MOOLI (Peter Corlett)
- MORITZ (Moritz Lenz)
- MOZNION (Taiki Kawakami)
- MRDELAYER (Matt Galisa)
- MRUIZ (Miquel Ruiz Martin)
- MSCHILLI (Michael Schilli)
- MTINBERG (Mark Tinberg)
- MUTO (Nao Muto)
- MZIESCHA (mziescha)
- NAHCNUJ (Junichi Hayashi)
- NANDO (Fernando Flores)
- NAOYA (Naoya Ito)
- NATHANM (Nathan)
- NEBULOUS (John Lifsey)
- NEILB (Neil Bowers)
- NELHAGE (Nelson Elhage)
- NOTBENH (ben hengst)
- NOZZZZZ (Tetsunari Nozaki)
- NWCLARK (Nicholas Clark)
- OCEORA (eisaku ando)
- OKAWARI (okawara ayato)
- OSFAMERON (osfameron)
- OVID (Curtis 'Ovid' Poe)
- PACMAN (Tiago Peczenyj)
- PAPIX (Takayuki Fukumoto)
- PAWAPAWA (Kohei Yoshioka)
- PEDLAR (Madison Koenig)
- PERIGRIN (Chris Prather)
- PERLANCAR (perlancar)
- PERRETTDL (Daniel Perrett)
- PETEK (Pete Krawczyk)
- PHILLUP (Phillip W. Upton)
- PJACKLAM (Peter John Acklam)
- PJF (Paul Jamieson Fenwick)
- PLATO (David Green)
- PLICEASE (Graham Ollis)
- PODMASTER (D. H.)
- POLETTIX (Flavio Poletti)
- POZNICK (Nathan Poznick)
- RAKJIN (Rakjin Hwang)
- RAYMONDJM (Raymond Mannarelli)
- RBERJON (Robin Berjon)
- RBO (Robert Bohne)
- RBOW (Rich Bowen)
- RCAPUTO (Rocco Caputo)
- RCLAMP (Richard Clamp)
- RENEEB (Renee Baecker)
- RFOLEY (Richard Foley)
- RGARCIA (Rafael Garcia-Suarez)
- RHOELZ (Rob Hoelz)
- RJBS (Ricardo SIGNES)
- RJWETMORE (Robert Wetmore)
- RKRIMEN (Robert Krimen)
- RLZWART (Raoul Zwart)
- ROBD (Rob Duncan)
- ROHLFSC (Chris Rohlfs)
- ROKR (Robert Krimen)
- ROOT (Ruben Fonseca)
- ROSULEK (Mike Rosulek)
- RPRICE (Robert Price)
- RWILLIS (Ryan Willis)
- RYOCHIN (Ryo Okamoto)
- SADAMS (Stefan Adams)
- SAISA (Yuuki Tan-nai)
- SANKO (Sanko Robinson)
- SAPER (Sebastien Aperghis-Tramoni)
- SARGIE (Peter Sergeant)
- SASAKURE (Kei Shimada (sasakure_kei))
- SCHUBIGER (Steven Schubiger (stsc))
- SCHWIGON (Steffen Schwigon)
- SCOLINET (Sylvain 'Skarsnik' Colinet)
- SEANO (Sean O'Rourke)
- SETHS (Seth Surchin)
- SFINK (Steve A Fink)
- SGABRIEL (Gabriel Sharp)
- SHANTANU (Shantanu Bhadoria)
- SHARIFULN (Anatoly Sharifulin)
- SHELLING (J.W.Hsu)
- SHEVEK (Shevek)
- SHLOMIF (Shlomi Fish)
- SIFUKURT (Kurt Kincaid)
- SIMON (Simon Cozens)
- SIMONW (Simon Wistow)
- SIXEIGHT (Tomohiro Nishimura)
- SJN (Salve J. Nilsen)
- SKAJI (Shoichi Kaji)
- SKIM (Michal Josef Spacek)
- SLU (Soren Lund)
- SLUDIN (Stephen Ludin)
- SMUELLER (Steffen Mueller)
- SNOWHARE (Jerilyn Franz)
- SODASODA (Ilya Soda)
- SONGMU (Masayuki Matsuki)
- SPINODAL (Michael Wambeek)
- SPROINGIE (Chuck Adams)
- SPROUT (Father Chrysostomos)
- SQUEEK (Squeeks)
- SREZIC (Slaven Rezic)
- SROMANOV (Sergey Romanov)
- SSCAFFIDI (Steve Scaffidi)
- STEVIEO (Stephen Oberholtzer)
- STICKPIN (Benjamin McMahon)
- STRYTOAST (Stray Taoist)
- SWUECHO (Hao Wu)
- SYP (Stanislaw Pusep)
- TAINT (C Hutchinson)
- TATENO (Yuichi Tateno)
- TEDKAT (Ted Katseres)
- THECRAMPS (X Cramps)
- TMURRAY (Timm Murray)
- TOBYINK (Toby Inkster)
- TOKUHIROM (Tokuhiro Matsuno''\<xmp\>)
- TOMCHA (Tomokazu Mishima)
- TOMITA (Naoki Tomita)
- TOMOYAMA (Tomohiro Yamashita)
- TOMYHERO (Tomohiro Teranishi)
- TRACERS (Trac Taylor)
- TROTSKEY (Caleb Veenstra)
- TSTANLEY (Thomas Stanley)
- TSUCCHI (Takuya Tsuchida)
- TTOD (Todor Todorov)
- TWOGMON (Takaaki TSUJIMOTO)
- TYEMQ (Tye McQueen)
- UINTAHORN (Wei-Tse Hung)
- UNDERMINE (Patrick Mulvany)
- UREE (Oriol Soriano)
- URI (Uri Guttman)
- UTOPIA (Robert Durie)
- VPIT (Vincent Pit)
- VTI (Viacheslav Tykhanovskyi)
- WALLISDS (Dawn S. Wallis)
- WATERKIP (Wesley Schwengle)
- WERNERMP (Marc-Philip Werner)
- WHISKYSHU (Shunsuke Usuki)
- WOLDRICH (Magnus Woldrich)
- WOLFSAGE (Matthew Horsfall (alh))
- WOLLMERS (Helmut Wollmersdorfer)
- WOODRUFFW (William Woodruff)
- WORTHMINE (吉田勇気)
- WWILLIS (Will Willis)
- XERN (Yung-chung Lin)
- XIONG (Xiong Changnian)
- XSAWYERX (Sawyer X)
- YAPPO (Kazuhiro Osawa)
- YTURTLE (Satoshi Azuma)
- YUKINEA (Yuki Nakagawa)
- ZAKAME (Zak B. Elep)
- ZJT (Jesse Thompson)
- ZOFFIX (Zoffix Znet)
- ZRUSILLA (Elizabeth Cortell)

[^1]: http://act.yapcna.org/2012/talk/60

[^2]: http://blogs.perl.org/users/michael_g_schwern/2012/07/how-not-to-highlight-women-in-perl.html

[^3]: http://geekfeminism.wikia.com/wiki/Unicorn_Law

[^4]: http://www.flickr.com/groups/whatacomputerscientistlookslike/

[^5]: 女性のコンピューターサイエンティスト（CS）の写真のグループであるが、投稿の条件として、\* 自らをコンピューターサイエンティストと認識していること　\* 自らを女性として認識していること　\* このフォーラムに写真を投稿することにokしていること　をあげており、全ての条件を満たした場合のみアップするよう示されている。
