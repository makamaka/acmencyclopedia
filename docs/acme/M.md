# ２章　Acme大全：M

[← L](L.md) | [凡例・索引](../02-chapter2.md) | [N →](N.md)

## Acme::mA

**1337.1** ([DGL](https://metacpan.org/author/DGL))

> *コードをひっくり返す*

このモジュールを呼び出すとコードの文字列を1回転したようにひっくり返す。しかしプログラムは以前と同様に動作する。似たようなモジュールにAcme::emcAがあるが、そちらは文字単位で逆順にする。このモジュールは文字そのものをひっくり返す（というか、ひっくり返った文字を使う）。

``` perl
use utf8; use Acme::ǝmɔA; # ←本当はeとcの左右反転がある
# ↑筆者の環境ではここまでが限界。とても表示させることはできない
```

　現在ディストリビューション名こそAcme::mAとなっているが、実際に呼び出されるモジュールはAcme::\[U+01DD 小文字逆さまe\]m\[U+0254 円唇後舌半広母音\]Aという名前である。この原稿はSHIFT JISで書かれており、フォントの都合上残念ながら表示できない。ちなみにファイル名を表示させると「ﾇ拯ﾉ尿.pm」となる。色々残念な感じだ。

　さらにファイル内のパッケージの宣言は

``` perl
package Acme::ǝmɔA;
```

である。

　登場当初はディストリ名もAcme::\[U（以下略）であったが、search.cpan.orgでの画面表示等に様々な支障を来した上に、アンインストールできないなどの問題があり、やむなくディストリ名はAcme::3mxAに変わった。現在はAcme::mAで落ち着いている。しかし今でもsearch.cpanでこのディストリのドキュメントページを見ようとしても同じページに戻ってきてします。恐ろしい……

☞[Acme::mA](#acmema)☞[Acme::Bleach](B.md#acmebleach)　☞[Acme::emcA](E.md#acmeemca)　☞[Acme::Uenicoede](U.md#acmeuenicoede)

## Acme::Machi

**1.01** ([UINTAHORN](https://metacpan.org/author/UINTAHORN))

> *まち？*

　作者のメアド名がモジュール名になっているところから、習作モジュールと思われる。　……作者のメアド名がMachi Amayadoriで、これは日本の漫画『くまみこ』の主人公の名と同じであるが、モジュールとの関連性は不明。

　珍しく sum のみ提供するものではなく、オブジェクトを生成して名前をつけたり検索したりする機能を提供している。

## Acme::Madness

**1.00** ([URI](https://metacpan.org/author/URI))

> *何のために作ったのだろうか？*

　このモジュールを継承することで、ある種のmadnessを手に入れる。ちなみにこのモジュールが提供するmadnessはなにもしないメソッドである。

## Acme::MadokaMagica

**0.09** ([ANATOFUZ](https://metacpan.org/author/ANATOFUZ))

> *あたしってほんとバカ*

　日本のアニメ「魔法少女まどか☆マギカ」のキャラクター情報を取得できる。

``` perl
use Acme::MadokaMagica;
my ($kyoko,$sayaka)
 = Acme::MadokaMagica->members_of($Acme::MadokaMagica::KyoSaya);
say $sayaka->say;
```

　なお、原作でソウルジェムから100ｍ離れると肉体が動かなくなるのと同様、オブジェクトが生成された地点から100行離れるとメソッドが使用できなくなる（undefを返す）。

## Acme::Magic::Pony

**0.03** ([JLAVALLEE](https://metacpan.org/author/JLAVALLEE))

> *魔法の子馬が助けてくれる*

　インストールされていないモジュールをuseしたときに、CPAN::Shellを使って自動的にインストールしてくれる。CORE::GLOBAL::requireを書換えて機能を実現。Michael G Schwernの願いから生まれた。……んだと思われる。

## Acme::Magic8Ball

**1.3** ([SIMONW](https://metacpan.org/author/SIMONW))

> *実物は見たことありません*

　質問をするとマジック・エイト・ボール[^1]が答えてくれる。

``` perl
use Acme::Magic8Ball qw(ask);
my $reply = ask("『Acme大全』は売れるでしょうか？");
```

　　↓回答は以下の20通り。

> Yesの兆しあり　　Yes　　　よくわからないので、もう一度質問を　　　　疑いない
>
> 消息筋はNoと言っている　　　私のみたところYes　　　あなた次第　　　確実だ
>
> 集中してもういちど質問を　　　見通しは明るくない　　断然その通り　　はっきりと
>
> 今はあなたに教えないほうが良い　　　非常に疑わしい　　当てにするな　　　多分
>
> 今は予言できない　　　後でもう一度尋ねよ　　私の答えはNoだ　　見通しは明るい

　2019年に5年ぶりにバージョンアップして、答えをユーザーが設定できたり、同じ質問には常に同じ答えを返すオプション（:consistent）がついた。

``` perl
use Acme::Magic8Ball qw(ask :consistent);
ask("『Acme大全』は売れますか？", ‘凄く売れる’, ’よく売れる’);
```

## Acme::Magpie

**0.06** ([RCLAMP](https://metacpan.org/author/RCLAMP))

> *カササギは光りものが好き*

　useするとカササギがシンボルテーブルを回って、光り輝くメソッドを%Acme::Magpie::Nestに集める。採られたメソッドはシンボルテーブルから削除される。光りものかどうかはshiny関数を上書きすることで自由に設定できる。

## Acme::Mahjong::Rule::CC

**0.22** ([TROTSKEY](https://metacpan.org/author/TROTSKEY))

> *クラシックな中国の麻雀の点数計算*

　中国版麻雀の点数計算。Acme::Mahjongというディストリビューションに同梱しているAcme::Mahjong::Rule::JPを参照（インターフェース互換なし）とある。しかし残念ながら現在Acme::MahjongはCPAN上から削除されている。

## Acme::MakeMoneyAtHome

**1.004001** ([AVENJ](https://metacpan.org/author/AVENJ))

> *AcmeモジュールCPANにアップして＄17047げっと*

　「誰それが如何にして先月ほんのわずかな時間で大金を稼いだ」かを、あなたに教えてくれるmake_money_at_homeを提供する。割とひどい文章がランダムに生成されるだけだ。

``` perl
$ perl -MAcme::MakeMoneyAtHome -E'say make_money_at_home()'
My great grandmother's dishwasher's great grandmother makes $93 an hour on the computer.
She has been without work for 9 months but last month her pay was $17939 from just IRCing a few hours per day.
# 私の偉大な祖母の皿洗いの祖母はパソコンを使って1時間に93ドル稼ぐ。
# 彼女は9ヶ月働いていなかったが、先月、1日数時間IRCをやっただけで
# 17939ドル稼いだ。
```

## Acme::Mandolion::Utils

**0.01** ([MANDOLION](https://metacpan.org/author/MANDOLION))

> *習作モジュール*

　ドキュメントには`my $foo = Acme::Mandolion::Utils->new();`と書いてあるが自動生成の雛形そのままだ。実際には与えられた引数の総和を返すsumが提供されるだけである。☞[習作モジュールとしてのAcme](../01-chapter1.md#習作としてのacmeモジュール)

## Acme::ManekiNeko

**0.03** ([GMCCAR](https://metacpan.org/author/GMCCAR))

> *ドキュメントに招き猫の伝説あり*

``` perl
             db         db
            dpqb       dp8b
            8b qb_____dp_88
            88/ .        `p
            q'.            \
           .'.  .-.    ,-.  `--.
           |.  / 0 \  / 0 \ |   \
           |.  `.__   ___.' | \\/
           |.       "       | (
            \.    `-'-'    ,' |
           _/`------------'. .|
          /.  \\::(::[];)||.. \
         /.  ' \.`:;;;;'''/`. .|
        |.   |/ `;--._.__/  |..|
        |.  _/_,'''',,`.    `:.'
        |.     ` / ,  ',`.   |/
         \.   -'/\/     ',\  |\
          /\__-' /\ /     ,. |.\
         /. .|  '  /-.    ,: |..\
        :.  .|    /| | ,  ,||. ..:
        |.  .`     | '//` ,:|.  .|
        |..  .\      //\/ ,|.  ..|
         \.   .\     <./  ,'. ../
          \_ ,..`.__    _,..,._/
            `\|||/  `--'\|||/'
```

　\$Acme::ManekiNeko:: MANEKINEKOに猫のascii artが入ってる。

　2003年あたりで作者はこのモジュールをCPANから削除。その後このモジュールを愛する人たちがいることを知るも、作者はコードを紛失していた。しかしBackPANのおかげで再度CPANにアップできた、とドキュメントにある[^2]。

## Acme::Markdown::Embarrassing

**3.2** ([CONTRA](https://metacpan.org/author/CONTRA))

> *metacpan で markdown 形式を表示*

　特に何かをするモジュールではなく、POD の一部が markdown 形式で書かれていて、 metacpan でどうなるか分かる。 データは source ディレクトリ下に生成されており、 SEE ALSO にリンクが貼られているので、どのように表示されるか実際に見ることができる。なぜか ☞[Acme::MarkdownTest](#acmemarkdowntest) のドキュメントも用意されている。

## Acme::MarkdownTest

**0.02** ([NEILB](https://metacpan.org/author/NEILB))

> *markdown のテスト*

　特に何かをするモジュールではなく、単にPOD の一部が markdown 形式で書かれている。こちらは ☞[Acme::Markdown::Embarrassing](#acmemarkdownembarrassing) と違って metacpan 上で変換されていない。しかし Acme::Markdown::Embarrassing の source 内には このモジュールと同じドキュメントが入っていて、そちらはちゃんと表示されるている。

## Acme::Marvel::CinematicUniverse::Characters

**0.002** ([TOBYINK](https://metacpan.org/author/TOBYINK))

> *インスタンスデータのサンプル*

　いかにしてCPAN上でオブジェクトのインスタンスを配布するかのサンプル。

データとしてマーベル・シネマティック・ユニバースのキャラを利用している。

## Acme::Math::Google

**0.02** ([DANKOGAI](https://metacpan.org/author/DANKOGAI))

> *Googleで計算*

　Perlの代わりにGoogleに計算してもらう[^3]。

``` perl
my $amg = Acme::Math::Google->new;
print $amg->calc('e**(i*pi)'); # 答えは-1
```

## Acme::Math::Josan

**0.01** ([MUTO](https://metacpan.org/author/MUTO))

> *除算？　乗算？*

　2つの数値をとって`josan` する。ところでこの読みは除算か乗算なのか？

というわけで、50%の確率で割り算か掛け算になる。

``` perl
use Acme::Math::Josan;
my $ret = josan(10, 5); # 2 or 50
```

## Acme::Math::PerfectChristmasTree

**0.02** ([MOZNION](https://metacpan.org/author/MOZNION))

> *完璧なクリスマスツリー*

　木の長さ（cm）を与えるだけで完璧なクリスマスツリーをつくるために必要な飾りつけを計算してくれる、まことに素晴らしいモジュール。

``` perl
use Data::Dumper;
use Acme::Math::PerfectChristmasTree
                       'calc_perfect_christmas_tree';

my %perfect_tree = calc_perfect_christmas_tree(200);
print Dumper(\%perfect_tree);
# $VAR1 = {
#           'star_or_fairy_height' => '20',
#           'tinsel_length' => '1021.01761241668',
#           'number_of_baubles' => 41,
#           'lights_length' => '628.318530717959'
#         };
```

Sheffield大学の数学クラブが発明した数式を利用している[^4]。

## Acme::MathProfessor::RandomPrime

**2009121001** ([ABIGAIL](https://metacpan.org/author/ABIGAIL))

> *数学の教授が例に使う素数*

　数学の教授は、しばしば何かの例でランダムな素数をとりあげることがある。このモジュールは典型的な数学教授が素数を取り上げる際のアルゴリズムをシミュレートする。これであなたも数学の先生だ。

``` perl
use Acme::MathProfessor::RandomPrime;
print random_prime();
```

　具体的には3:1の割合で17か23を返す。

## Acme::Math::XS

**0.000020** ([INGY](https://metacpan.org/author/INGY))

> *様々な方法でXSモジュールをアップする*

　add足し算とsubtract引き算を提供するXSモジュール。Inline::Module、Inline、Inline::CとInline::CPPでどのように書くのかを説明するためのサンプル。このモジュールは純粋なXSモジュールの例であり、ExtUtils::MakeMakerでパッケージングされている。

　なので他にも同名のサンプルモジュールがあり、それらのディストリビューションにはAlt::という名前空間が付けられている。

> Alt::Acme::Math::XS::EUMM
>
> Inline::Module (Inline::Cを使っている) バージョン。ExtUtils::MakeMakerでパッケージング。
>
> Alt::Acme::Math::XS::ModuleBuild
>
> Inline::Moduleバージョン。Module::BuildとModule::Build::InlineModuleでパッケージング。
>
> Alt::Acme::Math::XS::ModuleInstall
>
> Inline::Moduleバージョン。Module::Installでパッケージング。
>
> Alt::Acme::Math::XS::ZillaDist
>
> Inline::Moduleバージョン。Zilla::Distでパッケージング
>
> Alt::Acme::Math::XS::DistZilla
>
> Inline::Moduleバージョン。Dist::ZillaとDist::Zilla::Plugin::InlineModuleでパッケージング。現在CPAN上に存在しない。
>
> Alt::Acme::Math::XS::CPP
>
> Inline::Module (Inline::CPPを使っている)バージョン。ExtUtils::MakeMakerでパッケージング。

☞[Alt::Acme::Math::XS::EUMM](others.md#altacmemathxseumm)

☞[Alt::Acme::Math::XS::ModuleBuild](others.md#altacmemathxsmodulebuild)

☞[Alt::Acme::Math::XS::ModuleInstall](others.md#altacmemathxsmoduleinstall)

☞[Alt::Acme::Math::XS::ZillaDist](others.md#altacmemathxszilladist)

☞[Alt::Acme::Math::XS::CPP](others.md#altacmemathxscpp)

## Acme::Math::XS::LeanDist

**0.100** ([FRACTAL](https://metacpan.org/author/FRACTAL))

> *様々な方法でXSモジュールをアップする*

　Acme::Math::XSに倣って、Inline::Module::LeanDistを利用して作られたXSモジュール。add足し算とsubtract引き算を提供する。☞[Acme::Math::XS](#acmemathxs)

## Acme::Matt::Daemon

**0.01** ([RKRIMEN](https://metacpan.org/author/RKRIMEN))

> *マット・デーモン*

　起動すると15～60分毎にsyslogに’MATT DAEMON’と出力するデーモン。Matt Damon（マット・デイモン）はアメリカの俳優。

## Acme::Meow

**0.01** ([FOOLISH](https://metacpan.org/author/FOOLISH))

> *子猫が飼えるよ*

　猫が飼える。残念ながら今のところ出来ることはほとんどない。

``` perl
my $kitty = Acme::Meow->new();
$kitty->pet();
$kitty->feed();
```

## Acme::Meta

**0.02** ([NWCLARK](https://metacpan.org/author/NWCLARK))

> *Meta::の強化*

　Metaモジュールの強化とある。現状、CPANにMetaパッケージはないようにみえる。

## Acme::MetaSyntactic

**1.015** ([BOOK](https://metacpan.org/author/BOOK))

> *変数の名前を考えなくてもすむようにする*

　ソースコードのサンプルを書くときにfoo、bar[^5]など、変数の名前を考えるのは大変面倒なことだ。このモジュールは、その手間を省くために自動的に変数名を提供してくれる。テーマ別に様々なデータがある。ロケール対応や、サブカテゴリ、リモートからデータをとってきたりもできる。

``` perl
use Acme::MetaSyntactic;
# テーマ「色」
my $meta = Acme::MetaSyntactic->new( ‘colors’ );
my @names = $meta->name(3); # 3つ取り出す
```

　テーマは、独自に作成できる。バージョン0.99まで大量のテーマが同梱されていたが、1.00からはAcme::MetaSyntactic::Themesに移り、このディストリに同梱されているテーマはfoo（英仏蘭のfooなど RFC 3092から）、contributors（このモジュールの貢献者）とany（利用可能なテーマからランダムに）である。　☞[Acme::MetaSyntactic::Themes](#acmemetasyntacticthemes)

　ユーティリティとしてmeta, metafyが同梱されている。コマンドラインから-Mオプションで簡単に呼び出せるようにetaというダミーモジュールもある。

``` perl
$ meta –ws yapc 4
London Buffalo Amsterdam Tokyo

$ perl -Meta –E’say metaname’
```

　また、CPAN上の全てのAcme::MetaSyntactic系モジュールをインストールするBundle::MetaSyntacticも存在する。

## Acme::MetaSyntactic::boboiboy

**0.001** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *ボボイボーイのテーマ*

　マレーシアのアニメ。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::buzzwords

**1.00** ([JQUELIN](https://metacpan.org/author/JQUELIN))

> *とんがってる上司[^6]のバズワードのテーマ*

　Acme::MetaSyntactic用テーマ。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::chinese_zodiac

**0.002** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *干支のテーマ*

　干支（十干と十二支の組み合わせ）が得られる。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::christmas

**0.003** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *クリスマスのテーマ*

　Acme::MetaSyntactic用テーマ。サンタクロース（santa）、エルフ（elf）、雪だるま（snowman）、トナカイ（reindeer）のカテゴリがある。

```
% meta christmas 2
santa
frosty
```

　なお、ドキュメントの例では rudolph が出てくるが、リストに入っているのは rudolf なので、この例のとおりにはならない。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::countries

**0.002** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *一語の英単語の国のテーマ*

　Acme::MetaSyntactic用テーマ。一見すると世界の国々の名前が得られそうだが、内部ではWordList::EN::CountryNames::SingleWordという英語一単語の国名リストを利用しているため注意が必要。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::cpanauthors

**1.001** ([BOOK](https://metacpan.org/author/BOOK))

> *CPAN Authorのテーマ*

　Acme::MetaSyntactic用テーマ。CPANモジュールの作者名（PUASE ID）を返す。また、Acme::CPANAuthors::以下のモジュール名（小文字）をカテゴリーに使える。

☞[Acme::MetaSyntactic](#acmemetasyntactic)　☞[Acme::CPANAuthors](C.md#acmecpanauthors)

## Acme::MetaSyntactic::daleks

**1.05** ([SAPER](https://metacpan.org/author/SAPER))

> *Dalek[^7]のテーマ*

　Acme::MetaSyntactic用テーマ。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::dangdut

**0.002** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *インドネシアのポピュラーシンガーのテーマ*

　Acme::MetaSyntactic用テーマ。ダンドゥットとはインドネシアの現代歌謡のこと。歌手の名前が得られる。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::display_resolution

**0.003** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *画面解像度の名前のテーマ*

　Acme::MetaSyntactic用テーマ。Display::Resolutionから、fhd、qhd、wxgaのような画面解像度の名前を取り出して、小文字にして返す。英字で始まり、英数字だけでできた名前に限られる。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::dune

**0.02** ([MCARTMELL](https://metacpan.org/author/MCARTMELL))

> *『デューン/砂の惑星』[^8]のテーマ*

　Acme::MetaSyntactic用のテーマ。ドキュメントにはいくつかのカテゴリーが用意されているとあるが、本当にたくさんある。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::errno

**1.003** ([BOOK](https://metacpan.org/author/BOOK))

> *errno.hのエラー*

　Acme::MetaSyntactic用テーマ。標準モジュールErrnoを利用してerror.hにあるエラーを返す。PerlとPOSIXにカテゴリが分かれる。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::frasier

**0.002** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *そりゃないぜ!?フレイジャーのテーマ*

　Acme::MetaSyntactic用テーマ。Frasier（『そりゃないぜ!?フレイジャー』）はアメリカで1993～2004年に放映されたsitcom（シチュエーションコメディ）。登場人物の名前を得られる。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::gavan

**0.001** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *宇宙刑事ギャバンのテーマ*

　日本の特撮番組であるが、フィリピン、 マレーシアやインドネシアでも放映されていた。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::id_beverages

**0.001** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *インドネシアの飲み物のテーマ*

　Acme::MetaSyntactic用テーマ。表題の通り。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::id_dishes

**0.002** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *インドネシアの料理のテーマ*

　Acme::MetaSyntactic用テーマ。表題の通り。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::id_names

**0.002** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *インドネシアで多いファーストネームのテーマ*

　Acme::MetaSyntactic用テーマ。表題の通り。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::legobatman

**0.04** ([BINGOS](https://metacpan.org/author/BINGOS))

> *レゴ・バットマンのテーマ*

　Acme::MetaSyntactic用テーマ。テレビゲーム「レゴ・バットマン」及び「「レゴ・バットマン２」の登場人物。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::legocityundercover

**0.02** ([BINGOS](https://metacpan.org/author/BINGOS))

> *レゴシティ　アンダーカバーのテーマ*

　Acme::MetaSyntactic用テーマ。テレビゲーム「レゴシティ アンダーカバー」の登場人物。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::legodcsupervillains

**0.02** ([BINGOS](https://metacpan.org/author/BINGOS))

> *レゴ・DCスーパーヴィランズのテーマ*

　Acme::MetaSyntactic用テーマ。テレビゲーム「LEGO DC Super-Villains」の登場人物。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::legoharrypotter

**0.02** ([BINGOS](https://metacpan.org/author/BINGOS))

> *レゴ・ハリーポッターのテーマ*

　Acme::MetaSyntactic用テーマ。テレビゲーム「LEGO Harry Potter: Years 1-4」と「LEGO Harry Potter: Years 5-7」の登場人物。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::legotheincredibles

**0.02** ([BINGOS](https://metacpan.org/author/BINGOS))

> *レゴ・インクレディブルのテーマ*

　Acme::MetaSyntactic用テーマ。テレビゲーム「Lego The Incredibles」の登場人物。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::legoindianajones

**0.02** ([BINGOS](https://metacpan.org/author/BINGOS))

> *レゴ・インディ・ジョーンズのテーマ*

　Acme::MetaSyntactic用テーマ。テレビゲーム「LEGO Indiana Jones」と「LEGO Indiana Jones 2」の登場人物。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::legojurassicworld

**0.04** ([BINGOS](https://metacpan.org/author/BINGOS))

> *レゴ・ジュラシック・ワールドのテーマ*

　Acme::MetaSyntactic用テーマ。テレビゲーム「LEGO Jurassic World」の登場人物と恐竜。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::legolotr

**0.02** ([BINGOS](https://metacpan.org/author/BINGOS))

> *レゴ・ロード・オブ・ザリングのテーマ*

　Acme::MetaSyntactic用テーマ。テレビゲーム「LEGO Lord of the Rings」の登場人物。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::legomarvelsavengers

**0.02** ([BINGOS](https://metacpan.org/author/BINGOS))

> *レゴ・マーベル アベンジャーズのテーマ*

　Acme::MetaSyntactic用テーマ。テレビゲーム「レゴ・マーベル アベンジャーズ」の登場人物。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::legomarvelsuperheroes

**0.04** ([BINGOS](https://metacpan.org/author/BINGOS))

> *レゴ・マーベル スーパーヒーローズのテーマ*

　Acme::MetaSyntactic用テーマ。テレビゲーム「レゴ・マーベル スーパーヒーローズ」の登場人物。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::legomovievideogame

**0.02** ([BINGOS](https://metacpan.org/author/BINGOS))

> *レゴ・ムービー ザ・ゲームのテーマ*

　Acme::MetaSyntactic用テーマ。テレビゲーム「LEGO ムービー ザ・ゲーム」の登場人物。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::legopiratesofthecaribbean

**0.02** ([BINGOS](https://metacpan.org/author/BINGOS))

> *レゴ・パイレーツ・オブ・カリビアンのテーマ*

　Acme::MetaSyntactic用テーマ。テレビゲーム「LEGO Pirates of the Caribbean」の登場人物。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::legostarwarstheforceawakens

**0.02** ([BINGOS](https://metacpan.org/author/BINGOS))

> *レゴ・スター・ウォーズ／フォースの覚醒のテーマ*

　Acme::MetaSyntactic用テーマ。テレビゲーム「LEGO Star Wars The Force Awakens」の登場人物。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::legothehobbit

**0.02** ([BINGOS](https://metacpan.org/author/BINGOS))

> *レゴ・ザ・ホビットのテーマ*

　Acme::MetaSyntactic用テーマ。テレビゲーム「レゴ・ザ・ホビット」の登場人物。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::legoworlds

**0.02** ([BINGOS](https://metacpan.org/author/BINGOS))

> *レゴ ワールドのテーマ*

　Acme::MetaSyntactic用テーマ。テレビゲーム「LEGO Worlds」の登場人物。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::metal_heroes

**0.001** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *メタルヒーローシリーズのテーマ*

　日本の東映製作の「主人公がおおむね光沢のある金属質のボディを持った連続する作品群」[^9]のテーマ。フィリピン、マレーシア、インドネシアなどでも放映された。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::mlpfim

**0.0.2** ([SHLOMIF](https://metacpan.org/author/SHLOMIF))

> *マイリトルポニー トモダチは魔法のテーマ*

　Acme::MetaSyntactic用テーマ。アニメ『マイリトルポニー～トモダチは魔法～』の登場キャラクター名。mlpfimは”My Little Pony - Friendship is Magic”の略だ。

　☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::morning_musume

**1.002** ([ELBEHO](https://metacpan.org/author/ELBEHO))

> *モーニング娘。のテーマ*

　Acme::MetaSyntactic用テーマ。現役と卒業生を選べる。デフォルトは現役。

データはAcme::MorningMusumeを利用。2013年5月27日時点の最新情報に対応している。　☞[Acme::MetaSyntactic](#acmemetasyntactic)　☞[Acme::MorningMusume](#acmemorningmusume)

## Acme::MetaSyntactic::nethack

**1.000001** ([ELLIOTJS](https://metacpan.org/author/ELLIOTJS))

> *Nethack[^10]の登場キャラクター、メッセージのテーマ*

　Acme::MetaSyntactic用テーマ。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::ozark

**0.001** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *オザークへようこそのテーマ*

　Netflix作成のアメリカ合衆国のドラマ『オザークへようこそ』のテーマ。

☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::seinfeld

**0.002** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *となりのサインフェルドのテーマ*

　Acme::MetaSyntactic用テーマ。Seinfeld（となりのサインフェルド）の登場人物名を返す。Seinfeldは1989年から1998年まで放映されたアメリカのシチュエーションコメディ。　☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::soviet

**0.06** ([JFORGET](https://metacpan.org/author/JFORGET))

> *NATOによるソ連の兵器等のコードネームのテーマ*

　Acme::MetaSyntactic用テーマ。数年に一度、ソ連にまつわる何らかの記念日（例えばミグ25の日本亡命などもある）とともにバージョンアップされる。　☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::Themes

**1.050** ([BOOK](https://metacpan.org/author/BOOK))

> *Acme::MetaSyntactic用テーマ集*

　Acme::MetaSyntactic用テーマ。☞[Acme::MetaSyntactic](#acmemetasyntactic)　以下、少々長いが、このディストリビューションに同梱しているテーマを列挙する。

abba（スウェーデンのミュージシャングループABBA）

afke（オランダの児童書"Afke's tiental"のキャラクター）

alice（『鏡の国のアリス』『不思議の国のアリス』のキャラクター）

alphabet（ロケールごとのABC。jaならa i u...）

amber（ゼラズニィの真世界シリーズ（小説）から関連する名前等）

antlers（鹿類）

asterix（フランスの漫画「アステリックス」のキャラクター）

barbapapa（バーバパパ（絵本））

barbarella（ジャン・クロード・フォレストのSF、バーバレラから）

batman（バットマンの戦闘時の効果音（アメリカのコミック））

ben_and_jerry（アイスクリーム「ベン＆ジェリーズ」のフレーバー）

bible（キングジェームズ版聖書）

booze（酒類）

bottles（ワイン、シャンパンのボトルのサイズ）

browser（webブラウザ）

buffy（「バフィー 恋する十字架」（TVドラマ）の登場人物から）

calvin（アメリカの新聞連載漫画『カルビンとホッブス』の登場人物）

camelidae（らくだ科の動物）

care_bears（ケアベア（グリーティングカードの絵柄、後のテディベア））

chess（各言語でのチェスの駒）

colors（coloursのエイリアス）

colours（各言語とX11における色名）

constellations（88星座）

contrade（イタリアのシエナの17のコントラーデ（地区））

counting_to_one（視聴者が1つだけを数えるシチュエーションのある映画）

counting_rhyme（各言語での韻取りゲーム）

crypto（暗号関係で登場する典型的人物名）

currency（ISO 4217で定義される通貨単位の略称）

dancers（作者のパートナーのサイトから手に入るダンサーのリスト）

debian（Debianのコードネーム）

dilbert（ディルバート（アメリカの漫画）のキャラから）

discworld（プラチェットの「ディスクワールド」シリーズから）

doctor_who（イギリスSFドラマ「ドクター・フー」）

donmartin（Don Martinの漫画の効果音）

dwarves（各言語における白雪姫の七人の小人）

elements（元素記号、元素名）

doctor_who　ドクター・フー

evangelion（「新世紀エヴァンゲリオン」、新劇場版、碇シンジ育成計画）

fabeltjeskrant（オランダの人形劇Fabeltjeskrantのキャラクター）

facecards（フランスで遊ばれてるカードの絵札）

fawlty_towers（イギリスのコメディ「フォルティ・タワーズ」）

flintstones（原始家族フリントストーンから）

french_presidents（フランス第二～第五共和制の大統領）

garbage（ダメなモジュールを貶すために使う（英、仏））

garfield（ガーフィールド（アメリカの漫画）から）

gems（宝石）

good_omens（グッドオーメンズ（「オーメン」のパロディ）から）

groo（グルー・ザ・ワンダラー（コミックブック）から）

haddock（Captain Haddock（ベルギーの漫画）から）

hhgg（銀河ヒッチハイクガイド（小説）から）

iata（IATA（国際航空運送協）空港コード）

icao（ICAO（国際民間航空機関）空港コード）

invasions（二次大戦の侵攻作戦のコードネーム）

jabberwocky（ルイス・キャロルの「ジャバウォックの詩」）

jamesbond（007関連）

jerkcity（webコミックjerkcity）

linux（Linuxディストリビューション）

loremipsum（ロレム・イプサム）

lotr（『指輪物語』から）

lucky_luke（ベルギーの漫画「ラッキー・ルーク」）

magic8ball（マジック・エイト・ボールの答え）

magicroundabout（Magic Roundabout（フランスのテレビ番組））

magma（Magmaの歌のタイトル（仏プログレッシブロックバンド））

mars（SF小説の火星三部作）

metro（各国の地下鉄）

monty_spam（モンティ・パイソンのスパム）

muses（ギリシャ神話のムーサイ・多言語対応）

nis（Nick Ing-Simmons氏（Perl開発者、故人を偲んで））

nobel_prize（ノーベル賞受賞者）

norse_mythology（スカンジナヴィアの神話から）

octothorpe（「#」の名前）

olympics（オリンピック）

opcodes（Perlのopcode）

oulipo（ウリポ（フランソワ・ル・リヨネーを発起人として設立された文学グループ））

pantagruel（『パンタグリュエル物語』のパンタグリュエルの系譜）

pasta（パスタ）

pause_id（CAPN作家のID）

peanuts（『ピーナッツ』（アメリカの漫画、スヌーピー）から）

pgpfone（音声でやりとりするPGP）

phonetic（NATOフォネティックコード）

pie（イギリスのパイ）

planets（各言語における太陽系の八つの惑星）

pm_groups（活動しているPM（Perl Mongersグループ））

pokemon（ポケットモンスター（ゲーム）648キャラ）

pooh（クマのプーさん）

pop2（RFC 937にあるPOP2コマンド）

pop3（RFC 1939にあるPOP3コマンド）

pornstars（en.wikipedia.orgに載っているポルノ俳優（男女優別））

pumpkings（Perl開発の重鎮ら（メージャーバージョン別））

punctuation（句読記号の名前）

pynchon（トマス・ピンチョンの本の登場人物）

python（モンティ・パイソン的名前）

quantum（量子力学における素粒子）

regions（国々の行政地区（州とか県））

reindeer（サンタのトナカイの名前）

renault（ルノーの車種）

robin（60年代のバットマンのロビンの感嘆符）

roman（1から2001までのローマ数字）

scooby_doo（スクービードゥーのキャラ（アメリカのアニメ））

screw_drives（（工具）スクリュードライバーの種類）

services（/etc/servicesでみかけるサービス）

shadok（Shadok（フランスのアニメ）のボキャブラリ）

simpsons（シンプソンズの登場人物）

sins（各言語における七つの大罪）

smtp（SMTPとESMTPのコマンド）

smurfs（ベルギーの漫画「スマーフ」）

space_missions（スペースミッション名、殉職者名）

sql（SQL92の予約語）

stars（恒星）

state_flowers（アメリカ州花）

summerwine（"Last of the Summer Wine"（英シチュエーションコメディ）のキャラ）

swords（名剣、伝説の剣）

tarot（タロットカード）

teletubbies（テレタビーズ（英の幼児向け番組））

thunderbirds（サンダーバードから）

tld（トップレベルドメインネーム）

tmnt（忍者タートルズ（アメリカのコミック））

tokipona（人工言語トキポナ）

tour_de_france（ツールドフランスの優勝者）

trigan（Trigan Empireのキャラ（イギリスのSF））

unicode（Perlが理解する全Unicodeキャラクター）

us_presidents（合衆国大統領）

userfriendly（User Friendly（webコミック）のキャラ）

vcs（有名どころのバージョン管理システム）

viclones（viクローン（エディッタ））

wales_towns（ウェールズの町）

weekdays（様々な言語における曜日）

yapc（YAPC（Yet Another Perl Conference）の開催地）

zodiac（黄道十二星座、西洋、中国、13星座版、等々）

　以上。

## Acme::MetaSyntactic::Themes::Abigail

**2013073101** ([ABIGAIL](https://metacpan.org/author/ABIGAIL))

> *ABIGAILのAcme::MetaSyntactic用テーマ集*

　Acme::MetaSyntactic用テーマ。以下のテーマが同梱されている。

☞[Acme::MetaSyntactic](#acmemetasyntactic)

all_in_the_family（1971-79まで放映されたアメリカのホームコメディ）

beatles（ビートルズのメンバーの名前、フルネーム、アルバム等）

bee_gees（ビージーズ（ボーカルグループ））

candyland（小さい子向けのレーシングボードゲームCandy Land）

charlies_angels（アメリカのドラマ、チャーリーズ・エンジェル）

cluedo（推理ボードゲーム「クルード」の登場人物、凶器、犯行現場）

compass（コンパスの32方位）

cyclists（主要な自転車レースの歴代優勝者、4大会別）

evangelist（福音書記者マルコ、マタイ、ルカ、ヨハネ（19言語別））

famous_five（エニッド・ブライトンの小説）

jelly_belly（Jelly Bellyのジェリー・ビーンズ50種類のフレーバー）

kodokan（（講道館）柔道の投げ技、固め技）

michelin（ミシュランの三ツ星レストラン）

moonwalkers（月面を歩いた合衆国の12人）

nehi（Nehiブランドのソーダ）

noughts_and_crosses（○×ゲーム（三目並べ）……nought crossしかない）

peter_and_the_wolf（音楽作品「ピーターと狼」の登場人物と楽器）

playing_cards（トランプの52枚のカード）

primes（出だし10000個の素数。Lingua::EN::Numbersがない場合は10個）shou_dou_qi（中国の盤ゲーム鬥獸棋（闘獣棋、ジャングルチェス）の駒）

sodor（『汽車のえほん』シリーズのキャラクター）

southpark（アメリカのアニメ、サウスパークの登場人物）

stratego（ストラテゴ（西欧軍人将棋）の駒）

willy_wonka（『チョコレート工場の秘密』（『チャーリーとチョコレート工場 』）の登場人物）

## Acme::MetaSyntactic::unyil

**0.001** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *Unyilのテーマ*

　インドネシアの子供向け番組のシリーズ。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::vim

**1.000001** ([ELLIOTJS](https://metacpan.org/author/ELLIOTJS))

> *vimのオプションのテーマ*

　Acme::MetaSyntactic用テーマ。☞[Acme::MetaSyntactic](#acmemetasyntactic)

## Acme::MetaSyntactic::WordList

**0.002** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *WordList::\*のテーマ*

　Acme::MetaSyntactic用テーマ。☞[Acme::MetaSyntactic](#acmemetasyntactic)

このモジュール作者のWordList::\*モジュールを利用して名前を取得する。

## Acme::Method::CaseInsensitive

**0.04** ([MALTEU](https://metacpan.org/author/MALTEU))

> *メソッドの大文字小文字を気にしなくて良くなる*

　表題の通り。

``` perl
use Acme::Method::CaseInsensitive;
package MyClass;
sub foo { print "hello"; }
MyClass->FoO;
```

　これなら寝ぼけながらコーディングしても安心だ。

## Acme::Metification

**1.01** ([SMUELLER](https://metacpan.org/author/SMUELLER))

> *強引というか何というか*

　metaとrecursemetaを導入する。meta( \$from, \$to )はuse Acme::Metificationした次の行を0と数えて、\$from行から\$to行のコードに自分自身を置き換える。recursemetaはさらに繰り返す回数を指定できる。ソースフィルタによって実現。

``` perl
# ドキュメントのExampleより（一部改変）
use Acme::Metification;
# ここが0行目
meta 5, 7

=head1 Example

  foreach (0..5) {
    print "Acme::Metification rocks!\n";
  }

=cut
```

## Acme::MilkyHolmes

**0.07** ([TSUCCHI](https://metacpan.org/author/TSUCCHI))

> *正解は一つ！じゃない！！[^11] (There's more than one way to do it!)*

　このモジュールの作者が最も好きな日本のアニメのひとつ、探偵オペラ ミルキィホームズ[^12]の登場人物の情報を取得できる。☞[Acme::MorningMusume](#acmemorningmusume)

``` perl
my @members = Acme::MilkyHolmes->members();
```

　担当声優を取得するvoiced_byメソッドがあるのだが、バージョン0.04で 声優愛称を取得するnickname_voiced_byが実装された。マニアックだな！

## Acme::MITHALDU::BleedingOpenGL

**0.67049** ([MITHALDU](https://metacpan.org/author/MITHALDU))

> *OpenGLのフォーク*

　OpenGLのフォーク。OpenGLにない機能が追加されている。Microidiumというゲームの開発を少しだけ楽にするためないると書かれている。他人が使うようなものではない、とのことらしい。☞[Acme::MITHALDU::XSGrabBag](#acmemithalduxsgrabbag)

## Acme::MITHALDU::XSGrabBag

**1.161310** ([MITHALDU](https://metacpan.org/author/MITHALDU))

> *MicroidiumのためのXSモジュール*

　Microidiumというゲームのための数値計算用XSモジュール。個人的なもののようだ。。☞[Acme::MITHALDU::BleedingOpenGL](#acmemithaldubleedingopengl)

## Acme::MirrorTracer

**2009.05292049500** ([ANDYA](https://metacpan.org/author/ANDYA))

> *どれくらいの早さでCPANミラーサイトに広まるのか*

　上記を確かめるためのものらしい。特に何もしないモジュール。

## Acme::MJD

**0.02** ([PODMASTER](https://metacpan.org/author/PODMASTER))

> *Perlハッカーの金言*

　useするとプログラムは綺麗さっぱりになって、かわりにMark Jason Dominus[^13]の含蓄ある言葉が挿入される。しかしコードは以前と全く同様に動きつづける。☞[Acme::Bleach](B.md#acmebleach)

## Acme::MJD::FR

**0.01** ([RGARCIA](https://metacpan.org/author/RGARCIA))

> *Acme::MJDのフランス語版*

　Acme::MJDのフランス語版。☞[Acme::MJD](#acmemjd)

## Acme::Mobile::Therbligs

**0.05** ([CAVAC](https://metacpan.org/author/CAVAC))

> *サーブリッグ[^14]の計算*

　与えたテキストを携帯電話で表示させるのに必要な動作回数（キー操作）を計算する。今のところノキアにしか対応していない。

## Acme::Module::Authors

**0.01** ([MIYAGAWA](https://metacpan.org/author/MIYAGAWA))

> *CPAN作家さん、いつも素敵なモジュールありがとう*

　　プログラム終了時に、使用したモジュールの作者らに対する感謝の言葉を出力する。@INCの先頭に仕掛けをしてモジュールを記録し、CPAN::Shellでデータを取得している。

``` perl
use strict;
use Acme::Module::Authors;
use JSON;
```

　　↓プログラムの終了時に

``` perl
This program runs thanks to:
  Sebastien Aperghis-Tramoni for XSLoader, constant
  Marc Lehmann for JSON::XS, common::sense
  The Perl5 Porters Mailing List for Carp, Exporter
  Makamaka Hannyaharamitu for JSON
  Rafael Garcia-Suarez for base
  Adriano Ferreira for Exporter::Heavy
```

## Acme::Mom::Yours

**0.02** ([ADAMK](https://metacpan.org/author/ADAMK))

> *太りすぎ*

　このモジュール自体は何もしない。しかしMakefile.PLには非常に重たいモジュール（CPANT上位）をrequireするよう書かれている。

> 依存モジュールの連鎖がとてつもなく大きいにもかかわらず、インストールできないほどではないCPANモジュールの実演である。
>
> （ドキュメントDESCRIPTIONより）

## Acme::MomoiroClover

**0.2** ([TATENO](https://metacpan.org/author/TATENO))

> *週末ヒロイン*

　日本の女性アイドルグループ「ももいろクローバーZ」について知ることができる。☞[Acme::MorningMusume](#acmemorningmusume)

　2008年の結成時には「ももいろクローバー」であったが2011年4月11日より「ももいろクローバーZ」に改名。そのため、Acme::MomoiroCloverをnewするのは非推奨で代わりにAcme::MomoiroClover::Zを使うこと（内部で今日の日付をチェックして2011年4月10日以降はcroakしてZを使うよう促される……このモジュールが最初にリリースされたのは2011年9月である）。membersメソッドにDate::Simpleオブジェクトを渡すことでその時のメンバーが返る。

``` perl
use Acme::MomoiroClover;
my $momoclo = Acme::MomoiroClover::Z->new;
my @members = $momoclo->members
my @actives = $momoclo->members('active');
@members = $momoclo->members(
                    Date::Simple->new('2012-01-10')
           );
```

　また、メンバーオブジェクトのsayメソッドにコメントを渡すとそのメンバーのシンボルカラーでコンソールに表示される。

``` perl
for my $member ( @members ) {
    $member->say( ‘color!’ );
}
```

## Acme::Monkey

**4.99** ([BLUEFEET](https://metacpan.org/author/BLUEFEET))

> *お猿さん*

　newすると新しい猿が出来る。毛づくろいとか、猿真似（seeに与えたサブルーチンリファレンスをdoで実行）とか、無駄に多機能。

``` perl
my $saru1 = Acme::Monkey->new();
my $saru2 = Acme::Monkey->new();
$saru1->groom( $saru2 );
$saru1->see( \&wash_taro );
$saru1->do();
```

## Acme::Monme

**0.01** ([WHISKYSHU](https://metacpan.org/author/WHISKYSHU))

> *匁*

　グラムと匁（もんめ）を変換する monme_g, g_monme を提供する。他に貫を変換する kan_g, g_kan、寸、尺をcmに変換する sun_cm, cm_sun, shakuk_cm, cm_shaku がある。

　ドキュメントによれば匁は今でも真珠の取引に使用されており（平仮名の「もんめ」を使う）、パールを愛するPerl Mongerにとってこのモジュールは役に立つかもしれないとある。

## Acme::Monta

**0.01** ([YAPPO](https://metacpan.org/author/YAPPO))

> *もんたメソッド*

　予め隠してある文章の一部をめくりながら進行するプレゼンテーション方法「もんたメソッド」[^15]用のHTMLコードを出力する。

　他のプレゼンテーション用モジュールとしては☞[Acme::Takahashi::Method](T.md#acmetakahashimethod)がある。

## Acme::Moose

**0.02** ([BYTEROCK](https://metacpan.org/author/BYTEROCK))

> *Moooooooose!!!*

　Mooseへのインターフェース。ここでMooseはあの☞[Moose](../01-chapter1.md#moose)ではなくヘラジカのほう。Perl神に生贄として捧げることもできる。☞[Acme::Llama](L.md#acmellama)そっくりだなと思ったら作者が同じだ。なぜか今年バージョンダウンしたAcme::LlamaがCPANにアップされているが中身はこのモジュールである。一応、内部でMooseが使われている。ついでに参照ポイントとして☞[Acme::Elk](E.md#acmeelk)

## Acme::MorningMusume

**0.20** ([CATATSUY](https://metacpan.org/author/CATATSUY))

> *モーニング娘。の学習用に*

``` perl
my $musume  = Acme::MorningMusume->new;
my @members = $musume->members;

for my $member ( @members ) {
  my $images = $member->images(limit => 5);
}
```

　モーニング娘。[^16]の様々なデータを取り出す。メンバーを覚えるのが大変な人にとっては重宝するであろう。なお、画像はGoogle検索による。

　現在のバージョンで2016年5月31日までのデータ（12期）に対応している。

## Acme::MorningMusume::ShinMember

**0.01** ([JROCKWAY](https://metacpan.org/author/JROCKWAY))

> *新メンバー誕生*

　Acme::MorningMusumeを利用してランダムに取り出した二人のメンバーから新メンバーを作成する。☞[Acme::MorningMusume](#acmemorningmusume)

　ちなみに血液型には☞[Acme::BloodType](B.md#acmebloodtype)が利用されている。

## Acme::Morse::Audible

**1.10** ([ITRIVIZKI](https://metacpan.org/author/ITRIVIZKI))

> *聞こえる？*

　Acme::Bleachに同梱されているAcme::Morseがuseしたプログラムを’.’と’-’とに変換（モールス信号）するのに対して、このモジュールはそれをMIDIファイルにして実際に耳で聞けるようにする。☞[Acme::Bleach](B.md#acmebleach)

## Acme::MorseComments

**1.00** ([JWHEELER](https://metacpan.org/author/JWHEELER))

> *本当にモールス信号に書き換える*

　useしたプログラム内のコメントをモールス信号に書き換える。Acme::Morseと違い、asciiキャラクタを本当に該当するモールス信号に変える。コメントの抽出にはPPIを利用。☞[Acme::Bleach](B.md#acmebleach)

## Acme::MotorcycleGang

**0.0.5** ([ACE](https://metacpan.org/author/ACE))

> *夜露死苦！*

　日本語（かな）を暴走族が用いる表現に変換する。

``` perl
use Acme::MotorcycleGang;
print Acme::MotorcycleGang->yorosiku("よろしく！");
# 夜露死苦！
print Acme::MotorcycleGang::yorosiku("ぶっちぎり　アイラブユー");
# 仏恥義理　愛羅武勇
```

　なんか東京23区も変換される。　例：しんじゅく→神呪苦

## Acme::MyFirstModule::DPAKPERL

**0.01** ([DPAKPERL](https://metacpan.org/author/DPAKPERL))

> *習作モジュール？*

　何も実装されていない。モジュール生成モジュールの雛形そのままだ。

Acme::MyFirstModule::DPAKPERLは元々「果てしなく続く習作モジュール」の章にあったもので本章ではとりあげていなかったが、若干の説明が必要と感じなのでこちらに掲載する。すなわち、このモジュールに含まれるDPAKPERLという名前に反してもともとSADAMSが作者であったが、現在は作者名が一致するようになった。

## Acme::MyFirstModule::SADAMS

**0.03** ([DPAKPERL](https://metacpan.org/author/DPAKPERL))

> *習作モジュール？*

　何もしない関数function1、function2がある。モジュール生成モジュールの雛形そのままだ。元々「果てしなく続く習作モジュール」の章にあったもので本章ではとりあげていなかったが、若干の説明が必要と感じなのでこちらに掲載する。すなわち、モジュール名にはSADMSとあるが、実際にはDPAKPERLがメンテナである。あとSADAMSによるAcme::MySecondModule::SADAMSというのもある。☞[Acme::MySecondModule::SADAMS](#acmemysecondmodulesadams)

## Acme::MyPeek

**0.07** ([KEICHNER](https://metacpan.org/author/KEICHNER))

> *内部の数値表現を覗くモジュール……？*

　内部の数値表現を覗くモジュール……とあるが、この作者の他のモジュール同様、ドキュメントが一切なくコードも意図不明な部分が多いため解説は諦めた。

☞[Acme::SList::Scheduler](S.md#acmeslistscheduler)　☞[Acme::SList::XSLT](S.md#acmeslistxslt)　☞[Acme::SList::Utilities](S.md#acmeslistutilities)

　……他にも多数ある。

## Acme::MySecondModule::SADAMS

**0.03** ([SADAMS](https://metacpan.org/author/SADAMS))

> *習作モジュール？*

　何もしない関数a, b, c, dがある。二つ目のモジュールだというが作者の他のモジュールをみても一つ目にあたるらしきものが見当たらない。しかし他の作者がAcme::MyFirstModule::SADAMSのメンテナになっている。

☞[Acme::MyFirstModule::SADAMS](#acmemyfirstmodulesadams)

---

[← L](L.md) | [凡例・索引](../02-chapter2.md) | [N →](N.md)


[^1]: 占い用のおもちゃ。 http://8ball.ofb.net/faq.html 参照。

[^2]: http://perl-users.jp/articles/advent-calendar/2009/casual/22.html

[^3]: http://www.google.com/search に計算式を渡すと計算してくれる機能を利用。

[^4]: http://www.shef.ac.uk/news/nr/debenhams-christmas-tree-formula-1.227810

[^5]: このようなコードサンプル用に使う変数名をMetasyntactic変数という。

[^6]: アメリカの漫画、『ディルバート』のボス。

[^7]: イギリスのSFに出てくる地球外生命。

[^8]: 『デューン』シリーズ http://dune.wikia.com/wiki/Main_Page 参照。モジュールのドキュメントにある Kwisatz Haderach（クイサッツ・ハデラッハ）は物語におけるメシア的な存在を指す。

[^9]: https://ja.wikipedia.org/wiki/%E3%83%A1%E3%82%BF%E3%83%AB%E3%83%92%E3%83%BC%E3%83%AD%E3%83%BC%E3%82%B7%E3%83%AA%E3%83%BC%E3%82%BA

[^10]: Rogueライクなゲーム。

[^11]: ミルキィホームズの楽曲の一つ

[^12]: http://ja.wikipedia.org/wiki/%E3%83%9F%E3%83%AB%E3%82%AD%E3%82%A3%E3%83%9B%E3%83%BC%E3%83%A0%E3%82%BA

[^13]: 著書に*Higher-order Perl: A Guide To Program Transformation*など

[^14]: 手作業における動作経済の最小単位。

[^15]: 日本人の司会者みのもんたのやり方にちなむ。 http://d.hatena.ne.jp/keyword/%A4%E2%A4%F3%A4%BF%A5%E1%A5%BD%A5%C3%A5%C9 参照。

[^16]: 日本のアイドルグループ。
