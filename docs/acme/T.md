# ２章　Acme大全：T

[← S](S.md) | [凡例・索引](../02-chapter2.md) | [U →](U.md)

## Acme::Taboo

**0.01** ([YTURTLE](https://metacpan.org/author/YTURTLE))

> *検閲！！*

　予め文字列を与えた状態でテキストを読み込むと、7割の確率で該当文字列を'xxx'、'\*\*\*'、'???'、'(CENSORED)'のどれかに置換する。残り3割は該当文字列がランダムにあてはめられる。

``` perl
use Acme::Taboo;
use utf8;
my $taboo    = Acme::Taboo->new(‘吾輩’, '猫', '名前');
my $str      = '吾輩は猫である。名前はまだない。';
my $censored = $taboo->censor($str);
# ***は吾輩である。???はまだない。
```

## Acme::TAINT

**0.01** ([TAINT](https://metacpan.org/author/TAINT))

> *習作モジュール*

　Module::Starterの雛形のまま、中身が空のサブルーチンfunction1とfunction2があるだけ。名前から汚染チェック（taint mode）に関係がありそうに見えるが、関係はない。作者はJudy Garland、メールアドレスは dorthy at wizard.oz となっている。

☞[習作モジュールとしてのAcme](../01-chapter1.md#習作としてのacmeモジュール)

## Acme::Takahashi::Method

**0.01** ([DANKOGAI](https://metacpan.org/author/DANKOGAI))

> *高橋メソッド[^1]を実現する*

　高橋メソッドとは巨大な文字だけを使ったプレゼンテーションの技法。

　下記コードを実行すると、各行毎にスクリプトが生成され、高橋メソッドを実現する。続くコードはスライドの1枚目（0枚目はファイル名）。

``` perl
use strict;
use Acme::Takahashi::Method;
print "Hello World\n";
print "Thanks!";
```

``` perl
                        use strict;






do "hello.pl.1";                                      # 1








                  print "Hello World\n";






do "hello.pl.2";                                      # 2








                     print "Thanks!";






do "hello.pl.3";                                      # 3
```

　最後に、下記が出力される（オプションで実行しないことも可）。

``` perl
Hello World
Thanks!
```

## Acme::Tanasinn

**0.02** ([SQUEEK](https://metacpan.org/author/SQUEEK))

> *∵∵∵e∵∵e∵∵∵∵∵∵∵∵∵∵∵∵∵*

　このモジュールは与えた文字列からこのモジュールはtanasinn()を与えられたモジュールからこの与えたtanasinn()をこのモ∵ュー∵は与えられた文字列はこの∵∵∵P∵∵は与えた文字列から∵∵∵∵∵お∵∵∵∵から∵∵∵v∵∵∵文字列∵∵∵∵∵∵tana∵∵∵∵∵∵この∵∵∵∵はtanasinnnnn∵nnnnnnnasinnnn∵nnntanasinnnnnnnn∵∵∵∵∵∵∵a∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵s∵∵∵∵∵∵∵∵∵∵∵∵∵∵g∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵b∵∵∵∵∵∵∵∵∵∵∵∵

``` perl
$ perl -MAcme::Tanasinn -lwe"print tanasinn('Acme大全')"
# => ∵∵∵e∵∵∵∵∵∵
```

∵∵∵∵∵（●）∵∵∵∵∵∵∵∵∵e∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵∵e∵∵∵∵∵∵∵∵∵∵

> 　tanasinnが何なのかを言葉で∵∴きりと説明す∵（●）∵∴きないが、し∵しばシュールレアリズム的な雰囲∴を伴う。
>
> （「tanasinnとは（タナシンとは） - ニコニコ大百科」[^2]より）

∵∵∵∵∵∵∵∵∵∵∵∵g∵∵∵∵∵（●）∵∵∵∵∵∵∵∵∵V∵∵∵（●）∵∵∵∵∵∵∵

## Acme::Tango

**0.07** ([SARGIE](https://metacpan.org/author/SARGIE))

> *タンゴ*

　16進数表記の色を渡すと、彩度と明度は同じで、オレンジがかった色（タンゴ）に変換するdrinkを提供する。第二引数にappleやlemonなどが渡せる。内部でConvert::Colorを利用。☞[Acme](../01-chapter1.md#acme)::Orage

``` perl
use 5.010;
use Acme::Tango;

say Acme::Tango::drink('#00bbff');
say Acme::Tango::drink('#00bbff', 'apple');
say Acme::Tango::drink('#00bbff', 'lemon');
say Acme::Tango::drink('#00bbff', 'blackcurrant');
say Acme::Tango::drink('#00bbff', 'cherry');
say Acme::Tango::drink('#00bbff', 'orange');

### RESULT
#FFAA00
#3FFF00
#FFFF00
#FF00FF
#FF0000
#FFAA00
```

## Acme::Tao

**0.03** ([JSMITH](https://metacpan.org/author/JSMITH))

> *道の道とすべきは、常の道に非ず*

　老荘思想において、道は不変ではない。このモジュールは指定した名前の定数が定義されていると、dieする。また、名前を指定しない場合はTaoがつくシンボルが定義されいてると、素晴らしいメッセージを出してdieする。作者が日本の日光の神社を散歩しているときに突如心理に目覚めたという。道が不変でないなら、Acme::Taoもまた然りと。

``` perl
use constant foo => 1;
use Acme::Tao qw( foo );
```

## Acme::Tategaki

**0.12** ([KAZUPH](https://metacpan.org/author/KAZUPH))

> *縦書き*

　いい感じで縦書きにしてくれる。一行縦書き用にtategaki_one_lineもある。

``` perl
$ perl -MAcme::Tategaki -E"use utf8; binmode(*STDOUT, ':utf8'); say tategaki('あけまして　おめでとう')"
お　あ
め　け
で　ま
と　し
う　て
```

## Acme::Tau

**undef** ([JMATES](https://metacpan.org/author/JMATES))

> *τのτとすべきは真のτにあらず*

> τ（タウ）は、一部の研究者により、現在の円周率πに代わるべき数学定数として提唱されている数であり、円の周長の半径に対する比率として定義される。その値は、約6.28319である
>
> https://ja.wikipedia.org/wiki/%CE%A4\_(%E6%95%B0%E5%AD%A6%E5%AE%9A%E6%95%B0)より

　単純に`$Acme::Tau::VERSION = $Acme::Pi::VERSION * 2` 相当のコードがあるだけだ。Acme::PiのバージョンがあがるとTauの値も変わるぞ！（Makefile.PLでは現バージョンで固定されている）6/28はタウの日だとか[^3]。

☞[Acme](../01-chapter1.md#acme):Pi

## Acme::Teddy

**1.002003** ([XIONG](https://metacpan.org/author/XIONG))

> *できることをやりなさい、あなたの持っている物で、あなたの居るところで[^4]*

　テスト用のモジュール。以下のようにして使う。Perl 5.10以降が必要。

``` perl
{
    package Acme::Teddy;
    sub foo{ 'foo!' };
}

package main;
use Acme::Teddy qw( foo );
use Test::More;

is( foo(),  'foo!' );

my $teddy = Acme::Teddy->new;
is( $teddy->foo(),  'foo!' );

done_testing;
```

　隠しメソッドとして_eggがある。

　なお、このモジュールの作者のアイコンが漢字の「熊」であることをYAPC::Asia Tokyo 2011のライトニングトークで冨田氏が指摘していた。

## Acme::Terror

**0.01** ([MRDELAYER](https://metacpan.org/author/MRDELAYER))

> *アメリカの現在のテロ警戒レベルを取得する*

　表題の通り、http://www.dhs.gov/dhspublic/getAdvisoryConditionからとってくる。

> SEVERE – まじヤバイ
>
> HIGH – ヤバイ
>
> ELEVATED – ちょいヤバ
>
> GUARDED – 普通
>
> LOW – 低い

## Acme::Terror::AU

**0.01** ([ADAMK](https://metacpan.org/author/ADAMK))

> *オーストラリアの現在のテロ警戒レベルを取得する*

　常にUNKOWNが返る。☞[Acme::Terror](#acmeterror)

> CRITICAL – 間近に迫っている
>
> SEVERE – 起きそうだ
>
> SUBSTANTIAL – 可能性が高い
>
> MODERATE – 可能性は高くない
>
> LOW – 起きそうにない
>
> UNKNOWN – わからない

## Acme::Terror::NL

**0.04** ([BLOM](https://metacpan.org/author/BLOM))

> *オランダの現在のテロ警戒レベルを取得する*

　データが取得できなかったときはUNKOWNが返る。他の国と比べてレベルの数が少ないのは小さい国だからだと作者は述べている。☞[Acme::Terror](#acmeterror)

> CRITICAL – 強い兆候
>
> SUBSTANTIAL – 現実的な可能性
>
> LIMITED – 防御可能
>
> MINIMAL – 計画はなさそう

## Acme::Terror::UK

**0.06** ([RPRICE](https://metacpan.org/author/RPRICE))

> *イギリスの現在のテロ警戒レベルを取得する*

　データが取得できなかったときはUNKOWNが返る。☞[Acme::Terror](#acmeterror)

> CRITICAL – 間近に迫っている
>
> SEVERE – 起きそうだ
>
> SUBSTANTIAL – 可能性が高い
>
> MODERATE – 可能性は高くない
>
> LOW – 起きそうにない

## Acme::Test

**0.03** ([KANE](https://metacpan.org/author/KANE))

> *自動テスト*

　現代的なソフトウェア開発においては、まずテストを書き、failすることを確認、コードを書い後、今度はテストにpassすることを確認する。しかしfailするテストを書くのは辛いものだ。

　このモジュールは引数で渡したモジュールに対して必ずpassするテストを自動的に行ってくれる。しかもサブルーチンだけでなく、グローバル変数やIOハンドルまでテストしてくれる。

``` perl
use Acme::Test qw( JSON );

# Testing JSON
# [Public] Testing global scalar $JSON::Backend
ok 1 -     $Backend available
ok 2 -     $Backend initialized properly
ok 3 -     $Backend content OK
（中略）
# [Public] Testing global array @JSON::EXPORT
ok 9 -     @EXPORT available
ok 10 -     @EXPORT initialized properly
ok 11 -     @EXPORT contains all expected elements
（最後の1行まで略）
1..370
```

## Acme::Test::42

**0.1** ([ANDY](https://metacpan.org/author/ANDY))

> *究極の問いに対する答えと合致するか*

　ここまで最初のAcmeの項から順に読んできた読者諸氏にとっては恐らく想像がつくように、与えた値が究極の問いに対する答と合致するかどうかテストする。Test::Builderベースのモジュールで、究極の問いに対する答えかどうかを判定するok()を提供する。　☞[Acme::LifeUniverseEverything](L.md#acmelifeuniverseeverything)　☞[42](../01-chapter1.md#42)

``` perl
use Acme::Test::42 qw(no_plan);
...
ok( $answer );
not_ok( $answer );
```

## Acme::Test::Buffy

**0.02** ([MARKF](https://metacpan.org/author/MARKF))

> *Buffyってる？*

　与えられたテキストに‘Buffy’という文字列があるかをチェックするis_buffy()を提供する。

　このモジュールはTest::Builderを使ってどのようにテストモジュールを作るかを示すために書かれた。

## Acme::Test::crypt

**0.02** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *crypt関数のサポート具合をテスト*

　テストファイル内でcrypt関数がサポートする方式をでチェックし、diagで報告してくれる。チェック対象は以下の通り。

``` perl
my @tests = (
    {type=>'CRYPT', salt=>'aa'},
    {type=>'EXT-DES', salt=>'_9G..8147'},
    {type=>'MD5-CRYPT', salt=>'$1$x$'},
    {type=>'MD5-CRYPT', note=>' (apache variant)', salt=>'$apr1$x$'},
    {type=>'SSHA256', salt=>'$5$123456789$'},
    {type=>'SSHA256', note=>'+rounds', salt=>'$5$rounds=9999$123456789$'},
    {type=>'SSHA512', salt=>'$6$12345678$'},
    {type=>'SSHA512', note=>'+rounds', salt=>'$6$rounds=9999$12345678$'},
    {type=>'BCRYPT', note=>' (2 variant)', salt=>'$2$10$1234567890123456789012$'},
    {type=>'BCRYPT', note=>' (2a variant)', salt=>'$2a$10$1234567890123456789012$'},
    {type=>'BCRYPT', note=>' (2b variant)', salt=>'$2b$10$1234567890123456789012$'},
    {type=>'BCRYPT', note=>' (2y variant)', salt=>'$2y$10$1234567890123456789012$'},
);
```

## Acme::Test::DROLSKY

**0.04** ([DROLSKY](https://metacpan.org/author/DROLSKY))

> *Dist::Zillaプラグインのためのテスト*

　表題通り、この作者のDist::Zillaプラグイン用テストのためのディストリビューション。

## Acme::Test::LocaleTextDomain

**0.003** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *論理的同値の判定*

　CPANモジュール Locale::TextDomain のテストのためのモジュール。

## Acme::Test::LocaleTextDomainIfEnv

## Acme::Test::LocaleTextDomainUTF8IfEnv

上記2件は「はじめに」で述べたように解説しない。

## Acme::Test::LogicalEquivalence

**0.001** ([CCM](https://metacpan.org/author/CCM))

> *論理的同値の判定*

　論理的同値の判定をする。具体的には、第一引数の数を2の指数とした値になるまで渡されたサブルーチンに値を渡して判定をするというもの。

``` perl
use Acme::Test::LogicalEquivalence qw(is_logically_equivalent);
is_logically_equivalent(2, sub { $a && $b }, sub { $b && $a });
```

## Acme::Testing::Permissions

**0.001** ([BOOK](https://metacpan.org/author/BOOK))

> *論理的同値の判定*

　PAUSEのpermissionチェックのためのテストモジュールらしい。特に何もしないモジュールである。

## Acme::Test::MetaCPAN::NoContributingDoc

**0.01** ([ZAKAME](https://metacpan.org/author/ZAKAME))

> *CONTRIBUTING が同梱されてないときのテスト*

　CONTRIBUTING が同梱されていない時に `/contributing-to` をテストするためのダミーモジュール。これ自体は何もしない。

## Acme::Test::SameRelease

**0.02** ([SHARYANTO](https://metacpan.org/author/SHARYANTO))

> *違う作者が同じディストリをアップするテスト*

　実はこのディストリビューションはCPAN上に2つ存在する。もう一つはPERLANCARのものだ。search.cpan.orgで検索する場合、モジュール名やディストリビューション名で検索してもこちらのものしか出ない。PERLANCARの方は一度作者名で検索してから辿らないといけない。PERLANCARの方はさらにThis ReleaseとLastest Releaseが同じバージョンで出る上に、LatestバージョンはSHARYANTOのディストリのページになる。

　そういうわけで代表してSHARYANTOの方を作者名欄に記載した。

　Acme::PAUSE_ID::Test::SameReleaseというように構成ファイル名を変えることで実現している。

## Acme::Test::VW

**0.01** ([MIYAGAWA](https://metacpan.org/author/MIYAGAWA))

> *CI環境下でのテストはもう失敗しない*

　テストファイル内でこのモジュールをuseしておくと、CI（継続的インテグレーション）環境で実行される際にok()を上書きし、必ずPASSするようになる！　https://github.com/auchenberg/volkswagen にインスパイアされたとのこと。

下記の環境変数のいずれかが設定されているとCIとみなされる。

``` perl
CI
CONTINUOUS_INTEGRATION
JENKINS_URL
HUDSON_URL
TRAVIS
CIRCLECI
TF_BUILD
TEAMCITY_VERSION
BUILDKITE
AUTOMATED_TESTING
NONINTERACTIVE_TESTING
RELEASE_TESTING
AUTHOR_TESTING
PERL_MM_USE_DEFAULT
PERL5_CPAN_IS_RUNNING
PERL_CPAN_REPORTER_DIR
PERL_CPAN_REPORTER_CONFIG
```

## Acme::Test::Weather

**0.2** ([ASCOPE](https://metacpan.org/author/ASCOPE))

> *天気をテストする*

　現在の天気をテストするis_sunny(), isnt_sunny(), is_cloudy(), isnt_cloudy(), is_raining() ....（以下略）を提供する。

　仕組みは、自分のマシンのIPから地域を特定し、Weather::Undergroundから天気情報を取得する。

``` perl
use Test::More;
use Acme::Test::Weather;

is_cloudy();
isnt_sunny();
isnt_raining();
isnt_snowing();

done_testing;
# 曇りの日の場合
=> ok 1 - it's partly cloudy in Tokyo, Japan
=> ok 2 - it's partly cloudy in Tokyo, Japan
=> ok 3 - it's partly cloudy in Tokyo, Japan
=> ok 4 - it's partly cloudy in Tokyo, Japan
1..4
```

　残念ながら依存しているモジュールの一つ（IPから都市を引いてくるモジュール）が既にCPANに存在しないため、現在は動かない。代替モジュールによるバージョンアップが待たれる[^5]。ただし、Perl Advent Calendar JAPAN 2011のAcmeトラックにおいて、WWWW::HostipInfoをつかって動かすハックが掲載されている[^6]。

## Acme::TestDist::Cpp::EUMM::EUCppGuess

**0.03** ([WOLLMERS](https://metacpan.org/author/WOLLMERS))

> *C++XSモジュール用のテンプレやテスト用*

　表題の通り、C++ XSモジュールの雛形やツールチェーン用のテストとして役立つ、とのこと。

## Acme::Testing

**0.002** ([BRADH](https://metacpan.org/author/BRADH))

> *テストしたら休憩しよう*

　Test::Moreを書き換えて、テストの度に15秒時間がかかるようにする。

``` perl
use strict;
use Acme::Testing;

ok 1, 'true';
is 1+1 , 2, 'add';

done_testing;
```

　↓結果

``` perl
ok 1 - true
Test halted temporarily due to BBIAB...
ok 2 - add
Running CHKDSK... Please wait.
1..2
Finalizing test...
```

　二つのテストで30秒かかる。しかし最後の1..2の出力の後にも待ちが入るので、結局45秒かかった。

## Acme::Tests

**0.03** ([GUGOD](https://metacpan.org/author/GUGOD))

> *テストの時間*

　このモジュールをインストールしようとすると、いくつかの質問が出され、全てpassしないとインストールできない。例：

``` perl
cpan> install Acme::Tests
（略）
"test_harness(0, 'inc', 'blib/lib', 'blib/arch')" t/*.t
t/00.simple.t ..
Who Invents Perl ?
  (1) Larry Nelson
  (2) Larry Wall
  (3) Larry King
  (4) Some guy with "Perl" in his name
```

## Acme::TextLayout

**0.01** ([THECRAMPS](https://metacpan.org/author/THECRAMPS))

> *テキストベースのレイアウト管理*

　下記のようにレイアウトをキャラクター別に管理する。

``` perl
# テストより抜粋
my $tl = Acme::TextLayout->new();
$tl->instantiate(text => <<'EOF');
JJJhhhhhhhhrr
AAAAAAAAAAArr
BBBCCCCCCCCCC
DDEEEEEEEEEFF
DDEEEEEEEEEFF
EOF
print $tl->left('r')); # h
```

## Acme::Text::Rhombus

**0.20** ([SCHUBIGER](https://metacpan.org/author/SCHUBIGER))

> *英数字で菱形をつくる*

　表題の通り。2018年、8年ぶりにアップデートされた。

``` perl
# ドキュメントから
use Acme::Text::Rhombus qw(rhombus);
print rhombus(
    lines   =>       15,
    letter  =>      'c',
    case    =>  'upper',
    fillup  =>      '+',
);
```

　↓

``` perl
+++++++C+++++++
++++++DDD++++++
+++++EEEEE+++++
++++FFFFFFF++++
+++GGGGGGGGG+++
++HHHHHHHHHHH++
+IIIIIIIIIIIII+
JJJJJJJJJJJJJJJ
+KKKKKKKKKKKKK+
++LLLLLLLLLLL++
+++MMMMMMMMM+++
++++NNNNNNN++++
+++++OOOOO+++++
++++++PPP++++++
+++++++Q+++++++
```

## Acme::Text::Shorten::ForTwitter

**undef** ([WOLFSAGE](https://metacpan.org/author/WOLFSAGE))

> *短いコメント推奨*

　Twitterなどの字数制限が厳しいサービス用にできるだけコメントを省略してくれる。プラグインを使って自分なりの省略ルールをつくれる。

``` perl
use Acme::Text::Shorten::ForTwitter;
my $shortener = Acme::Text::Shorten::ForTwitter->new;
say $shortener->shorten("I am happy to see you");
# I'm happy to see u
$shortener->add_rule('texting'); # 対応するルールを追加
```

## Acme::Text::Viceversa

**0.06** ([WORTHMINE](https://metacpan.org/author/WORTHMINE))

> *天地逆転*

``` perl
# ドキュメントから
首を捻ってこのドキュメントを読むべし。ディスプレイをひっくり返さないように。それはこズルいやり方だ。
```

　このモジュールを使うとascii 文字列を上下反転させる。PODファイルも head1セクションを除いて全て上下逆転しているので上記のような但し書きがついている。Changeも本文は逆転しているぞ。

``` perl
use utf8;
use Encode;
use Acme::Text::Viceversa;
my $v = Acme::Text::Viceversa->new();
my $text = "This is the Acme module!";
print encode_utf8($v->ɐsɹǝʌǝɔᴉʌ($text));
```

　　↓

``` perl
¡ǝꞁnpoɯ ǝɯɔ∀ ǝɥʇ sᴉ sᴉɥ⊥
```

## Acme::this

**0.02** ([MRUIZ](https://metacpan.org/author/MRUIZ))

> *Perlの禅*

　このモジュールをuseすると2009年にbellaireが書いた「Zen of Perl」が出力される。（http://www.perlmonks.org/?node_id=752029）

> PerlのZen
>
> 美しさは主観的。
>
> 明確さは推奨されるが、必要ではない。
>
> 単純さは善。しかし複雑さもまた善となり得る。
>
> 而してわかりにくさは悪。
>
> そのうえ冗長なのはなお悪い。
>
> 簡潔なのは長ったらしいのよりは良い。
>
> しかし読みやすさは大切だ。
>
> だからスペースを使って可読性を上げよ。
>
> そうするように命じられているからではなく。
>
> 実用性は常に純粋さを打ち負かす。
>
> 曖昧さにあっては、私の意図するところを行え。
>
> やり方は一つじゃない。
>
> あなたがMonkでもない限り、それは明らかではないかもしれないが。
>
> 裁量は全くないよりあったほうが良い。
>
> だが賢明に使われるべきだ。
>
> 単にコードが綺麗に見えるだけでは善を意味しない。
>
> 単にコードが汚く見えるだけでは悪を意味しない。
>
> CPANを通じてのコードの再利用は警笛鳴らす素晴らしきアイディアの一つだ。
>
> ――それ以上のことをやろう！

## Acme::Thoroughly::Modern::Perl

**0.004001** ([BOFTX](https://metacpan.org/author/BOFTX))

> *とんがったPerlを突き抜けて*

　useやrequireに続いて数値を指定すると、そのバージョンのPerlがもつfeatureを活用できる。このモジュールは他のモダンPerl化を行うモジュールと違って、Perlのバージョンを特定する必要がない。

``` perl
use Acme::Thoroughly::Modern::Perl;
```

　これだけでよい。内部でやっていることは、例えば現在が2014年ならばrequire 5.020　から始めて、以降　require 5.022...とevalで可能な限り延々とバージョンを上げていくということだ。

## Acme::Throw

**undef** ([SSCAFFIDI](https://metacpan.org/author/SSCAFFIDI))

> *さじ投げようか*

　クソコードでdieするようなときに、このモジュールを使うとあなたのかわりにちゃぶ台を投げてくれる。

``` perl
$ perl -MAcme::Throw broken_code.pl
(╯°□°）╯︵ ┻━┻  WHY WON'T THIS CODE WORK??!?
```

## Acme::Tie::Eleet

**1.000002** ([JQUELIN](https://metacpan.org/author/JQUELIN))

> *テキストをリート風に変換するtie変数*

　表題の通り。

## Acme::Tie::Formatted

**0.06** ([MCMAHON](https://metacpan.org/author/MCMAHON))

> *sprintf機能を持ったタイ変数*

　sprintfの機能を持ったグローバル変数\$formatを導入する。

``` perl
use Tie::Formatted;
my $number = 5.8;
print "$format{$number, "%d"}\n";
```

use時に変数名を指定すると、format以外の変数名にできる。

## Acme::Time::Asparagus

**1.15** ([RBOW](https://metacpan.org/author/RBOW))

> *野菜時計での時刻を返す*

　表題の通り。野菜時計についてはhttp://wooga.drbacchus.com/images/clock.jpg、

http://www.sushiclock.com/あたりを参照。

　他にもAcme::Time::Aubergine、Acme::Time::DimSum、Acme::Time::Donut、Acme::Time::FooClockが同梱されている。

　バージョン1.15からveggietimeというコマンドラインツールが同梱されたとREADMEにはあるが実際には同梱されていない。そのためCPAN Testersのレポートは全てUNKNOWNとなっている。

## Acme::Time::Baby

**2010090301** ([ABIGAIL](https://metacpan.org/author/ABIGAIL))

> *小さい子でもわかる形で時刻を返す*

　小さい子でもわかる形で時刻を返すbabytimeが導入される。

``` perl
use 5.010;
use Acme::Time::Baby;

say babytime;
# => The big hand is on the twelve and the little hand is on the twelve
```

多言語対応。

> en 英語（デフォルト）
>
> br ブラジル・ポルトガル語
>
> ceb セブアノ語（フィリピン）
>
> de ドイツ語
>
> de_ch スイス・ドイツ語
>
> du オランダ語
>
> es スペイン語
>
> fr フランス語
>
> hr クロアチア語
>
> it イタリア語
>
> no ノルウェー語
>
> se スウェーデン語
>
> swedish chef スウェーデンシェフ（マペットショー）
>
> warez l44+

``` perl
use Acme::Time::Baby language => 'warez';
say babytime;
# => T|-|3 bIG h4|\||) Yz 0n thE 3L3v3gn and 7|-|3 lIttlE |-|aND |S 0|\| Th3 ZE\/3n
```

　出力データがよちよち歩きの幼児がしゃべる表現であるため、本来はAcme::Time::Toddlerであるべきだが、諸般の事情でbabyになっている。

## Acme::Time::Constant

**0.001006** ([KENTNL](https://metacpan.org/author/KENTNL))

> *やった！定数時間でコードを走らせられるよ*

　どんなに時間がかかる処理を行っても、指定した秒数しか時間が経たない魔法のようなconstant_time関数を提供する。

``` perl
use Acme::Time::Constant qw(constant_time);
my $now = time;
constant_time( 1 => sub {
    for ( 0 .. 10_000_000 ) { #さらに時間のかかる処理 }
} );
say time - $now;  # 1秒しかたっていない！？

$now = time;
constant_time( 2 => sub {
    sleep(5);
} );
say time - $now; # 2秒しかたっていない！？
```

　Time::Warpというモジュールを利用することで、time関数に細工がなされている（CORE::GLOBAL::timeにTime::Warp::timeがあてられる）。

☞[Time::Warp](../03-chapter3.md#timewarp)　☞[COREとCORE::GLOBAL](../01-chapter1.md#coreとcoreglobal)

　このバージョンのChangesにはこれまでTime::Warpのバグがあったことについて「CERN[^7]を非難する」とあるのが面白い。

## Acme::Timecube

**0.01** ([LTP](https://metacpan.org/author/LTP))

> *Time Cube*

　www.timecube.com からTime Cubeの哲学と知の体系についての討論、講話、論議、学術論文、小論、解説、講演、説教、長談義、演説、論文をもたらす

（次のメソッドが利用できる：debate, discourse, discussion, dissertation, essay, exposition, lecture, preach, sermon, speech, treatise）。

Time Cubeについてはhttps://en.wikipedia.org/wiki/Time_Cube参照。

## Acme::Tiny

**0.6** ([DMUEY](https://metacpan.org/author/DMUEY))

> *TinyなAcme*

　モジュール”Acme”のTiny版。Tinyとは何か。’::Tiny’を提唱したAdam Kennedyによれば、広く普及している有用機能の一部を提供する、軽量に実装されたモジュールにつける接尾語である[^8]。

> 1.出来るだけ少ないコードで実装するべし
>
> 2.便利な機能のサブセットを実装するべき
>
> 3.少なくともメモリ使用量を10%減、理想としては100kb以下にすべし
>
> 4.CORE（標準）モジュール以外に依存してはならない
>
> 5.ひとつの.pmファイルに収めなければならない
>
> 6.少なくともPerl5.0004で動作するべき
>
> 7.正しく実装できないぐらいなら、その機能は捨てるべし
>
> 8.可能であればでかい方のモジュールと互換性を保つべし

　この他にも::Tinyにまつわる話がや記事へのリンクなど盛りだくさんで、::Tiny入門としてお勧めである（？）。

　メモリをほとんど消費せずに[^9]本家Acmeの有用な機能、VERSIONとisaを提供する。☞[Acme](../01-chapter1.md#acme)

　\$VERSIONの記述に難ありのためインデックス化されていない。

## Acme::TLDR

**0.004** ([SYP](https://metacpan.org/author/SYP))

> *長過ぎて読む気がしない*

　モジュール名を省略できるようにする。最初の実行時にインストールされているモジュールの省略形のテーブルを生成する。

``` perl
Acme::Addslashes                          => A::A
Acme::AjiFry                              => A::AjiFry
Acme::Anything                            => *undef*
Acme::AsciiArtFarts                       => A::AArtF
Acme::Bleach                              => A::B
Acme::Boom                                => *undef*
Acme::Chef                                => A::C
Acme::ChuckNorris                         => A::CN
...
Tie::IxHash                               => Tie::IxH
TimeDate                                  => TD
Tree::DAG_Node                            => T::DAG_N
Try::Tiny                                 => Try::T
```

　あとは普通にuseするだけ。

``` perl
use Acme::TLDR;
use TD; # TimeDate
```

## Acme::TOMOYAMA::Utils

**0.012** ([TOMOYAMA](https://metacpan.org/author/TOMOYAMA))

> *習作モジュール*

　引数に渡した数値の合計を返す関数sum() を提供。

☞[習作モジュールとしてのAcme](../01-chapter1.md#習作としてのacmeモジュール)

## Acme::Tools

**0.27** ([KJETIL](https://metacpan.org/author/KJETIL))

> *車輪の集大成？*

　多かれ少なかれ役に立つ関数を120以上インポートする。90年台中盤から作ったり集めたりしてるらしい。何があるかはドキュメントを参照されたし。CPANに登場以来、小まめにバージョンアップされて関数もどんどん増えている。

## Acme::Tpyo

**0.03** ([SIMCOP](https://metacpan.org/author/SIMCOP))

> *タイプニス*

　タイプミスをしてくれる。キーボードの配列の設定（shift押した場合も）やタイピストの指の太さ、酔っぱらい具合など細やかな設定ができる親切設計である。

``` perl
my $tpyist = Acme::Tpyo->new();
print $tpyist->misspell("Perl makes me more happy and I said you Hello World!");

Perl makrs me mlre hsppy and I caid you Hello World!
```

## Acme::Travigator

**undef** ([MDMONSEN](https://metacpan.org/author/MDMONSEN))

> *Travigator*

　Travigator（旅行検索エンジンか？）として行先を決めてくれるモジュールらしい。あなたの行先を教える関数travigateを提供する。返値は常に「あなたがどこに行きたいかわからない」("I am not sure where you want to go")である。

## Acme::Turing

**0.02** ([GROMMEL](https://metacpan.org/author/GROMMEL))

> *チューリングマシン*

　チューリングマシンだ。

``` perl
# ドキュメントより
$m1 = Acme::Turing->new();
$m1->init_tape(100, '0', '1'); # テープの位置と初期値
$m1->add_spec('START:0', "R:MAYBE");
$m1->add_spec('START:1', "R:IGNORE");
$m1->add_spec('MAYBE:1', "R, Ptrue:STOP");
$m1->add_spec('MAYBE:0', "R,Pfalse, R:STOP");
$m1->add_spec('IGNORE:ANY', "R,Ptrue:STOP");
$m1->run();
```

上記はこんな感じで、OR回路。

``` perl
[ ][ ][0][1][ ][ ]
       * START

[ ][ ][0][1][ ][ ]
          * MAYBE

[ ][ ][0][1][ ][ ]
             * STOP  "true"
```

## Acme::Types::NonStandard

**0.002002** ([AVENJ](https://metacpan.org/author/AVENJ))

> *非Types::Standardな型*

　Perlで型チェックをするのに便利なTypes::Standard（Type::Tinyに同梱）に準拠した、役に立たない型の詰め合わせ。

> ・ConfusingDualVar
>
> 　文字列化すると小数か数値とは別の整数値になってしまう
>
> 　dualvar（Scalar::Utilのdualvar使うと簡単につくれる）
>
> ・FortyTwo
>
> 　42（Any型を42に型強制できる）
>
> ・ProbableMemoryLeak
>
> 　循環参照を含むオブジェクト(Devel::Cycleで判定).
>
> ・ReallySparseArray
>
> 　undefだけを含む配列
>
> ・RefRefRef
>
> 　リファレンスのリファレンスのリファレンス

---

[← S](S.md) | [凡例・索引](../02-chapter2.md) | [U →](U.md)


[^1]: http://www.rubycolor.org/takahashi/ 。

[^2]: http://dic.nicovideo.jp/a/tanasinn

[^3]: http://tauday.com/

[^4]: アメリカ合衆国26代大統領セオドア・ルーズベルトの言葉

[^5]: http://cpanratings.perl.org/dist/Acme-Test-Weather

[^6]: http://perl-users.jp/articles/advent-calendar/2011/acme/25

[^7]: 欧州原子核研究機構。2000年にインターネット上に現れた自称タイムトラベラー、ジョン・タイターによるとCERNがタイムワープの方法を確立することになっている。

[^8]: 下段は下記サイトから引用、翻訳。http://www.nntp.perl.org/group/perl.datetime/2007/01/msg6584.html

[^9]: しかしまだ軽量化できるとレビューワーに突っ込まれてたりする（それに対してはドキュメントで応答している）。
