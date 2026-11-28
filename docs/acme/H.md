# ２章　Acme大全：H

[← G](G.md) | [凡例・索引](../02-chapter2.md) | [I →](I.md)

## Acme::HaltingProblem

**1.00** ([SHEVEK](https://metacpan.org/author/SHEVEK))

> *停止性問題を分析する*

> 停止性問題は、チューリング機械（≒プログラム、アルゴリズム）Aに入力xを入れたら有限時間で停止するか、という問題。（中略）停止性問題を解くチューリング機械が存在しない（中略）そのようなチューリング機械の存在を仮定すると、自身が停止すると判定したならば無限ループを行い、停止しないと判定したならば停止するような別のチューリング機械が構成できるという矛盾が導かれる。
>
> （Wikipediaより[^1]）

　解決不能な停止性問題を解決する画期的なモジュール。与えられたルーチンが停止するなら1を返す。停止しない場合は1を返さない。というか停止しない。

``` perl
my $result = Acme::HaltingProblem->new(
　　Machine => sub { ... }, Input => [ ... ]
)->analyse();
```

## Acme::Has::Tiny

**0.002** ([TOBYINK](https://metacpan.org/author/TOBYINK))

> *Mooseチックなhasキーワードのtinyな実装*

　Moose系の表記で簡単にオブジェクトをつくる。☞[Moose](../01-chapter1.md#moose)

``` perl
package Person;

use Acme::Has::Tiny qw(new has);
use Types::Standard -types;

has name => (isa => Str);
has age  => (isa => Num);
```

## Acme::HashKeyOrderBrokenAgain

**0.02** ([MSCHILLI](https://metacpan.org/author/MSCHILLI))

> *ハッシュキーの順番はランダムか*

　\$ENV{ PERL_PERTURB_KEYS } = "DETERMINISTIC"（数値2でもよい）が機能するかチェックする。内部でTest::Moreを使ってテストを行う。

　\$ENV{ PERL_PERTURB_KEYS }はkeys %hash時のキーの順番を制御する。　☞[ハッシュキーの順番](../01-chapter1.md#ハッシュとランダムなキー)

## Acme::Hello

**0.05** ([AUTRIJUS](https://metacpan.org/author/AUTRIJUS))

> *I18Nな挨拶*

　Hello hogehoge。poファイルを用意すれば多言語に対応。

☞[Acme::Greeting](G.md#acmegreeting)

``` perl
Acme::Hello->new->hello;
```

## Acme::Helloworld

**0.01** ([TOMCHA](https://metacpan.org/author/TOMCHA))

> *Hello, world*

　Perl入学式で最初に作成する"Hello, world\n"を出力するプログラムを「やり方はひとつじゃない」に則り作成したもの。useするとprint "Hello, world\n"する。

http://tomcha.hatenablog.jp/entry/2017/06/02/224701 に作成動機やCPANにモジュールをアップするまでの過程が詳細に記されている。　☞[Perl](../01-chapter1.md#perl)入学式

## Acme::Hi

**0.01** ([ROBBIEBOW](https://metacpan.org/author/ROBBIEBOW))

> *やあ*

　いろんな国の「やあ」とか「こんにちは」をランダムに返す`hi()`を提供。

## Acme::HidamariSketch

**0.05** ([AKIHIRO](https://metacpan.org/author/AKIHIRO))

> *ひだまらーのひだまらーによるひだまらーのためのモジュール*

　蒼樹うめの漫画『ひだまりスケッチ』に関する情報を取得できる。

特筆すべきはキャラクターの住居であるアパートを生成するapartmentメソッドが存在していることだ。

``` perl
use Acme::HidamariSketch;
my $hidamari   = Acme::HidamariSketch->new;
my @characters = $hidamari->characters;
my $apartment  = $hidamari->apartment;
my $yuno       = $apartment->knock(201);

# 年度の設定変更が可能
$hidamari->year('second');
```

## Acme::Hidek

**44.0** ([GFUJI](https://metacpan.org/author/GFUJI))

> *hidek 44歳の春だから*

　2010年、日本のエンジニアhidek（木村秀夫）氏の40歳の誕生祝い[^2]に作成された（1970年 0.0リリース）。なお、2030年には還暦を祝う会[^3]が待っている。44歳の誕生日にバージョン44.0になったが、その後更新されていない。バージョン42のChangesでは生命・宇宙そして万物の答えも祝っている。☞[42](../01-chapter1.md#42)

``` perl
use 5.010;
use Acme::Hidek;

my $hidek = Acme::Hidek->new();
say $hidek->birthdate;   # Time::Piece object
$hidek->is_birthday;     # 9/2なら真を返す
say $hidek->age;         # 現在の年齢（整数で）
say $hidek->agef;        # 現在の年齢（小数で）

say $hidek->we_love_hidek;
# 年齢×100回 "We love hidek!"と表示される
```

　また、ossanXXメソッドを呼び出すと素敵な絵文字アニメーションが見られる。

``` perl
say $hidek->ossan40;
　　　 _ 　∩
　　(　゜∀゜)彡　おっさん！
　　(　 　　|　
　 　|　　　|　
　 　し ⌒Ｊ

 contributed by @mattn_jp.
```

41歳の年なら：

``` perl
say $hidek->ossan41;
　　／⌒ヽ
　 ∩ ＾ω＾）　な　ん　だ
　 |　　 ⊂ﾉ
　｜　　 _⊃
　 し ⌒
　　／⌒ヽ
　（＾ω＾ ∩　４　１　か
　 t⊃　　｜
　⊂_ 　　｜
　　　⌒ J
　　 　 ／⌒ヽ
　　　( 　　　　)　　おっおっおっ
　　 ／　　、 つ
　 （_(__ ⌒)ﾉ
　　 ∪ (ノ

 contributed by @mattn_jp.
```

　残念ながら41までしか対応していない。

　細かいことであるが、we_love_hidekメソッドはXSで書かれており、高速である。また、Acme::Hidek::Congratsが同梱しており、ソースコード内でuse Acme::Hidek::Congratsすると、お祝いの言葉に置き換わったファイルが生成される（元ファイル名の末尾にcがつく）が、コードは以前と同様に動作する。☞[Acme::Bleach](B.md#acmebleach)

## Acme::Hodor

**1.00** ([ZJT](https://metacpan.org/author/ZJT))

> *Hodor*

　　useするとプログラムが米国のドラマ「ゲーム・オブ・スローンズ」の登場人物でHodor（ホーダー）としか喋らない人物[^4]のコードになる。　しかしコードは以前と全く同様に動きつづける。☞[Acme::Bleach](B.md#acmebleach)

``` perl
use Acme::Hodor;
print "Hold the DOOR!\n";
```

　　↓

``` perl
use Acme::Hodor;
HODOR hodor hodor HODOR HODOR hodor hodor HODOR
HODOR hodor HODOR hodor HODOR HODOR HODOR HODOR
HODOR HODOR HODOR HODOR hodor hodor hodor HODOR
HODOR hodor HODOR HODOR hodor hodor hodor HODOR
hodor HODOR HODOR hodor HODOR hodor hodor HODOR
HODOR hodor hodor hodor HODOR hodor hodor HODOR
（以下中略）
```

## Acme::Hoge

**0.03** ([MAHITO](https://metacpan.org/author/MAHITO))

> *foo, bar, bazをhoge, fuga, piyoに変換する*

　表題の通り、ソース内のfoo, bar, bazをhoge, fuga, piyoに変換する。

## Acme::HOIGAN

**undef** ([JLMARTIN](https://metacpan.org/author/JLMARTIN))

> *HOIGAN訛り？*

　与えた文字列をHOIGAN訛りに変換する。が、HOIGANが地名なのか人名なのかわからない……（作者の他のモジュールから類推するとカタルーニャ？）

## Acme::Holy

**0.03** ([IBB](https://metacpan.org/author/IBB))

> *blessされたオブジェクトのクラス名を返す*

　blessされたオブジェクトをとり、クラス名を返す関数holyを導入する。エイリアスとしてblessed, consecrated, divine, hallowed, sacred, sacrosanctがサポートされる。

　標準モジュールScalar::Utilのblessedを使えば事足りる。

## Acme::Holy::Shit::Here::Come::s::An::S

**0.002** ([ILMARI](https://metacpan.org/author/ILMARI))

> *ここにはSが来るんだ！*

　アポストロフィと同等の"HOLY SHIT HERE COMES AN S"という文字列リテラルエスケープが導入される。

``` perl
use Acme::Holy'Shit::Here::Come's::An'S;
say "It\N{HOLY SHIT HERE COMES AN S}s an 'S!";
# => "It's an 'S!"
```

　モジュール内で下記のようにエイリアスを作っているだけである。

``` perl
charnames->import(':full', ':alias' => {
  'HOLY SHIT HERE COMES AN S' => 'APOSTROPHE',
});
```

　2008年頃にアポストロフィの使い方（所有を表す ' を複数形"s"の意味で使ってしまってる云々）で何か騒動があったらしい。

## Acme::Homer

**0.000002** ([DMUEY](https://metacpan.org/author/DMUEY))

> *ホーマー的な何かを使えるようにする*

　アメリカのアニメ『ザ・シンプソンズ』の主人公ホーマーにちなんだ関数を導入する。具体的にはdoh, mmmm, woohoo, why_you_little,

no_beer_no_tv_make_homer_go_crazy。print及びCarp系機能の言い換えである。

## Acme::Honkidasu

**0.04** ([HAYAJO](https://metacpan.org/author/HAYAJO))

> *入稿日まで時間もないし眠い。Acme大全2100で本気出す。*

　本気出すコピペ である。

``` perl
binmode STDOUT, 'utf8';
use Acme::Honkidasu;

my $time = localtime;
say $time->honkidasu;
#これからどんどん気温が上昇していく。体力温存の為来月から本気を出す。

say $time->honkidasu(1); # 真値を与えるとポジティブモード
# カラっといい天気で活力がみなぎるからこそ今まで以上に本気出す
```

筆者も来年は本気出す。なお、2018年版で本気出したかというと……

## Acme::Hospital::Bed

**0.03** ([LNATION](https://metacpan.org/author/LNATION))

> *病院を舞台にしたQ/Aゲーム*

　コマンドラインQuestion and Answer ゲームである。スタートすると10段階の病状の患者がランダムに生成されるので、病院のベッドに入れるかどうかを y(yes) か n(no) で答えていく。

## Acme::HowToMakeSushi

**0.02** ([ANATOFUZ](https://metacpan.org/author/ANATOFUZ))

> *寿司食いねぇ*

　useしておくと、プログラムの終了コードが0のときに寿司を手に入れられる。

具体的にはasciiアートの寿司画像がprintされる。実物をお見せしたいのはやまやまだが、あまりにサイズが多きするので断念した。なお、エラーで終了した場合は残念なasciiアートが出力される。実物をお見せし（以下略）。

　また、Acme::HowToMakeSushi::Photoが同梱されており、こちらはJPG画像がprintされるので

``` perl
perl -MAcme::HowToMakeSushi::Photo -e '' >sushi.jpg
```

こんな感じで使うと寿司画像が手に入る。君ら寿司好き過ぎ。

## Acme::HTTP

**0.10** ([KEICHNER](https://metacpan.org/author/KEICHNER))

> *謎なつくりのNet::HTTP::NBインターフェース*

　ノンブロックでhttpアクセスできるNet::HTTP::NB（Net::HTTPS::NB）のラッパーみたいなもの……らしい。というか、オブジェクト指向なのかなんなのかよくわからない不気味なつくりになっている。newで渡した引数は内部でグローバル変数に代入されてる。結果にアクセスするのに関数呼び出し……

``` perl
use Acme::HTTP;
set_timeout(10);
# このオブジェクト生成の意味がわからない
my $obj = Acme::HTTP->new($url) || die $@;
# なぜか関数でステータスコードを取得
my $code = get_code();
my $msg  = get_message();
if ($code ne '200') {
    die "Page '$url' - Error $code, Msg '$msg'";
}

while (1) {
    my $n = $obj->read_entity_body(my $buf, 4096);
    die "read failed: $@" unless defined $n;
    last unless $n;
    print $buf;
}
```

## Acme::Hyde

**0.04** ([NOZZZZZ](https://metacpan.org/author/NOZZZZZ))

> *156との比*

　156との比を返すto_hyde及びその逆のfrom_hydeを導入する。hydeは日本のバンドL'Arc～en～Cielのボーカリストから[^5]。

## Acme::Hyperindex

**0.12** ([BERIKV](https://metacpan.org/author/BERIKV))

> *インデックスをすんごいものにする*

　リストもハッシュもインデックスでアクセス可能にする。tieマジックを使っているのかと思ったら、ソースフィルタの力技で実現している。

``` perl
use Acme::Hyperindex;
my @struct = (
    { char => [qw( サイアム イリューシア じいちゃん )] },
    { char => [qw( サウルカダフ ジュニアス )] },
);
print $struct[ [ 1, 'char', 0 ] ]; # サウルカダフ
```

---

[← G](G.md) | [凡例・索引](../02-chapter2.md) | [I →](I.md)


[^1]: http://ja.wikipedia.org/wiki/%E5%81%9C%E6%AD%A2%E6%80%A7%E5%95%8F%E9%A1%8C 2009年7月12日現在。

[^2]: http://atnd.org/events/7470

[^3]: http://atnd.org/events/7683

[^4]: http://heavy.com/entertainment/2016/05/hodor-theory-why-cant-speak-willis-wylas-great-other-crypts-curse-game-of-thrones/

[^5]: 日本語Wikipediaのhydeの項目は、彼の身長が156cmであるという書き込み・削除合戦で編集禁止状態になっている。筆者はこのような個人の身体的特徴に対する差別的な冗句を快しとはしないことをここに記す。
