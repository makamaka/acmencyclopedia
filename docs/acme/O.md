# ２章　Acme大全：O

[← N](N.md) | [凡例・索引](../02-chapter2.md) | [P →](P.md)

## Acme::OCEORA::Utils

**0.03** ([OCEORA](https://metacpan.org/author/OCEORA))

> *習作モジュール*

　引数に渡した数値の合計を返す関数sum()を提供……するはずが、合計を0から始めて掛け算（`*=`）しているので、何を渡しても0が返る。同梱のテストは 1, 2, 3 を渡して 6 を期待しているので、当然通らない。また、なぜかTie::Cycleのコピーが同梱されている。

☞[習作モジュールとしてのAcme](../01-chapter1.md#習作としてのacmeモジュール)

## Acme::Octarine

**0.02** ([NWCLARK](https://metacpan.org/author/NWCLARK))

> *8番目の色*

　Acme:: Colourが魔法の色オクタラインをサポートできるようにする。オクタラインとは、プラチェットの小説「ディスクワールド」シリーズにおける魔法の色。8番目の色とも呼ばれる。魔法使いと猫にしか見えず、常人には見えたとしても黒にみえる[^1]。というわけで、実際の色としては黒。☞[Acme](../01-chapter1.md#acme):: Colour

``` perl
use Acme::Octarine;
my $c = Acme::Colour->new("octarine");
```

　しかし使用すると魔法の効果か何かで、CPANからランダムにAcmeモジュールがインストールされる。

## Acme::Odometer

**0.000004** ([OALDERS](https://metacpan.org/author/OALDERS))

> *走行距離計*

　インターネット黎明期に流行った、サイトに設置されたアクセスカウンタ的な画像を簡単に作成できる。

``` perl
# 予め0-9の数字に対応するファイルを用意する必要がある。
use Acme::Odometer;
use File::Slurp qw( write_file );
my $odometer = Acme::Odometer->new(
   asset_path => 'test/odometer', # 数字画像ファイルのおき場所
   file_extension => 'gif',       # 数字画像の拡張子
);
my $image = $odometer->image( '0012345' );
binmode STDOUT; print $image->png;
```

## Acme::Ognon

**1990.8** ([LEEJO](https://metacpan.org/author/LEEJO))

> *フランス語最高評議会に続け！　……たぶん*

　フランスでは2016年の9月から初等教育の教科書でフランス語の綴りが見直される。その結果、一部の単語からアクサン・シルコンフレクス（iとuの上につく山括弧）が削除される（ただし発音や意味が変わらないなら付けても付けなくても良い）。他にも一部の母音やハイフン、スペースがなくなり、フランス語のタマネギ「oignon」は、「ognon」と表記できるようになる。

　このモジュールはアクサン・シルコンフレクスを取り除くognonと付け加えるoignonを提供する（バイトコードで渡す）。ただし、つけるかつけないかは半々の確率である。

``` perl
use Acme::Ognon qw/ ognon oignon /;
# use utf8; しないこと
say ognon( 'coût' );  # coûtのままだったりcoutになったりする
say oignon( 'cout' ); # coûtになったりcoutのままだったりする
```

　なお、バージョンの1990部分であるが、アカデミー・フランセーズがこの改革を承認したのが1990年である[^2]。

## Acme::Oil

**0.1** ([MAKAMAKA](https://metacpan.org/author/MAKAMAKA))

> *火気厳禁*

　変数を滑りやすくする。代入しにくい、取り出しにくい、’fire’を代入すると燃えてundefになる。等々。最近のPerlでは動かないかも。

``` perl
use Acme::Oil;
my $var = 'thing';
Acme::Oil::can($var);   #  油まみれ
print $var;             # 滑って持ちにくい（たまに表示できない）
$var = 'eel';           # 代入も難しい（たまに代入できない）
$var = 'fire';          # 近づけてはいけない！
print $var;             # 灰になった（undef）
my $var2 = 'Firefox';
Acme::Oil::can($var2);  # 危ない！
Acme::Oil::can();       # 油は空になった
```

## Acme::OneBit

**0.01** ([IAMCAL](https://metacpan.org/author/IAMCAL))

> *1bit*

　　useするとプログラムのコードが「.」と「,」だけになってわかりやすくなる。なるか？　しかしコードは以前と全く同様に動きつづける。☞[Acme::Bleach](B.md#acmebleach)

``` perl
use Acme::OneBit;
print "Hello World.\n";
```

　　↓

``` perl
use Acme::OneBit;
............................................................
....................................................,..,....
............................................................
............................................................
............................................................
............................................................
..,.....,......,............................................
............................................................
............................................................
.......,..,......................................,..........
（以下中略）
............,...............................................
............................................................
............................................................
..................................,.........................
.....................,..................,...................
............................................................
............................................................
........................................,...................
......,.....................................................
............................................................
............................................................
.................................,
```

## Acme::OneHundredNotOut

**100** ([SIMON](https://metacpan.org/author/SIMON))

> *100個目記念*

　Simon CozensがCPANモジュール100個目のリリースを記念して思いのたけを語る。しかしレビューワーには評判が悪かったようだ。

## Acme::OnePiece

**0.02** ([HIDEHIGO](https://metacpan.org/author/HIDEHIGO))

> *一つにまとめる*

``` perl
use Acme::OnePiece;
my $one = Acme::OnePiece->new($filename);
print $one->onepiece;
```

　与えたファイルの中身の改行やスペースを全てハイフン(-)にして一つながりにする。海賊王になるわけではない。

## Acme::Ook

**0.11** ([JHI](https://metacpan.org/author/JHI))

> *オランウータン用プログラミング言語*

　オランウータン用プログラミング言語Ookを実行する。言語仕様はbrainfuckと同じ。☞[Acme::Brainfuck](B.md#acmebrainfuck)

　なお、”Hello World!”を表示させるのは下記の通り。

``` perl
Ook. Ook? Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook.
Ook. Ook. Ook. Ook. Ook! Ook? Ook? Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook.
Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook? Ook! Ook! Ook? Ook! Ook? Ook.
Ook! Ook. Ook. Ook? Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook.
Ook. Ook. Ook! Ook? Ook? Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook?
Ook! Ook! Ook? Ook! Ook? Ook. Ook. Ook. Ook! Ook. Ook. Ook. Ook. Ook. Ook. Ook.
Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook! Ook. Ook! Ook. Ook. Ook. Ook. Ook.
Ook. Ook. Ook! Ook. Ook. Ook? Ook. Ook? Ook. Ook? Ook. Ook. Ook. Ook. Ook. Ook.
Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook! Ook? Ook? Ook. Ook. Ook.
Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook? Ook! Ook! Ook? Ook! Ook? Ook. Ook! Ook.
Ook. Ook? Ook. Ook? Ook. Ook? Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook.
Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook! Ook? Ook? Ook. Ook. Ook.
Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook. Ook.
Ook. Ook? Ook! Ook! Ook? Ook! Ook? Ook. Ook! Ook! Ook! Ook! Ook! Ook! Ook! Ook.
Ook? Ook. Ook? Ook. Ook? Ook. Ook? Ook. Ook! Ook. Ook. Ook. Ook. Ook. Ook. Ook.
Ook! Ook. Ook! Ook! Ook! Ook! Ook! Ook! Ook! Ook! Ook! Ook! Ook! Ook! Ook! Ook.
Ook! Ook! Ook! Ook! Ook! Ook! Ook! Ook! Ook! Ook! Ook! Ook! Ook! Ook! Ook! Ook!
Ook! Ook. Ook. Ook? Ook. Ook? Ook. Ook. Ook! Ook.
```

## Acme::Opish

**0.0601** ([GENE](https://metacpan.org/author/GENE))

> *母音を変化させる*

　母音を変化させる。規則についてはドキュメントを参照されたし。

## Acme::Oppai

**0.03** ([YAPPO](https://metacpan.org/author/YAPPO))

> *おっぱい星人*

　おっぱいである。

``` perl
print Acme::Oppai->Oppai->Oppai();
```

　　↓[^3]

``` perl
　　　 _ 　∩
　　(　゜∀゜)彡　おっぱい!おっぱい!
　　(　 　　|　
　 　|　　　|　
　 　し ⌒Ｊ
　　　 _ 　
　　(　゜∀゜)　　おっぱい!
　　(　 ⊂彡
　 　|　　　|　
　 　し ⌒Ｊ
```

## Acme::Orange

**0.03** ([NWCLARK](https://metacpan.org/author/NWCLARK))

> *オレンジ*

　Acme::Colourを重要な色だけに制限する。具体的にはオレンジ。オレンジはLondon.pmのシンボルカラーである。

☞[Acme::Colour](C.md#acmecolour) 　☞[Acme::Tango](T.md#acmetango)

``` perl
$c = Acme::Orange->new("pink");
$colour = $c->colour; # オレンジ
$c->add("blue");
$colour = $c->colour; # オレンジ
```

## Acme::OSDc

**1.01** ([PJF](https://metacpan.org/author/PJF))

> *プログラミング言語OSDC*

　OSDc., OSDc!, OSDc?からなる言語OSDcを実行する[^4]。Ookの亜種。2006年のAustralian Open Source Deevloper's Conferenceで発表された。☞[Acme::Ook](#acmeook)

---

[← N](N.md) | [凡例・索引](../02-chapter2.md) | [P →](P.md)


[^1]: http://en.wikipedia.org/wiki/Minor_Discworld_concepts#Octarine参照

[^2]: 以上、この改革についてはhttp://www.afpbb.com/articles/-/3075875を参照した。

[^3]: 非常にどうでもいいことだが、このascii artキャラクターの名はジョルジュ長岡。

[^4]: OSDc言語の初出は2006年のオーストラリアOSDC(Australian Open Source Deevloper's conference)とドキュメントに記載されている。
