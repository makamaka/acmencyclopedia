# ２章　Acme大全：E

[← D](D.md) | [凡例・索引](../02-chapter2.md) | [F →](F.md)

## Acme::Eatemup

**0.02** ([SPROUT](https://metacpan.org/author/SPROUT))

> *リストの最後を美味しくいただく*

　表題通り。自分の前にあるリストの最後を食べる yumyum と eatemup を提供する。XSモジュール。

``` perl
print 1, 2, 3, yumyum, eatemup, 4;
# 1, 4
```

## Acme::Echo

**0.02** ([DAVIDRW](https://metacpan.org/author/DAVIDRW))

> *コダマが返るよ～*

　useしたプログラムのソースコードを出力する。色々細やかな設定が可能。FilterとPPIをいかんなく利用。

## Acme::EdError

**9.17** ([JMATES](https://metacpan.org/author/JMATES))

> *edライクなエラー処理*

\$SIG{\_\_DIE\_\_}、\$SIG{\_\_WARN\_\_}を上書きしてedのエラー処理を実現。

> edはその簡潔さで有名で、結果を表示するということがほとんどない。例えば、edがエラー検出時やセーブせずに終了してよいか確認するときに生成するメッセージは単に"?"である。（Wikipedia日本語版より[^1]）

　2013年にバージョンが0.01から一気にあがりChangesが加わった。しかしChangesの中身が「!」だけなのでどーなってるのか知らない。2014年もだいぶバージョンがあがったがChangesはやっぱり「!」だけだ。2015年もバージョンがあがったが「!」だった。

　一念発起してBackPANのファイルで過去（0.01）の差分をとってみたところ……ドキュメントが変わっていただけだった。

## Acme::Ehoh

**0.01** ([ARGRATH](https://metacpan.org/author/ARGRATH))

> *恵方。エコーではない……*

　筆者は最初Acme::Echoと見間違えて、「おいおいこれは新規じゃないだろう」とか思ってたらE\*\*HOH\*\*だった。恵方とは、縁起の良い方角で毎年かわる。恵方巻のアレだ。西暦を与えると方位角でその年の恵方を返す関数を提供する。

``` perl
say Acme::Ehoh::direction(2014); # 75
```

<img src="../media/image2.png" width="132" height="132" alt="あくめ影なし" />

右図は恵方巻を食する「まるかぶり」の図である（違）。

## Acme::ELLEDNERA::Utils

**0.04** ([ELLEDNERA](https://metacpan.org/author/ELLEDNERA))

> *習作モジュール*

　引数に渡した数値の合計を返す関数sum() とシャッフルするshuffle()を提供。

☞[習作モジュールとしてのAcme](../01-chapter1.md#習作としてのacmeモジュール)

## Acme::Elk

**1.001** ([HANENKAMP](https://metacpan.org/author/HANENKAMP))

> *Mooseが苦手な人に*

　代表的なOOプログラミング支援モジュールの一つにMooseがある。Moose（北米のヘラジカ）を利用するのが嫌な人[^2]のために、Mooseの全機能が使えるElk（欧州のヘラジカ）が登場した。

　内部的には全メソッドをimportしているだけである。ドキュメントに「既にバージョン1.00」とあるのは、当時はまだMooseが1.00になっていなかったため[^3]。　☞[Moose](../01-chapter1.md#moose)

## Acme::emcA

**0.10** ([AUDREYT](https://metacpan.org/author/AUDREYT))

> *鏡*

　useするとプログラムのコードが縦横に鏡に映したようになる。しかしコードは以前と全く同様に動きつづける。☞[Acme::Bleach](B.md#acmebleach)

``` perl
          ;use Acme::emcA esu;

;"dlroW olleH" tnirpprint "Hello World";

;"dlroW olleH" tnirpprint "Hello World";

          ;use Acme::emcA esu;
```

## Acme::Emoticarp

**0.02** ([RHOELZ](https://metacpan.org/author/RHOELZ))

> *絵文字で楽しくcarp*

　Carp::croakのエイリアスo_OとCarp::cluckのエイリアスಠ_ಠを提供する。

☞[use utf8;](../01-chapter1.md#use-utf8)

``` perl
use Acme::Emoticarp; # 自動でuse utf8相当
ಠ_ಠ “これはcluck相当”;
o_O “こちらはcrpak相当”;
```

## Acme::Enc

**0.000001** ([DMUEY](https://metacpan.org/author/DMUEY))

> *暗号化できるからといって安心してはいけない*

　任意のルーチンを指定して、useしたプログラム自身を暗号化する。☞[Acme::Bleach](B.md#acmebleach)

## Acme::EnclosedChar

**0.09** ([BAYASHI](https://metacpan.org/author/BAYASHI))

> *丸囲み文字*

　与えた文字列を丸囲みする。

``` perl
use utf8;
use Acme::EnclosedChar qw/
    enclose enclose_katakana enclose_all
    enclose_week_ja enclose_kanji enclose_kansuji
/;
binmode *STDOUT, ':utf8';
say enclose('Hello World');
say enclose_katakana('アイドルマスタ');
say enclose_week_ja('月火水木金土日');
say enclose_kanji('女優'); # ㊑などの丸囲みのある漢字
say enclose_kansuji('一二三四五六七八九');

say enclose_all('Acme大全2015');
# それぞれ下記のような出力
Ⓗⓔⓛⓛⓞ Ⓦⓞⓡⓛⓓ
㋐㋑ド㋸㋮㋜㋟
㊊㊋㊌㊍㊎㊏㊐
㊛㊝
㊀㊁㊂㊃㊄㊅㊆㊇㊈
Ⓐⓒⓜⓔ大全②⓪①⑤
```

## Acme::eng2kor

**undef** ([AANOAA](https://metacpan.org/author/AANOAA))

> *翻訳*

　Googleを利用して翻訳する。デフォルトでは英語を韓国語にするが、srcとdstを指定することで他の言語間での変換が可能。

``` perl
use Acme::eng2kor;
binmode STDOUT, ':encoding(utf-8)';
my $app = Acme::eng2kor->new( src => 'en', dst => 'ja' );
$app->translate('hello');
print $app->translated; # => こんにちは
```

　eng2korというユーティリティも同梱している。このディストリは役に立つよう思えるが、Acmeでいいのだろうか？

## Acme::ESP

**1.002007** ([TYEMQ](https://metacpan.org/author/TYEMQ))

> *エスパー*

　文字列に本当の考え植え付けたり、読み取ったり。

``` perl
use Acme::ESP;
my $string= "まあ素敵なプレゼント！";

$string.oO( "センスないな～" );

print $string;        # "まあ素敵なプレゼント！"
print $string.oO{};    # "センスないな～"
```

## Acme::EvaTitlenize

**0.01** ([SAISA](https://metacpan.org/author/SAISA))

> *エヴァンゲリオンのタイトルのような感じに*

　アニメ「新世紀エヴァンゲリオン」各回で登場するタイトル風に文字列を変換。

``` perl
use Acme::Everything;
use utf8;
my @strs = qw/みんな大好き Acmeモジュール/;
my $titlenized = Acme::EvaTitlenize::lower_left(@strs);
   $titlenized = Acme::EvaTitlenize::upper_right(@strs);
```

eva-titlenizeというコマンドラインツールが同梱している。

``` perl
$ eva-titlenize 見知らぬ 変数
見
知
ら
ぬ変数

$ eva-titlenize -u 見知らぬ 変数
見知らぬ変
　　　　数
```

## Acme::Everything

**1.01** ([ADAMK](https://metacpan.org/author/ADAMK))

> *Acme::Anythingと間違えないように*

　ありとあらゆるCPANモジュールのありとあらゆるメソッドを、必要に応じて動的にロードしてくれる。Class::AutouseとCPANPLUSを利用。

``` perl
use Acme::Everything;
Any::Module->any_method; # 無ければCPANからとってくる
```

## Acme::Evil

**0.003002** ([MGV](https://metacpan.org/author/MGV))

> *evil bitでセキュアに*

　RFC 3514のコンセプトをPerlで実装したもの。RFC 3514はIPパケットの3ビットのフラグ領域のうち未使用部分をevil bitとして定義している。

　悪意のあるパケットにこのevil bitを立てることで、ファイアウォール側は「悪意のあるパケット」を簡単に取り除ける[^4]。

　このディストリビューションに同梱のevilプラグマをuseすることで、他のno evilなモジュールからそのモジュールを呼び出せなくする。

``` perl
package AcmeEvilFoo;
use evil;

package AcmeEvilBar;
no evil ':strict';

=> Cannot load evil module when "no evil ':strict'" is in effect at AcmeEvilFoo.pm
```

## Acme::ExceptionEater

**0.000001** ([KYLE](https://metacpan.org/author/KYLE))

> *おいしく頂きました*

　このモジュールのオブジェクトがeval内でdieしたエラーを食べてくれる。

``` perl
use Acme::ExceptionEater;
eval {
    my $ee = Acme::ExceptionEater->new();
    die '......てなわけでエラーになったのよ';
}; # $@は$eeが食べちゃったので空っぽ。
```

## Acme::EyeDrops

**1.62** ([ASAVIGE](https://metacpan.org/author/ASAVIGE))

> *一見の価値有り*

　Perlのコードを美しい絵や図形に変換する。文字とか数字は使わない。

``` perl
use Acme::EyeDrops qw(sightly);
print sightly( {
    Shape       => ‘kangaroo’,
    SourceFile  => 'hello.pl', Regex => 1
} );
# hello.pl
print “Hello World\n”;
```

　↓出力結果

``` perl
                                    ''=~('('.'?'
                                .'{'.('`'|'%').('['
            ^+  '-')         .('`'|'!').('`'|',').'"'
        .('['^'+')          .('['^')').('`'|')').("\`"|
     '.').("\["^          '/').('{'^'[').'\\'.'"'.(('`')^
'(').('`'|'%').(        '`'|',').('`'|',').('`'|'/').("\{"^
'[').('{'^',').('`'|'/').('['^')').('`'|',').('`'|'$').'\\'.
    '\\'.('`'|'.').'\\'.'"'.';'.('!'^'+').('!'^'+').'"'.('}').
           ')');$:='.'^'~';$~='@'|'(';$^=')'^'[';$/='`'|"\.";$,=
            '('^'}';$\='`'|'!';$:=')'^'}';$~='*'|'`';$^='+'^'_';$/
              ='&'|'@';$,='['&'~';$\=','^'|';$:='.'^'~';$~='@'|"\(";
                $^=')'^'[';$/='`'|'.';$,='('^'}';$\='`'|  '!';$:="\)"^                  (
                 '}');$~='*'|'`';$^='+'^'_';$/='&'|'@'      ;$,='['&'~';               $\
                   =','^"\|";   $:='.'^'~';$~='@'|'('          ;$^=')'^"\[";         ($/)
                        ='`'|     '.';$,='('^"\}";                $\='`'|'!';$:=')'^'}';
                         ($~)     ='*'|"\`";$^=                       '+'^'_';$/='&'|
                          '@'     ;$,="\["&                                  '~'
                           ;$\ =( (','))^
                             ((   '|'));
                                 $:='.'
                                ^"\~";
                                $~='@'
                               |'(';$^
                             =')'^'['
                         ;$/="\`"|
                     ('.');$,=
                 '('^"\}";
                $\='`'|
              '!';#;
```

　変換用スタイルには以下のように多数のものが同梱されている。

a "a"の水平バナー

acme Perl/Parrot/Ponieのハッカーにしてオレンジを愛する現代芸術家

adrianh Perl QAのエキスパート

alien エイリアン

alpaca アルパカ

autrijus Pugs作者

baghdad コミカル・アリ（アル＝サハフ）

beer ビールグラス

bighorn ビッグホーン

bleach "use Acme::Bleach;"垂直バナー

bottle ビール瓶

bottle2 bottle簡略バージョン

bottle3 シャンパングラスとシャンパン

bra ブラジャー

buffy "Buffy"垂直バナー

buffy2 Buffyの天使のような顔

buffy3 ポニーに乗ったBuffy

buffy4 "Buffy"水平バナー

camel ヒトコブラクダ

camel2 ヒトコブラクダ (use.perl.orgから)

camel3 London.pmのロンドン動物園のフタコブラクダ

campm "cam.pm"水平バナー

candle クリスマスキャンドル

china1 「天増歳月人増寿　春満乾坤福満門」

coffee コーヒーカップ

cricket クリケット

damian ダミアン（名前空間Acmeは彼の失敗の結果）

dan parrotの作者

debian Debianロゴ

dipsy 『テレタビーズ』のディプシー（イギリスの幼児向け番組のキャラ）

eugene Perlゴルフのチャンピオン

eye 目

flag_canada カナダの国旗

gelly YAPC::Europe 2003の全セッションで注目されたスピーカー

golfer ゴルファー

halloween 箒に乗った魔女

heart ハートマーク

heart2 ハートマーク

hipowls フクロウのつがい

japh JAPH（1988年にRandal L Schwartzが発案）

jon Perl 6開発

jon_oxer Linux Australiaの大立者

kangaroo カンガルー

kansai_pm Kansai.pmのマスコット（虎）

kermit カーミット（セサミストリートのカエルのキャラ）

koaladile コアラダイルとワニの合成（Perl QAの非公式マスコット[^5]）

larry ラリー・ウォール

larry2 ラリー・ウォールの戯画

llama リャマ

london london.pm系

map_australia オーストラリアの地図

map_italy イタリアの地図

map_japan 日本の地図

map_uk イギリス及びアイルランドの地図

map_world1 世界、アジア視点

map_world2 世界、アフリカ視点

map_world3 世界、アメリカ視点

merlyn Randal L Schwartz

mongers Perl Mongersのロゴ

moose ヘラジカ

moosecamel ヘラジカとラクダ

mosquito 蚊

music 音符

naw 腕相撲 (YAPC::Europe 2002)

opera Opera browserのロゴ

panda パンダ

parrot オウム

pgolf Perl Golfのロゴ

pony "Pony"水平バナー

pony2 ポニー

pugs "Pugs"の水平バナー

pugs2 パグ犬

riding "riding"の水平バナー

rose バラ

santa ゴルフをするサンタ

santa2 プレゼントを運ぶサンタ

saturn 土星

schwern Schwern is my bitch

schwern2 Schwern（is my bitch無し版）

simon シモン（parrotの発案者）

smiley スマイル

smiley2 べろべろばあ

smiley3 悲しい顔（なんでsmilleyなの？）

smiley4 もうひとつの悲しい顔

snow 雪の結晶

spider 蜘蛛（タランチュラ）

spoon 木製のスプーン

thumbsup 親指を立ててるの図

tonick Ton Hospelと \`/anic

tpr "The Perl Review"の垂直バナー

uml UMLダイアグラム

undies 一対のパンツ

window 窓

writing_perl キャメルスタイルのPerl

yanick \`/anickの頭の戯画

yanick2 TPR02で\`/anickが口にしたこと（長い）

yanick3 yanick2の絵入りバージョン（"head"の部分が絵になった）

yanick4 yanick簡易バージョン

---

[← D](D.md) | [凡例・索引](../02-chapter2.md) | [F →](F.md)


[^1]: http://ja.wikipedia.org/wiki/Ed 2009年7月11日の時点

[^2]: 現実問題として、ロードが非常に重たい等の理由で使用を忌避する人もいる。

[^3]: Moose 1.00リリースの一週間ほど前。

[^4]: 2003年4月1日のジョークRFCである。

[^5]: http://perl-qa.hexten.net/wiki/index.php/Koaladile
