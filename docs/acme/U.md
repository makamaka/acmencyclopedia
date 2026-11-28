# ２章　Acme大全：U

[← T](T.md) | [凡例・索引](../02-chapter2.md) | [V →](V.md)

## Acme::Uenicoede

**0.051** ([SCHWIGON](https://metacpan.org/author/SCHWIGON))

> *どこまでUnicodeが効くのか？*

　use utf8がどこまで効くのかという問題関心のためにつくられたモジュール。本当の名前はAcme::Ünicöde。とりあえず無事PAUSEサーバ上にはあがっていて、search.cpan.orgでもhttp://search.cpan.org/dist/Acme-Uenicoede/から閲覧できる。しかしインデックス化には失敗している。

``` perl
use utf8;
use Acme::Ünicöde;
Acme::Ünicöde::hello_wörld();
```

　cpanmを使ってインストールする場合には下記のようにやると良い。

``` perl
cpanm SCHWIGON/acme-unicode/Acme-Uenicoede-0.0501.tar.gz
```

## Acme::Ukrop

**0.03** ([KARASIK](https://metacpan.org/author/KARASIK))

> *Ukropのパーサー*

　Ukropが何なのかはわからなかった。ウクライナ語をPerlのコードに変換するようだ。

## Acme::Umlautify

**1.07** ([BENNIE](https://metacpan.org/author/BENNIE))

> *ウムラウトを付ける*

　与えた文字にウムラウトをつける。

``` perl
print umlautify('You are my sunshine.');
# => Yöü ärë mÿ sünshïnë.
```

　上記は古いバージョン。現在ではさらにウムラウトに磨きがかかった。

``` perl
print umlautify('You are my sunshine.');
# => Ÿöü är̈ë m̈ÿ s̈ün̈s̈ḧïn̈ë.̈
```

　ドキュメントもこの調子でウムラウトだらけである。

## Acme::Undead

**0.03** ([LIKK](https://metacpan.org/author/LIKK))

> *奴らは死なない*

　アンデット。ゾンビやらゴーストやら……要するに、既に死んでいるので、もう死なない存在。というわけで、このモジュールにより die しなくなる。また、アンデットは寝ないので sleep も無効になる。しかし bless で浄化される。

　なお、このモジュールを使用すると終了時にゾンビプロセスとなる。ドキュメントに書かれていないので筆者は試して大変驚いた……！

``` perl
use Acme::Undead;

die('undead is not die'); # die しない

sleep(3); # sleep しない

bless(); # die!

no Acme::Undead; # これしておかないとゾンビプロセスになる
```

## Acme::Unicodify

**1.202110** ([JMASLAK](https://metacpan.org/author/JMASLAK))

> *UNICODE的な*

　ascii文字列をUNICODE的な特徴を持ったものに変換する。Perl 5.22が必要。

``` perl
Acme::Unicodify->new()->to_unicode('abc');
# => ɑвc̊（\N{U+251}\N{U+432}\N{U+63}\N{U+30A}）
```

## Acme::UNIVERSAL::cannot

**0.01** ([BOBTFISH](https://metacpan.org/author/BOBTFISH))

> *UNIVERSAL::canの逆バージョン*

　UNIVERSAL::canがメソッドが存在するかをチェックするのに対して、このモジュールは存在しないことをチェックする。

　Acme::LOLCATにはhazが導入されるのにhasがない、ということを示すためにつくられた。そのため、最新のAcme::LOLCATではhasも使えるようになっている。☞[Acme::LOLCAT](L.md#acmelolcat)

``` perl
use Acme::UNIVERSAL::cannot;
use Acme::LOLCat;
Acme::LOLCat->cannot('has');
```

## Acme::UNIVERSAL::can::t

**0.001** ([TOBYINK](https://metacpan.org/author/TOBYINK))

> *UNIVERSAL::canの逆バージョン*

`　Foo->can’t` とできる以外は Acme::UNIVERSAL::cannot と同じである。

☞[Acme::UNIVERSAL::cannot](#acmeuniversalcannot)

## Acme::UNIVERSAL::new

**0.01** ([CHROMATIC](https://metacpan.org/author/CHROMATIC))

> *汎用newメソッド*

　引数を渡しさえすれば自動的にnewしてオブジェクトを返してくれる。シンボルテーブルからランダムに（newメソッドがある）パッケージ名を選び、ランダムなリファレンスオブジェクトとして返してくれる[^1]。

``` perl
use Acme::UNIVERSAL::new;
use Foo;
my $foo = UNIVERSAL::new( 'Foo' ); # Fooとは限らない
```

## Acme::Urinal

**1.0** ([HANENKAMP](https://metacpan.org/author/HANENKAMP))

> *両サイド空いてるところに行くよね*

``` perl
use Acme::Urinal;
my $urinal = Acme::Urinal->new(8);

for ( 1 .. 8 ) {
  say scalar $urinal->pick_one; # 1 3 5 7 2 4 6 0
}

$urinal->leave(3);
$urinal->leave(4);
say scalar $urinal->pick_one; # 4

$urinal->leave(2);
$urinal->leave(1);
say scalar $urinal->pick_one; # 2
```

　男子トイレの小便器を使う順番をエミュレートする。仕組みであるが端から0, 1 ... と番号をつけるとして

> ・可能な限り両サイド誰も使ってない若い番号の便器を選ぶ
>
> ・それがダメなら小さい番号の隣が空いている若い番号の便器を選ぶ
>
> ・それがダメなら大きい番号の隣が空いている若い番号の便器を選ぶ
>
> ・それがダメなら端っこ以外の若い番号の便器を選ぶ
>
> ・最終的に空いている便器を選ぶ

　なお、ある便器の現在の状態を知るためにlookというメソッドが用意されている。大抵このような用途のメソッド名にはpeekが使われることが多いが、小便器を使ってる人をpeekすると大変まずいのでこのような名前になっている。

## Acme::URL

**0.01** ([DRAEGTUN](https://metacpan.org/author/DRAEGTUN))

> *裸のワードでHTTPリクエストを発行する*

　　このモジュールをuseすると、httpで始まるURLをコードに直書きできるようになる。そのアドレスのコンテンツは直ちにLWP::Simple::getで取得される。

``` perl
perl -MAcme::URL -e"print http://www.donzoko.net/gakuya/"
```

　内部ではDevel::Declareを利用しており、上記は実際には下記を意味する（http()はLWP::Simple::getを呼び出す）。

``` perl
print http( 'http://www.donzoko.net/gakuya/' );
```

## Acme::URM

**0.02** ([CYGA](https://metacpan.org/author/CYGA))

> *unlimited register machineのエミュレーション*

　よくわかんないや。表題の通りであろう。

## Acme::use::strict::with::pride

**0.04** ([NWCLARK](https://metacpan.org/author/NWCLARK))

> *useしたモジュールに強制的にstrict, warningsをつける*

　useしたモジュールの先頭行にuse stirct;とuse warnings;を加える。@INCに仕掛けをして実現。

``` perl
use Acme::use::strict::with::pride;
use NostrictModule; # 何であれ、use strict; use warnings;
```

## Acme::UseStrict

**1.235** ([TOBYINK](https://metacpan.org/author/TOBYINK))

> *ECMAScript 5のstrictモード*

　JavaScript（ECMAScript 5）に導入されたstrictモードの構文をPerlに導入する。JavaScript同様"use strict";と書くことでuse strictされる。

``` perl
use Acme::UseStrict;

sub foo {
    "use strict";
    ...
}
```

## Acme::USIG

**1.04** ([RCLAMP](https://metacpan.org/author/RCLAMP))

> *strictを放埒にする*

　strictが実はずぼらであることを示す。

``` perl
use Acme::USIG;
use strict is gay;
$foo = 1;
print $Foo;
```

上記はエラーにならない。途中で下記のようにするといつものstrictにもどる。

``` perl
use strict is cool;
```

　ところで、is gay、is coolの部分だが、関数名はgay::is, cool::isであり、間接オブジェクト記法を使っている。

## Acme::UTOPIA::Utils

**0.03** ([UTOPIA](https://metacpan.org/author/UTOPIA))

> *習作モジュール*

　引数に渡した数値の合計を返す関数sum()を提供。特筆すべきこととして、畳み込み関数foldを実装しており、foldを使ってsumが実装されている！

``` perl
fold { $a + $b } 0.0, @_
```

上記のように実装されていれば良かったのだが、実際には

``` perl
fold { $a * $b } 0.0, @_
```

となっており、何を渡しても0が返る……　しかもテストファイルではちゃんと総和をとることを前提にしているためPASSしない。

☞[習作モジュールとしてのAcme](../01-chapter1.md#習作としてのacmeモジュール)

---

[← T](T.md) | [凡例・索引](../02-chapter2.md) | [V →](V.md)


[^1]: なので、XSモジュールの場合などはさくっとクラッシュする。
