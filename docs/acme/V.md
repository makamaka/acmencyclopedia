# ２章　Acme大全：V

[← U](U.md) | [凡例・索引](../02-chapter2.md) | [W →](W.md)

## Acme::VarMess

**0.01** ([XERN](https://metacpan.org/author/XERN))

> *変数名をMD5化する*

　表題の通りであるが、内部で使用しているPPIモジュールのAPIが変わったのに対応していないため、現状動かない。

## Acme::Version::Regress

**5.00** ([CONTRA](https://metacpan.org/author/CONTRA))

> *バージョンが下がっていくディストリビューション*

　CPANにディストリビューションのバージョンを下げてアップロードするとどうなるのかの実験。5.0 から始まって現在 3.0 が存在する。

　metacpan 上は 5.0 が最新として表示されるようだ（しかし metacpan の Jump to version 選択肢は上から順に 3, 4, 5 で並んでいる）。

## Acme::Version::Hex

**0.000976562** ([ETHER](https://metacpan.org/author/ETHER))

> *16進浮動小数点リテラルの実験*

　Perl 5.21.3から導入された16進浮動小数点リテラルの実験。このモジュールのバージョンに使われている。

``` perl
# Acme::Version::HEXのバージョン $VERSION = 0x1p-10;
$ perl -MAcme::Version::Hex -E'say Acme::Version::Hex->VERSION'
0.000976562
```

## Acme::Very::Modern::Perl

**0.01** ([FWIE](https://metacpan.org/author/FWIE))

> *とてもモダンなPerl*

　下記のモジュールが呼び出され、大変モダンなPerlが実現される……のか？☞[Acme](../01-chapter1.md#acme)::PostModern::Perl

``` perl
Modern::Perl	…… 5.10から導入された機能を有効にする
Toolkit	…… Toolkit/下のファイルをごにょごにょ
latest		…… 現在のPerlのfeatureを呼び出す
uni::perl	…… use utf8とかuse featureとか
common::sense	…… use utf8とかuse featureとかno warningsとか
perl5i::latest	…… まあ色々
```

　とにかく、すんごいモダンになるということで。

## Acme::VerySign

**1.00** ([MARKF](https://metacpan.org/author/MARKF))

> *Ver\*Sign*

　間違って存在しないサブルーチンを呼び出しても、64.94.110.11を返してくれる。しかし、リストとしてデリファレンスすると、Symbol::Approx::Subを利用して本当に呼び出したかった関数の候補のリストが返る。先ほどの64.94.110.11に対してbuyメソッドを呼び出すと、呼びたかったであろう関数のリファレンスが返る。右モジュールの項を参照。☞[Acme](../01-chapter1.md#acme)::DNS::Correct

``` perl
use Acme::VerySign;
sub hello { "Hello World" }
print helo(); # 64.94.110.11
print "Did you mean: $_ ?\n" foreach @{ helo() };
print helo()->buy()->(); # Hello World
```

## Acme::Void

**0.02** ([RYOCHIN](https://metacpan.org/author/RYOCHIN))

> *voidが使えるようになる*

　Perlでvoidを実現。voidのエイリアスであるempty, nil, noop, nothing, nullを明示的にインポートできる。Class::BlackHoleを継承している。

``` perl
use Acme::Void;
void do_something();
void = do_something();
my $str = void;
void->foo;    # void
```

## Acme::Voodoo

**0.3** ([ESUMMERS](https://metacpan.org/author/ESUMMERS))

> *ブードゥー[^1]の魔術*

　クラス名を指定してnewすると魔法がかかった人形が生成される。このオブジェクトは指定したクラスのメソッドは利用できるが、さらに暫くの間眠りにつくzombieなども使える。killした後に他のメソッドを呼ぼうとするとプログラムがdieする。

``` perl
my $voodoo = Acme::Voodoo->new( 'CGI' );
print $voodoo->header(); # CGIオブジェクトと同様の動作

$voodoo->zombie();          # sleep
$voodoo->kill();            # この後何かメソッドを呼ぶと……
```

## Acme::VOYAGEGROUP::ConferenceRoom

**0.01** ([MONMON](https://metacpan.org/author/MONMON))

> *VOYAGE GROUPの会議室*

　このモジュールの作者が勤めている会社VOYAGE GROUPの会議室の名前は大変オシャレである（アジト、パンゲア、ジパング、アトランティス、レムリア、アンタークティカ……）。オシャレすぎて名前が覚えられない人のためにこのモジュールは作られた[^2]。

``` perl
$ conference_room  パンゲア
.---------------.---------------------.
|///////////////|                     |
|///////////////|      .--.--.----.---|
|///////////////|      |  |  |    |   |
|///////////////|---.  |  |--|    |   |
|///////////////|   |  '--'  '----|   |
|///////////////|---'-.          .'---|
|///////////////|     |          |    |
'---------------'-----'.--.--.  .'----|
                       |     |  |     |
                       |--.--|  |--.--|
                       |  |  |  |  |  |
                       '--'--'  '--'--|
                                      |
                         .------------|
                         |            |
                         |            |
                         '------------'
```

　位置を知りたい部屋名を指定するとわかりやすく地図に表示される！　色も赤く塗られてる！　本書では色をお伝えできないのが残念である。

……あれ、これ結局会議室の名前知ってないとダメなのでは？

## Acme::Vuvuzela

**0.04** ([BINGOS](https://metacpan.org/author/BINGOS))

> *あなたのコードでブブゼラを楽しめる*

　南アフリカで使われるチアホーン。このモジュールをuseすれば標準エラーにブブゼラ音のテキストを延々と出力してくれる。

``` perl
perl -MAcme::Vuvuzela
```

　↓

``` perl
BZZzzZZzzZZzzZZzzZZzzZZzzZZzzZZzz...
```

---

[← U](U.md) | [凡例・索引](../02-chapter2.md) | [W →](W.md)


[^1]: カリブ海の島国ハイチやアメリカ南部のニューオーリンズなどで信仰されている民間信仰。http://ja.wikipedia.org/wiki/%E3%83%96%E3%83%BC%E3%83%89%E3%82%A5%E3%83%BC%E6%95%99 より。

[^2]: http://monmon.hateblo.jp/entry/2013/12/15/035346
