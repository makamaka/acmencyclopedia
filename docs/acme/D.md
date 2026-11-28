# ２章　Acme大全：D

[← C](C.md) | [凡例・索引](../02-chapter2.md) | [E →](E.md)

## Acme::Dahut

**0.42** ([RBERJON](https://metacpan.org/author/RBERJON))

> *ダユ*

　ダユは伝説の動物でアルプスなどの山々に住む鹿のような外見の動物。山の斜面に立つのに適応して、片側の足がもう片側の足よりも短く、斜面に対して常にどちらか片側だけを向けている。大声で呼ぶと振り向こうとして、そのまま斜面を転がっていくので、そこを捕まえる[^1]。

　以上を踏まえて。newすると左まわりのダユを返す。’right’は渡せない。また、callすると運がよければ捕獲できる（運が悪いとdieする）。特筆すべきはnewが返すオブジェクトがlvalueであること[^2]。

``` perl
use Acme::Dahut qw(:left);
my $dahut = Acme::Dahut->new;
$dahut->call;
```

## Acme::Dahut::Call

**0.03** ([PERIGRIN](https://metacpan.org/author/PERIGRIN))

> *ダユの呼び声*

　ダユの鳴き声を得る。Mooseを使ってる。Acme::Dahut::Call::Identifierは文字列がダユかどうかを判定する正規表現を返す。☞[Acme::Dahut](#acmedahut)

``` perl
use Acme::Dahut::Call;
my $fauxhut = Acme::Dahut::Call->new();
print $fauxhut->call();
```

## Acme::Daily::Fail

**1.18** ([BINGOS](https://metacpan.org/author/BINGOS))

> *新聞のヘッドライン生成*

　英国の某新聞（Daily Mail ……英語版WikipediaはDaily Mailを信頼できない情報源として引用禁止にしている）風なヘッドラインを自動生成する。

``` perl
perl -MAcme::Daily::Fail -lwe"print Acme::Daily::Fail::get_headline()
# => ARE THE UNEMPLOYED SCROUNGING OFF ENGLAND?
```

　コマンドラインから使えるdailyfailというスクリプトも同梱している。時々時事ネタ（イギリスのEU 離脱や直近では新型コロナ）が追加されたりしている。

## Acme::Damn

**0.08** ([IBB](https://metacpan.org/author/IBB))

> *blessの対極*

　blessされたオブジェクトをただのオブジェクトにする。Perlはblessを解除する組込関数がないので、事実上これがインターナルな意味でblessを解除する唯一のCPANモジュールであった。CPANモジュールのforksなどはAcme::Damnを依存モジュールにしている。このモジュールがCPANにリリースされた直後にアップされたData::Structure::Utilがunbless関数を提供している。

　また、同様なモジュールに☞[Acme::Curse](C.md#acmecurse)があるが、こちらはオブジェクトを再帰的にcloneすることで実現する擬似的方法である。

``` perl
use Acme::Damn;
my $obj = bless {}, Acme::Taizen;
damn( $obj ); # blessされたオブジェクトじゃなくなる！
```

　Ver 0.05からundefを与えるとdamnと同等の効果を及ぼすblessを提供。

``` perl
use Acme::Damn qw(bless);
my $obj = bless {}, Acme::Taizen;
bless $obj, undef; # blessされたオブジェクトじゃなくなる！
```

## Acme::DarmstadtPM::TieHash

**0.5** ([RENEEB](https://metacpan.org/author/RENEEB))

> *Darmstadt.PM発のモジュール*

　ドイツのDarmstadt.PMのメーリングリストにこれはPerlにはできないだろうと書かれたRubyのコードが送られた。それに対してPerlでもできることを示すために書かれた。と、ドキュメントにはある。名前の通りTieモジュールであり、コードリファレンスと関連付けることで、値をFetchするときにコードが実行される。2006年に登場以来このディストリはインデックス化されていなかったが、2014年ついにインデックス化された。2018年、4年ぶりに更新された。

## Acme::Data::Dumper::Extensions

**0.001000** ([KENTNL](https://metacpan.org/author/KENTNL))

> *Data::Dumperの使い勝手向上*

　変数のダンプを出力するコアモジュールであるData::Dumperは様々なオプションがあるが、それらはグローバル変数である（オブジェクト指向的な使い方もできる）。このモジュールはデフォルトのオプションを維持する \$\_new_with_defaults を提供する。

``` perl
use Data::Dumper;
use Acme::Data::Dumper::Extensions qw/$_new_with_defaults/;

local $Data::Dumper::Indent = 5;
 my $instance = Data::Dumper->$_new_with_defaults(); # デフォルトの2のまま
```

## Acme::DateTime::Duration::Numeric

**0.03** ([MIYAGAWA](https://metacpan.org/author/MIYAGAWA))

> *overload::constantでDateTime::Duration*

　overload::constantを使って数値を直接DateTime::Duration操作できるようにする。現在は非推奨。代わりにautobox::DateTime::Durationを使うべし。

``` perl
use Acme::DateTime::Duration::Numeric;
my $duration = 3->month + 4->days;
$datetime = 1->years->from_now;
$datetime = 3->days->ago;
```

## Acme::Debug

**1.48** ([RFOLEY](https://metacpan.org/author/RFOLEY))

> *DBの利用*

``` perl
perl -d -MAcme::Debug program args 1> /dev/null
```

　バグがある行を報告してくれる。PerlではDBという名前空間を使ってデバッグをカスタマイズできる。このモジュールはそれの応用。

## Acme::December::Eternal

**1.0** ([CAVAC](https://metacpan.org/author/CAVAC))

> *永遠の12月*

　カナダの1年には2つの月しかない、らしい。夏の8月、それ以外は12月だ。

関数に与えた日付を8月か12月に変換する eternaldecemberize() がインポートされる。どうやら2021年の12月17日は 12月108日らしい。

``` perl
perl -MAcme::December::Eternal -E"say eternaldecemberize('2021-12-17')"
# Thu, 108th December 2021
```

　元々、この作者が ☞[Acme::September::Eternal](S.md#acmeseptembereternal) をCPANにリリースしようとしたとき、あるカナダ人の示唆によりこのモジュールが誕生した。[^3]

## Acme::DeepThoughts

**0.01** ([PODMASTER](https://metacpan.org/author/PODMASTER))

> *コメディ番組の深いお言葉*

　useするとファイルから、あらゆる目障りな表示可能な文字を取り除き、代わりに米国NBCのコメディ番組『サタデー・ナイト・ライブ』に登場した言葉を残す[^4]。しかしコードは以前と全く同様に動きつづける。☞[Acme::Bleach](B.md#acmebleach)

## Acme::Devel::Hide::Tiny

**0.002** ([DAGOLDEN](https://metacpan.org/author/DAGOLDEN))

> *一文でテストでモジュールを隠す*

　テストケースでわざとモジュールの呼び出しに失敗したい場合用にDevel::HideやTest::Without::Moduleなどがある。しかしそのために依存モジュールを増やしたくないこともあるだろう。このモジュールを利用すれば解決する。厳密にはこのモジュールをuseして解決するわけではない。それだと依存モジュールになるので。実際にはドキュメントに一文が書かれているのでコピペして使う。

``` perl
use lib map {
    my ( $m, $c ) = ( $_, qq{die "Can't locate $_ (hidden)\n"} );
    my $m = $_;
    sub {
        return unless $_[1] eq $m;
        die "Can't locate $_[1] in \@INC (hidden)\n";
    }
} qw{Acme/Devel/Hide/Tiny.pm}; # ←ここを書き換える
```

　%INCに上記サブルーチンを仕込んでいる。☞[%INC](../01-chapter1.md#inc-1)

## Acme::Dice

**1.01** ([BOFTX](https://metacpan.org/author/BOFTX))

> *自由過ぎるサイコロ*

　出やすい目とその確率を自由に設定できる。またサイコロの面数も1面体以上を指定できる（1面体ってなんだよっていう突込みはAcmeだから……）。

``` perl
# スカラーコンテキストでは総計が返る
my $total = roll_dice( dice => 3, sides => 6, favor => 6, bias => 30 );
# リストコンテキストでは各ダイスの数値が返る
my @dice = roll_dice( dice => 3, sides => 6, favor => 6, bias => 30 );
```

## Acme::DieOnLoad

**0.001** ([ETHER](https://metacpan.org/author/ETHER))

> *ロードするとdie*

　このモジュールをuseするとdieする。ツールチェーンのテストに役立つ。

## Acme::Don::t

**1.01** ([DCONWAY](https://metacpan.org/author/DCONWAY))

> *一発ネタではある*

　doの反対don'tを提供。ブロックコードを実行しないでundefを返す。don'tはdont::tのPerl4時代の書き方（互換性のためPerl5でも可）。

``` perl
use Acme::Don't;
don't { print "何も起きないよ～" };
```

　ネストしたdon'tが二重否定にならないことが、後に、別の作家によってopcodeレベルで何とかするAcme::Don::t　2.0（CPAN未登録）へと結実した[^5]。

## Acme::DonMartin

**0.09** ([DLAND](https://metacpan.org/author/DLAND))

> *Don Martinに捧げる*

　Perlのコードは電話越しに書き取るには難しい言語である。だが、このモジュールをuseすればアメリカのカートゥーン作家Don Martinばりの擬音に置き換えてくれるので安心だ。

　ところで、ソースコードの最後、真値を返すところがちょっと素敵。☞[Acme::Bleach](B.md#acmebleach)

## Acme::DoOrDie

**0.001** ([BLGL](https://metacpan.org/author/BLGL))

> *やるかやられるか*

　スクリプトを読み込むときによく書く`do($filename)`は失敗したかどうかを自分でチェックしないといけないという不便さがある。このモジュールは読み込みに失敗しすると`croak`するdo_or_dieを提供する。do_or_dieで上書きされたdoをインポートすることもできる。

``` perl
use Acme::DoOrDie;
my $filename = 'not_such_a_script.pl';
do($filename);        # 何も起きない
do_or_die($filename); # croak!
```

## Acme::Dot

**1.10** ([OVID](https://metacpan.org/author/OVID))

> *Perlらしからぬドット*

　overloadを利用してドット演算子をメソッド呼び出し用にする。

``` perl
package Hoge;
use Acme::Dot;
sub new { bless {}, shift }
sub hello { print "Hello", @_; }

package main;
my $x = new Hoge;
$x.hello('World'); # Hello World
```

## Acme::DotDotGone

**0.03** ([LNATION](https://metacpan.org/author/LNATION))

> *. と .. に変換*

　どんなソースコードでも.と..にする。と思うのだが、意外と複雑なコードでちゃんと動作しない。☞[Acme::Bleach](B.md#acmebleach)

## Acme::DoubleHelix

**0.01** ([XERN](https://metacpan.org/author/XERN))

> *二重螺旋*

　useしたプログラムをDNAの二重らせんにする。しかしそのコードは以前同様に動作する。☞[Acme::Bleach](B.md#acmebleach)

``` perl
use Acme::DoubleHelix;
print "Hello";
```

　　↓

``` perl
use Acme::DoubleHelix;

 CG
T--A
A---T
A----T
 C----G
  T----A
   A---T
    G--C
     AT
# ---- 長いので中略
     AT
    C--G
   C---G
  A----T
 A----T
C----G
C---G
A--T
 AT
```

　生命の神秘。

## Acme::DreamyImage

**2.0** ([GUGOD](https://metacpan.org/author/GUGOD))

> *幻想的な画像*

　幻想的な画像を生成する。試したところ、ぼやぁっとした空間に光の玉がたくさんが描かれていた。バージョン2.0でよりクレージー度が増したとある。

``` perl
use Acme::DreamyImage;
my $seed = $ARGV[0] // '123';
my $img  = Acme::DreamyImage->new(
    seed => $seed, width => 1024, height => 768
);
$img->write(file => "dreamy.png");
```

## Acme::DRM

**0.03** ([BWARDEN](https://metacpan.org/author/BWARDEN))

> *デジタル著作権管理に役立つ*

　導入される二つの強力な暗号化機能によってあなたの知的財産を守る。

> デジタル著作権管理（DRM）に適合的な暗号化機能を提供する。海賊版を防ぐ。地球温暖化を促進するかもしれない。注意：海賊版を防いだり、地球温暖化を促進するのを保証するものではない。
>
> （ドキュメントより）

``` perl
secureXOR 　　　......キーにメディアそれ自体を使う
doubleROT128　　......DMCA対策。お察しください
```

[^6]

## Acme::Drunk

**0.03** ([CWEST](https://metacpan.org/author/CWEST))

> *オラは酔っぱらっただ～*

　性別、アルコール摂取からの経過時間、体重、アルコール量をいれると、血中アルコール濃度を計算してくれる。計算方式はWidmarkの公式に基づく。

> 血中濃度＝（（飲酒量×酒アルコール含有量×エチルアルコールの比重）／（体重×体内分布係数（Widmarkγ）））
>
> －（アルコール減少率（Widmarkβ）×飲酒からの経過時間）

## Acme::Dump::And::Dumper

**1.001005** ([ZOFFIX](https://metacpan.org/author/ZOFFIX))

> *コピーしてからDumpするので*

　Data::Dumperと同じ関数をインポートするが、このモジュール独自の関数DnDも提供する。DnDはData::DumperのDumperと同じように引数のダンプを返す。しかし内部で受け取ったオブジェクトをコピーすることで、元のオブジェクトに影響を与えないようにしている。ゆえにDumpしてからDumperなのであろう。

　オブジェクトによってはDumperにかけることで状態を変化するものがあるので、それを回避するためのものと思われる。

## Acme::Dzil::Plugin::Tester

**0.04** ([DROLSKY](https://metacpan.org/author/DROLSKY))

> *Dizilプラグインをテストするために*

　ある種のDizilプラグイン（特にリリース系プラグイン）は実際にリリースしてみないことにはテストが困難なので、作者はこのモジュールでリリーステストを行っているようだ。なのでChangesは

> 0.04　もういっちょ
>
> 0.03　さらに
>
> 0.02　次のリリース
>
> 0.01　ファーストリリース

てな具合になっている。

---

[← C](C.md) | [凡例・索引](../02-chapter2.md) | [E →](E.md)


[^1]: http://www.maichin.com/sub5.htmlなど参考。

[^2]: lvalueを返すコンストラクタを持つCPANモジュールはほとんどない。らしい。

[^3]: https://www.perlmonks.org/?node_id=11107642

[^4]: http://deepthoughts.330.ca/からとってくる。

[^5]: http://d.hatena.ne.jp/gfx/20080929/1222669383

[^6]: デジタルミレニアム著作権法。保護技術を解除する技術的手段の公表を禁じる。
