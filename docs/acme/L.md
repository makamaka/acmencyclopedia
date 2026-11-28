# ２章　Acme大全：L

[← K](K.md) | [凡例・索引](../02-chapter2.md) | [M →](M.md)

## Acme::Labs

**1.1** ([PLATO](https://metacpan.org/author/PLATO))

> *世界征服計画*

　useしたプログラムを、ピンキーとブレインによる企みへと書き換える。しかしプログラムは以前と同様に動作する。☞[Acme::Bleach](B.md#acmebleach)

``` perl
use Acme::Labs;
print "Hello World\n";
```

　　↓

``` perl
use Acme::Labs;

BRAIN:	"Pinky, are you pondering what I'm pondering?"
PINKY:	"I think so, Brain, but if Jimmy cracks corn, and no one cares, why does he keep doing it?"
 zort eGAD ZORt zOrt egAD " narF ZOrT zoRt zoRt Zort  PoiT Zort eGAD zoRt zoRT\ zOrt";
```

　ピンキーとブレインはアメリカのカートゥーンアニメAnimaniacsのキャラクターでAcmeラボに出没し世界征服を企む。

## Acme::Lambda

**0.03** ([NELHAGE](https://metacpan.org/author/NELHAGE))

> *λ…*

　ラムダ式を提供する。単にサブルーチンリファレンスを受けて返しているだけ。

``` perl
my $square = lambda { $_ * $_ };
print $square->(2); # 4
```

use utf8すれば、lambdaと同等のλが使える。☞[use utf8;](../01-chapter1.md#use-utf8)

``` perl
use utf8;
my $cube = λ { $_ * $_ * $_ };
print $cube ->(2); # 8
```

## Acme::Lambda::Expr

**0.01** ([GFUJI](https://metacpan.org/author/GFUJI))

> *λ…λ…*

　ラムダ計算を可能に。Readonlyなオブジェクト\$x, \$yなどがインポートできる。

``` perl
use Acme::Lambda::Expr qw(:all);
my $f = $x * 2 + $y;
print $f->(20, 2);
my $g = curry $f, $x, 4;
print $g->(19);    # 19 * 2 + 4 = 42
```

## Acme::landmine

**1.00** ([DAVIDNICO](https://metacpan.org/author/DAVIDNICO))

> *変数は爆発だ*

　値をセットするとcroakするtie変数。

``` perl
use strict;
use Acme::landmine; # crucial, this line
tie my $foo, "Acme::landmine" => "set a value";
$foo = 1;

set a value at (eval 2) line 3
       Acme::landmine::STORE('Acme::landmine=SCALAR(0x1870d1c)', 1) called at l
andmine.pm line 4
```

## Acme::LastWords

**0.002** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *最期の言葉*

　このモジュールから生成されたオブジェクトはDESTROYされるときに有名人の最期の言葉をprintする。

> ジョセフ・ライト、ラファエル、グスタフ・マーラー、ベッシー・スミス、
>
> フランク・シナトラ、ジョージ・オーウェル、マーガレット・サンガー

……どういう基準で選んでいるのだろう？

## Acme::Laugh

**0.000005** ([POLETTIX](https://metacpan.org/author/POLETTIX))

> *笑う門には福来たる*

　笑い声（テキスト）を返すlaughを提供。

``` perl
use Acme::Laugh qw( laugh );
print laugh(5); # => buauAwaUeuAh
print laugh(50);
# => WAHWEWahWAuAWEUAhwehWEwauEHEHeuaHehWAWEhAHWAUAUAWe
#    HUAwAHeHUawAwEWeHeHeHWeHWahUEWahuEhawAUAHEwahWEUEh
#    uAHuAwahEHuAHWaue
```

## Acme::LAUTER::DEUTSCHER

**1.02** ([IAN](https://metacpan.org/author/IAN))

> *出力をドイツ語に*

　Lingua::TranslateとPerlIO::viaを使って、出力内容をドイツ語に変換する。

``` perl
use PerlIO::via::LAUTER_DEUTSCHER;
binmode STDOUT, ':via(LAUTER_DEUTSCHER)';
print "I love you.";
```

　↓出力

``` perl
ICH LIEBE DICH!
```

　全部大文字になってエクスクラメーションマークがつく。

## Acme::LeetSpeak

**0.01** ([JMADLER](https://metacpan.org/author/JMADLER))

> *leet語に変換*

　与えたテキストをleet語[^1]に変換するleet()を提供。

``` perl
use Acme::LeetSpeak;
print leet( "leet speak" ); # |3ET 5p3A|<
```

## Acme::Lelek

**1.003** ([PACMAN](https://metacpan.org/author/PACMAN))

> *AH LELEK LEK LEK LEK LEK[^2]*

　与えた文字列をAH LELEK LEK LEK LEK LEK...という感じのものにencode/decodeする。

``` perl
use Acme::Lelek;
my $lek = Acme::Lelek->new;
my $encoded = $lek->encode("LOL");
# "AH Le lEk Lek lek lEK LEK LeK leK lEK"
my $original = $lek->decode($encoded);
```

## Acme::Letter

**0.01** ([CARMARK](https://metacpan.org/author/CARMARK))

> *美しい文字*

　アルファベットとコロン、ドットをレタリングする。

``` perl
use Acme::Letter;
$letter = Acme::Letter->new();
$letter->printString('Hello Acme');
```

　　↓返り値

``` perl
 _   _ _____ _     _      _____       _     _____ _      _ _____
| | | |  ___| |   | |    /  _  \     / \   /  ___|  \  /  |  ___|
|_|_|_| |__ | |   | |   |  / \  |   / _ \ |  /   | |\\//| | |__
| | | | |___| |___| |___|  \ /  |  / ___ \|  \___| | \/ | | |___
|_| |_|_____|_____)_____)\_____/  /_/   \_\\_____|_|    |_|_____|
```

　まだ数字は対応していないので自分で描いてくれとのこと。なお、ドキュメントにはprintLetterというメソッドがあることになっているが、実装されていない。

## Acme::Lexical::Thief

**0.002** ([TOBYINK](https://metacpan.org/author/TOBYINK))

> *とんでもないものを盗んでいきました*

　呼び出し元のサブルーチン内のレキシカル変数（my 宣言されてるやつ）を読み書きするためのsteal()を提供する。☞[PadWalker](../01-chapter1.md#padwalker)を利用。

``` perl
use Acme::Lexical::Thief;

sub greet {
   my $name = shift;
   greet_verbally();
   print $name; # ヤツはとんでもないものを盗んでいきました
}

sub greet_verbally {
   steal $name;  # greet()の$nameを取得！
   print "Hello $name\n";
   $name = "ヤツはとんでもないものを盗んでいきました"
　　# greetの$nameの内容が書き換わる！
}
```

　steal()に書かれた変数は実はour宣言された変数扱いになっている。stealの最初引数に数値を与えると、呼び出し元のレベルを遡る。　☞[変数宣言](../01-chapter1.md#変数宣言)

## Acme::Licence

**1.0** ([DCANTRELL](https://metacpan.org/author/DCANTRELL))

> *簡単にライセンス設定*

　ライセンス文を埋め込みを助ける。ライセンスはgpl, artistic, null（public domain）から選べる。独自ライセンスも設定できる。

``` perl
# your_app.pl
use Acme::Licence licence => 'artistic';
...

perl your_app.pl --licence
# STDERRにartisticライセンスが出力される
```

## Acme::LifeUniverseEverything

**0.02** ([ROSULEK](https://metacpan.org/author/ROSULEK))

> *生命、宇宙、そして万物についての答え*

　6×9を計算すると、正しく42を返す。

``` perl
use Acme::LifeUniverseEverything;
print 6*9; # 42
```

　☞[Acme::Test::42](T.md#acmetest42)　☞[42](../01-chapter1.md#42)

## Acme::Lingua::EN::Inflect::Modern

**0.007** ([RJBS](https://metacpan.org/author/RJBS))

> *Lingua::EN::Inflectをより現代的にする*

　Lingua::EN::Inflectは英単語の単数形を複数形に変えるのに役立ちモジュールだが、現代的用法に合致しない場合がある。このモジュールはそれを正す、とある。

## Acme::Lingua::NIGERIAN

**1.0** ([JWALT](https://metacpan.org/author/JWALT))

> *ナイジェリアの手紙風にPerlを書けるようにする*

　下記の対応でプログラムをナイジェリアの手紙風に書き換える。ナイジェリアの手紙とは スパムメールなどで見られるマネーロンダリングを口実にした詐欺の一種。ソースフィルタ使用。

``` perl
DEAR SIR,                ... use strict;
I AM someone or another; ... use warnings;
TRANSFER_DISCREETLY      ... print
SWISS_BANK_ACCOUNT       ... STDOUT
any amount MILLION       ... 0
```

　（上記を踏まえると下記のようになる）

``` perl
use Acme::Lingua::NIGERIAN;

DEAR SIR,

I AM THE SON OF LATE PRESIDENT ONE-OR-THE-OTHER OF NIGERIA.

TRANSFER_DISCREETLY SWISS_BANK_ACCOUNT "H!!!ELLO N!!!IGERIA\N";

TRANSFER_DISCREETLY SWISS_BANK_ACCOUNT US$17 MILLION;
```

　↓

``` perl
Hello Nigeria
0
```

　なお、このモジュールのライセンスは"THIS MODULE MAY BE MASS-EMAILED UNDER THE SAME TERMS AS PERL ITSELF."（このモジュールはPerlと同じ条件で大量メール送信してよい）となっている[^3]。

## Acme::Lingua::Strine::Perl

**0.54** ([SIMONW](https://metacpan.org/author/SIMONW))

> *オーストラリア訛り*

　ソースフィルタにより、偉大なPerlハッカーDamian ConwayっぽくPerlを書けるようにする。作者によるとサンディエゴのp5pの集会でのRon Kimballの寸劇に影響を受けて作ったとある。

## Acme::Lingua::ZH::Remix

**0.99** ([GUGOD](https://metacpan.org/author/GUGOD))

> *中国語センテンス生成*

　中国語版lipsum生成。

## Acme::List::CarCdr

**0.01** ([JMATES](https://metacpan.org/author/JMATES))

> *car, cdr, cadr, cddr…*

　LISP系の言語でおなじみのcar（リストの先頭の要素を返す）とcdr（リストの先頭以外の要素を返す）を提供する。加えて2番目以降の要素の先頭を返すcadr、2番目以降の要素の先頭以外の要素を返すcddr……等、cとrの間にaかdが最大704個挟まれたメソッドが提供される（最初にLISPが実装されたIBM 704に因んでる）。

``` perl
use Acme::List::CarCdr;
my $list = Acme::List::CarCdr->new;

my @list = qw/
  春香 千早 雪歩 やよい 律子 伊織 あずさ 亜美 真美 真 美希 響 貴音
/;

say $list->car(@list); # 春香
say $list->cdr(@list); # 千早 .. 貴音
say $list->cadddddddddr(@list); # 真

my @shiny_festa = (
    [qw/春香 千早 あずさ 律子/],
    [qw/やよい 伊織 響 亜美 真美/],
    [qw/美希 真 雪歩 貴音/],
);

say $list->cadaddr(@shiny_festa); # 真
```

## Acme::Llama

**0.01** ([ALYX](https://metacpan.org/author/ALYX))

> *生け贄のリャマ*

　Perl神に捧げるリャマへのインターフェスである。エサを与え（feed）、遊んでやり（play）、昼寝をさせ（nap）最後に捧げる(sacrifice)。リャマが喜んでいないと神は満足せずコードはdieする。捧げる神を間違えるとやっぱりdieする。

　\$VERSION指定がないためインデックスではundef扱いであるが、Makefile.PL等には0.42とあるのでそちらに準拠した。

``` perl
use Acme::Llama;

my $llama = Acme::Llama->new;
$llama->feed; $llama->feed;
$llama->feed; $llama->feed;
$llama->feed; $llama->feed;
$llama->feed; $llama->feed;
$llama->feed;
$llama->play;
$llama->nap;
$llama->sacrifice( TO => 'perl gods');
```

　困ったことにこのモジュールはそこら中でコードが間違っている。警告が出る上に、どう頑張ってもリャマが満足することはない。意図的かどうかは不明。

　なぜか今年0.01にバージョンダウンしたが、中身は☞[Acme::Moose](M.md#acmemoose)である。

　なお、Acme Llama Ranchというサイト[^4]が実在する。

## Acme::Locals

**0.001001** ([ASKSH](https://metacpan.org/author/ASKSH))

> *PythonとRubyの変数展開を模倣する関数を提供*

　PythonとRubyの変数展開を模倣するいくつかの関数を提供する。内部的ではPadWalkerをばりばり使っている。

``` perl
# Python形式
use Acme::Locals qw(-python :all);
sub foo {
    my ($x, $y) = ( 10, 10 );
    printx '%(x)d %(y)d hello', locals();
}
# Ruby形式
use Acme::Locals qw(-ruby :all);
sub bar {
    my ($x, $y) = ( 10, 10 );
    printx'#{x} #{y} hello';
}
```

## Acme::LOLCAT

**0.000005** ([KCOWGILL](https://metacpan.org/author/KCOWGILL))

> *LOLCAT風変換*

　与えられたテキストをlolcat[^5]風に変換する関数を提供する。

☞[Acme::UNIVERSAL::cannot](U.md#acmeuniversalcannot)も参照。　☞[Acme](../01-chapter1.md#acme)::ICHC::Lolcats

``` perl
use Acme::LOLCAT;
print translate( "You can speak like a lolcat!" );
# => YOO CAN SPEKK LIEK LOLCAT!
```

## Acme::LookOfDisapproval

**0.007** ([ETHER](https://metacpan.org/author/ETHER))

> *しかめっ面でwarn*

　warn相当の関数ಠ_ಠを与える。　☞[use utf8;](../01-chapter1.md#use-utf8) 　☞[Acme::Emoticarp](E.md#acmeemoticarp)

``` perl
use Acme::LookOfDisapproval;
ಠ_ಠ "むすっ";
```

## Acme::Loopy

**0.004** ([TOBYINK](https://metacpan.org/author/TOBYINK))

> *無限ループを提供*

　while (1) 相当のループブロックloopを提供する。lastで明示的にロープを抜けるしかない。同等の機能を提供するモジュールにSyntax::Feature::Loopがある。☞[Keyword::Simple](../01-chapter1.md#keywordsimple)の実験。

``` perl
use Acme::Loopy;
my $count = 0;
loop { # ひたすらループする
        last if $count++ > 3;
        print ${^LOOP}, "\n"; # カウンタとして提供される
}
```

## Acme::Lou

**0.04** ([TOMITA](https://metacpan.org/author/TOMITA))

> *ルー語変換*

　与えた日本語のテキストをルー語[^6]に変換する。Text::Mecabist（Text::MeCab）で形態素解析して、同梱の変換テーブルに基づいて変換している。

``` perl
use utf8;
use Acme::Lou;
my $lou = new Acme::Lou;
$lou->translate("考えておく"); # シンクアバウトしておく
```

## Acme::LSD

**0.04** ([CONTRA](https://metacpan.org/author/CONTRA))

> *標準出力をサイケデリックに*

　幻覚剤LSDを決めたがごとく、標準出力へのアウトプットが サイケデリックに！　文字の色が変わるだけでなく背景色の方が変わったりもして、そりゃぁカラフル。なお、全ての文字は小文字になり、記号はスペースに変換される。

``` perl
perl -MAcme::LSD -e'print "Hello World!"'
```

<img src="../media/image4.png" width="165" height="30" />

　説明には CORE::GLOBAL::print を上書すると書いてあるが、実際には STDOUT を tie して割り込み処理をしている。☞[CORE::GLOBAL](../01-chapter1.md#coreとcoreglobal)　☞[tie変数](../01-chapter1.md#tie変数)

## Acme::Lvalue

**0.03** ([MAUKE](https://metacpan.org/author/MAUKE))

> *組み込み関数のlvalue化*

　組み込みの関数をlvalue化する。☞[lvalue](../01-chapter1.md#lvalue)

``` perl
use 5.016;
use Acme::Lvalue qw(:builtins)
my $x;
sqrt($x) = 3;
print $x; # => 9
reverse($x) = 'edcba';
print $x; # => 'abcde'
```

　対象となる関数はchr, cos, defined, exp, hex, length, log,oct, ord, quotemeta, reverse, sin, sqrtである。

---

[← K](K.md) | [凡例・索引](../02-chapter2.md) | [M →](M.md)


[^1]: ネットで使われるアルファベット表記。"leet speak" =\> "l33t sp34k" など

[^2]: AH LELEK LEK LEK LEK LEK ( OFICIAL ) http://www.youtube.com/watch?v=E1AC_k9izjY

[^3]: http://googlewhacks.blogspot.com/2007_07_01_archive.html を読むまでこのライセンス部分については気づかなかった。

[^4]: http://www.acmellamas.com/

[^5]: おかしな英語のキャプションをつけた猫の画像

[^6]: 日本のコメディアン、ルー大柴が使う英語混じりの独特な話し方。
