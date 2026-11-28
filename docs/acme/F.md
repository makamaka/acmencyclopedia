# ２章　Acme大全：F

[← E](E.md) | [凡例・索引](../02-chapter2.md) | [G →](G.md)

## Acme::Filter::Kenny

**1.01** ([ALGERNON](https://metacpan.org/author/ALGERNON))

> *サウスパーク*

　useするとSouth Park（アメリカのR指定コメディ）の登場人物Kennyが話す言葉で書かれたコードをPerlに変換するソースフィルター。

## Acme::FIREXFLY::Utils

**0.04** ([FIREXFLY](https://metacpan.org/author/FIREXFLY))

> *習作モジュール*

　引数に渡した数値の合計を返す関数sum()を提供。"Intermediate Perl" の21章の課題から。　☞[習作モジュールとしてのAcme](../01-chapter1.md#習作としてのacmeモジュール)

## Acme::FishFarm

**1.01** ([ELLEDNERA](https://metacpan.org/author/ELLEDNERA))

> *養魚場のシミュレーション*

　養魚場をシミュレートする一連のモジュールとなっている。色々凝っていて Acmeモジュールらしからぬ感じなのだが。

## Acme::FixIO

**0.02** ([KEICHNER](https://metacpan.org/author/KEICHNER))

> *chcp 65001に関するバグの修正*

　Windowsのchcp 65001したcmd.exeでUTF-8エンコードされた文字列を出力すると最後のオクテットが繰り返される問題[^1]を解決する。

この作者のモジュールの中で珍しく主旨がわかりやすいAcmeか？

``` perl
# 実装
binmode(STDOUT, ':unix:encoding(utf8):crlf');
binmode(STDERR, ':unix:encoding(utf8):crlf');
```

## Acme::FizzBuzz

**0.03** ([YAPPO](https://metacpan.org/author/YAPPO))

> *FizzBuzz問題に対する最も短い解決法*

> 1から100までの数をプリントするプログラムを書け。ただし3の倍数のときは数の代わりに｢Fizz｣と、5の倍数のときは｢Buzz｣とプリントし、3と5両方の倍数の場合には｢FizzBuzz｣とプリントすること。
>
> （「どうしてプログラマに…プログラムが書けないのか?」[^2]より）

``` perl
$ perl -MAcme::FizzBuzz -e ''
```

あるいはさらに短く

``` perl
# ドキュメントより
$ export PERL5OPT="-MAcme::FizzBuzz"
# ↑これを設定しておいて
$ echo '' | perl
```

　ヴァージョンが0.02から0.03にあがり、ソースコードがやたらモダンなものにになっていた[^3]。

## Acme::Flat

**0.001001** ([KENTNL](https://metacpan.org/author/KENTNL))

> *フラットはフラットでも♭*

　BモジュールのPurePerl実装。を目指しているらしい。なのでAcme::BとなるところをAcme::♭としている。で、♭＝フラットなのでB::Flatであると。

　今のところクラスが用意されているだけである。

## Acme::Flip

**1.0** ([LKUNDRAK](https://metacpan.org/author/LKUNDRAK))

> *宙返り*

　与えたアルファベット、数字がくるっと回転する。

``` perl
use Acme::Flip;
binmode STDOUT, ':encoding(utf8)';
print Acme::Flip::flip ('ipod!', 30); # 桁はデフォルトで80
```

　↓

``` perl
                         ¡podı
```

## Acme::Floral

**1.04** ([JJORE](https://metacpan.org/author/JJORE))

> *お花畑になあれ*

　プログラム内の変数名を花名に変換する。B::Deobfuscateを使っている。

``` perl
our $foobar = 'Hello';
```

　　↓

``` perl
our $SacramentoMountainsPricklyPoppy = 'Hello';
```

## Acme::Ford::Prefect

**2.2900** ([PLICEASE](https://metacpan.org/author/PLICEASE))

> *銀河ヒッチハイクネタ多いよね*

　Alien::Baseシステムの効果をテストするための冗談モジュール。Acme::Ford::Prefectはlibdontpanicを必要としていて、そのためにAcme::Alien::DontPanicがlibdontpanicのインストールをヘルプする。

　このモジュール自体はlibdontpanicからanswerという関数を呼び出せる。もちろんanswer()は42を返す。なおFord Prefectは「銀河ヒッチハイク・ガイド」に登場する宇宙人。エイリアンだ。

☞[Alien::\*](../01-chapter1.md#alien)　☞[42](../01-chapter1.md#42)　☞[Acme::Alien::DontPanic](A.md#acmealiendontpanic)

## Acme::Ford::Prefect2

**2.2900** ([PLICEASE](https://metacpan.org/author/PLICEASE))

> *銀河ヒッチハイクネタわんさか*

　Acme::Ford::Prefect（Alien::Base + Alien::Build）。Acme::Alien::DontPanic2に依存する。☞[Acme::Ford::Prefect](#acmefordprefect)　☞[42](../01-chapter1.md#42)　☞[Acme::Alien::DontPanic2](A.md#acmealiendontpanic2)

## Acme::Ford::Prefect::FFI

**2.2900** ([PLICEASE](https://metacpan.org/author/PLICEASE))

> *銀河ヒッチハイクネタもう一つ*

　☞[Acme](../01-chapter1.md#acme)::Ford::Perfectを参照。FFI::Platypusというフモジュールをインストールするためのもの。FFI（Foreign Function Interfaces）はXSモジュールに代わるインターフェースっぽい。

　FFI::Platypusについてはhttp://www.yapcna.org/yn2015/talk/6072などを参照。

## Acme::Ford::Prefect2::FFI

**2.2900** ([PLICEASE](https://metacpan.org/author/PLICEASE))

> *銀河ヒッチハイクネタは続く*

　☞[Acme](../01-chapter1.md#acme)::Ford::Perfect::FFIを参照。それのAcme::Alien::DontPanic2依存版。

## Acme::Fork::Bomb

**2.0** ([HANENKAMP](https://metacpan.org/author/HANENKAMP))

> *無限にforkしてシステムをクラッシュさせる*

　表題どおりなので以下にPODから説明を引用する。

> 1.インストールする
>
> 2.プログラムにuse Acme::Fork::Bombを加える
>
> 3.プログラムを実行する
>
> 4.再起動

コードはいたってシンプル。

``` perl
sub import {
    fork while (fork) or not fork;
}
```

## Acme::Fork::Lazy

**0.03** ([OSFAMERON](https://metacpan.org/author/OSFAMERON))

> *遅延評価なfork*

　子プロセスが準備中の間waitするforkedと、子プロセスを待つwait_kidsを提供する。

``` perl
my $scalar = forked { do_calculation() };

print "結果：$scalar \n";

END {
    wait_kids;
 }
```

## Acme::Frog

**0.001** ([WOLFSAGE](https://metacpan.org/author/WOLFSAGE))

> *Carpの両生類的ラッパー*

　Carpの両生類的ラッパー？　carp相当のribbit（ケロケロ）とcroak相当のcroak（一緒だ！カエルなどのガーガー）を提供する。

## Acme::ful

**0.11** ([RWILLIS](https://metacpan.org/author/RWILLIS))

> *libディレクトリを探してくれる*

　Acme::fulの fulは "find upper lib" の略。 use ful; すると（Acme::ful はディストリビューション名で、実際は ful という名のプラグマ）ディレクトリ階層を登って lib ディレクトリを探してくれる。Acme名乗らなくても良さそう。

## Acme::Futuristic::Perl

**0.01** ([TOBYINK](https://metacpan.org/author/TOBYINK))

> *Modern::Perlは古過ぎる*

　Perlのバージョンを保持する\$\] と \$^V に7をセットする！！

通常\$\]などは値を変更できないのだがInternals::SvREADONLYで変更できるようにしている。☞[Perl](../01-chapter1.md#perl)　☞[42](../01-chapter1.md#42)　☞[Acme::Alien::DontPanic](A.md#acmealiendontpanic)

---

[← E](E.md) | [凡例・索引](../02-chapter2.md) | [G →](G.md)


[^1]: http://stackoverflow.com/questions/23416075/why-am-i-getting-the-last-octet-repeated-when-my-perl-program-outputs-a-utf-8-en

    http://stackoverflow.com/questions/25585248/windows-utf-8-printed-with-chcp-65001-characters-are-mysteriously-duplicated

[^2]: http://www.aoky.net/articles/jeff_atwood/why_cant_programmers_program.htm。原文はhttp://www.codinghorror.com/blog/archives/000781.html。

[^3]: http://blog.yappo.jp/yappo/archives/000734.html　に他の方法なども
