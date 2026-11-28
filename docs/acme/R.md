# ２章　Acme大全：R

[← P](P.md) | [凡例・索引](../02-chapter2.md) | [S →](S.md)

## Acme::rafl::Everywhere

**0.011** ([XSAWYERX](https://metacpan.org/author/XSAWYERX))

> *raflはどこにでもいる……！*

　非常に活動的なPerlハッカーFlorian Ragwitz（rafl）の真実について教えてくれるモジュール。彼が関わった活動のほんの一部を紹介すると、Moose, MooseX::Declare, Catalyst, Dist::Zilla, signatures, KiokuDB, Gtk2, Perlコア, MetaCPANそしてGoogle Summer of Code……とドキュメントには書かれている。

``` perl
use Acme::rafl::Everywhere;
my $rafl = Acme::rafl::Everywhere->new;
print $rafl->fact;
```

　得られるの真実の一部を取り上げると……

> ・raflはどこにでもいる、vimとemacsのメーリングリスト両方に！
>
> ・raflはどこにでもいる、チャック・ノリスでさえ毎晩ベッドの下を確認する！
>
> ・彼は最初にPerlのバグレポを報告した。Perlが存在する前から！
>
> ・彼は全てのYAPCに参加する。たとえ同じ日に開催されていても！

raflはどこにでもいる！　……順調にバージョンアップしていて新たな真実が日々追加されている。　☞[Acme::ChuckNorris](C.md#acmechucknorris)

## Acme::Raise_my_kwalitee

**0.02** ([HTOUG](https://metacpan.org/author/HTOUG))

> *Kwaliteeを高める*

　このモジュールの作者のCPANTS[^1]のkwalitee[^2]をあげるためのモジュール。その目的のためのもので、たんなる空モジュールである。レビューでは最初に「くだらんモジュールアップするな、削除しろ」という星1つ評価がなされ、その直後、Michael G Schwernによって星5つの評価がなされた。以下にその評価の訳を載せる[^3]。

> Acme::BadExample同様、このモジュールは病理学的なケースのサンプルだ。現在実装されているCPANTSの根本的な欠点/原理を指摘している。すなわち
>
> KwaliteeはQualityではない。
>
> これはまた、Kwaliteeシステムが実際のQualityをいかにうまく反映していないかのベンチマークとして機能している。もしもこのような低QualityなモジュールがKwaliteeレートを高めるのならば、何かがおかしいのだし、Kwaliteeレートを下げるならば何かが正しいということだ。
>
> つまり、このモジュールは、良きモジュールがそうであるように、小さな、鋭い目的を提供している。それと、このモジュールはAcmeに属するのであって、真面目に受け取るものじゃない。
>
> （Michael G Schwern）

☞[Acme::BadExample](B.md#acmebadexample)

## Acme::Rando

**0.1** ([CREIN](https://metacpan.org/author/CREIN))

> *スターウォーズからの引用*

　http://www.iheartquotes.com/api/v1/random?source=starwarsからスターウォーズの引用を返すrandoを提供。しかし当該サイトは現在稼働していない？

　作者の同僚以外に意味のないモジュールだろうとのこと。

## Acme::Random

**0.002** ([JAPA](https://metacpan.org/author/JAPA))

> *ランダムな値を返しそうなものだが……*

　ドキュメントが全くないのだがrandomizeという関数を持っている。7を返す。

## Acme::RandomEmoji

**0.02** ([SKAJI](https://metacpan.org/author/SKAJI))

> *ランダムに絵文字を返す*

　表題通り。2575個の絵文字がある。

``` perl
use Acme::RandomEmoji qw(random_emoji);
use Encode qw(encode_utf8);
for ( 1 .. 10 ) {
  print encode_utf8( random_emoji() );
}
# => 🐇🍬🚷👱🏿💛🈲🖱😪☑🚯
```

## Acme::Random::Fire

**0.001** ([JAPA](https://metacpan.org/author/JAPA))

> *ランダムな値を返しそうなものだが……*

　ドキュメントが全くないのだがfireという関数を持っている。リストを渡すとランダムに一つ返す。内部でAcme::Random::randomizeを使っているがrandomizeは7を固定で返すだけで、実際にランダムにしているのはList::Util::shuffleの方である。　☞[Acme::Random](#acmerandom)

## Acme::Random::Hire

**0.001** ([JAPA](https://metacpan.org/author/JAPA))

> *ランダムな値を返しそうなものだが……*

　ドキュメントが全くないのだがhireという関数を持っている。リストを渡すとランダムに一つ返す。

　内部でAcme::Random::randomizeを使っているがrandomizeは7を固定で返すだけで、実際にランダムにしているのはList::Util::shuffleの方である。

☞[Acme::Random](#acmerandom)

## Acme::RandomQuote::Base

**0.01** ([MANGARU](https://metacpan.org/author/MANGARU))

> *ファイルからランダムに1行取り出す*

　内部でFile::RandomLineを使っているが直接File::RandomLineを使えばよい？

## Acme::Rant

**0.1** ([CWEST](https://metacpan.org/author/CWEST))

> *わめく*

　漫画などでよく見られる、感極まった際の「@?#&%!!!!!」みたいな、何だかよくわからない表現をPerlプログラム内で可能にする。

　具体的には、!@#\\%^&\*\_?を好きなように組み合わせた関数が導入される。他に何書いても大丈夫なRANTブロックがある。ソースフィルターにて実現。

``` perl
use Acme::Rant;
print #@%$!!!!!!?;
RANT {
    魂の叫び！
}
```

## Acme::Rautavistic::Sort

**0.03** ([SCHWIGON](https://metacpan.org/author/SCHWIGON))

> *dropsortを提供*

　dropsort[^4]は、リストの2番目から順番に見ていって、前にある値よりも小さいものを捨てていくというもの。Rautavisticは、ドイツ語のRautavistik[^5]のことのようだ。

``` perl
my @sorted = dropsort( 3, 2, 3, 1, 5 );  # (3 3 5)
```

## Acme::RedShirt

**0.1** ([TMURRAY](https://metacpan.org/author/TMURRAY))

> *坊ちゃんのアレではない*

　船長の周りを囲む赤シャツ隊[^6]をPerlに導入する。useすると、光線銃に撃たれたり、虫に噛まれたり、転送装置が壊れてたりして、やられる。

## Acme::Ref

**0.03** ([RLZWART](https://metacpan.org/author/RLZWART))

> *リファレンスの逆文字列化*

　リファレンスを文字列内に埋め込むとHASH(0x2953d8)のような形式で展開される。この文字列は単なる文字列であるので、ここからリファレンスを辿ったりすることはできない。しかしこのモジュールが提供するderefは展開された文字列からリファレンス先を返す。

``` perl
my $ref = { foo => "bar" };
print "$ref\n";               #  例 HASH(0x2953d8)
print deref("$ref\n")->{ foo };  #  bar
```

## Acme::Remote::Strangulation::Protocol

**0.03** ([TSTANLEY](https://metacpan.org/author/TSTANLEY))

> *Larry Wallに敬意を表して*

　useするとプログラムは綺麗さっぱりになって、かわりにLarry Wallの含蓄ある言葉が挿入される。しかしコードは以前と全く同様に動きつづける。☞[Acme::Bleach](B.md#acmebleach)

``` perl
"The social dynamics of the net are a direct consequence of the fact that nobody has yet developed a Remote Strangulation Protocol."
        --  Larry Wall
```

## Acme::RemoteINC

**0.15** ([BILLH](https://metacpan.org/author/BILLH))

> *インスト禁止の環境でもモジュール利用*

　予めnewしておくと、useしたモジュールが存在しない場合にFTP経由でコードを取得する。仕組みとしてはnewした時に@INCにオブジェクトを入れ、@INCに入ったオブジェクトがINCメソッドを持っているとそれが実行されるという機能を利用。　☞[Acme](../01-chapter1.md#acme)::Everytingと似ているが、そちらはAUTOLOADを使っているし、実際にインストールもする。

``` perl
BEGIN {
   require Acme::RemoteINC;
   my $rinc = Acme::RemoteINC->new(
       host      => 'ftp.esoteric-perl.com',
       user      => 'anonymous',
       password  => 'pwd@myhost.com',
       perl_root => '/usr/lib/perl5/site_perl/5.8.1'
   );
}
use Acme; # なければFTP経由でロード
```

## Acme::Replica

**0.02** ([SASAKURE](https://metacpan.org/author/SASAKURE))

> *レプリカ*

　変数の値のレプリカをつくる。レプリカなので一見元の値とそっくりだが比較すると一致しない。

``` perl
use Acme::Replica;

my $scalar = 'エビフライ';
my $replica = replica_of( $scalar );
print $replica, "\n"; # sushi
print '表示されない' if $replica eq 'エビフライ';
```

　実は非表示のキャラクタ（ASCII制御文字）"\x1c"が先頭に加えらている。

## Acme::require::case

**0.013** ([DAGOLDEN](https://metacpan.org/author/DAGOLDEN))

> *Case-sensitiveなrequire*

　Windowsのようなファイル名の大文字小文字の区別がないシステムでは`lib/Foo.pm`があると仮定すると、

``` perl
use lib './lib';
use Foo;
```

は当然として

``` perl
use lib './lib';
use foo;
```

でさえもFoo.pmを読み込んでしまう。このモジュールを使うとCORE::GLOBAL::requireを上書きして実際のファイル名をチェックしてくれる。

``` perl
use Acme::require::case;
use foo;
# dieする！
```

　Perl 5.12以前のバージョンで利用する場合はLexical::SealRequireHintsを併用せよとのこと。

## Acme::RequireModule

**0.01** ([GFUJI](https://metacpan.org/author/GFUJI))

> *requireの拡張*

　requireは直接モジュールを指定する分には問題ないが、式として与える場合はパスを含めたファイル名にしなければならない。このモジュールは下記のコードを可能にする。Perl5.10以降が必要。

``` perl
my $name = 'Text::CSV';  # 通常は'Text/CSV.pm';
require $name;
```

## Acme::Resume

**0.0107** ([CSSON](https://metacpan.org/author/CSSON))

> *レジュメ？　レジメ？*

　可読性のよいレジュメを生成する。便利そうだがドキュメントだけだと使い方がさっぱりわからないのが難点である。

　ところで、たぶん一度はレジュメかレジメかで大論争になったりしたよね？

``` perl
print Dumper(  'Acme::Resume::For::Test'->new );

sub test {
    package  Acme::Resume::For::Test;
    use Acme::Resume;
    resume Test {
        name '星空 凛';
        education {
            school => '音ノ木坂学院',
            location => '秋葉原近辺',
            started => '2012年4月1日',
            description => '高校',
        };
        job {
            company => 'μ\'s',
            location => 'Capital City',
            role => 'Idol',
            description => 'スクールアイドル',
        };
    };
}
```

## Acme::ReturnValue

**1.001** ([DOMM](https://metacpan.org/author/DOMM))

> *面白い返り値のモジュールを探す*

　モジュールの返り値が面白いものを探す。ここで返り値とは、モジュールをrequireした時に、正しくロードできたことを示すために返す値で、真値でなければならない。大抵の場合はソースコードの終端行に1;を見かけるだろう。つまりこのモジュールは1以外のものを探す。探す対象にCPAN、INC、特定ディレクトリを指定できる。かくて自分で一つひとつ探す楽しみが奪われた……

https://returnvalues.plix.at/ にはこれで収集したモジュールのリスト（順位付き）がある。　☞[最後の1;](../01-chapter1.md#最後の1)

## Acme::RFC4824

**0.02** ([ALECH](https://metacpan.org/author/ALECH))

> *手旗信号*

　手旗信号システム(SFSS)によるIPデータグラム伝送に関するRFC4824[^7]の実装。

``` perl
my $sfss = Acme::RFC4824->new();
print $sfss->encode({
    TYPE   => 'ASCII art',
    PACKET => $datagram,
});
```

　　↓（例）

``` perl
__0/
  |
 / \
\0
 ||
/ \
 0
/||
/ \
#（省略）
```

## Acme::RightSideOutObject

**0.01** ([SWALTERS](https://metacpan.org/author/SWALTERS))

> *Acmeの前にはClass::InsideOutでさえも……*

　Class::InsideOutで生成したオブジェクトのデータダンプをとると

``` perl
$VAR1 = bless( do{\(my $o = undef)}, 'My::Class' );
```

のように、完全に内部の値が隠蔽されてしまう（というか、その目的で内部が外部化される）。このモジュールが提供するguts()は、Class::InsideOutオブジェクトをとって、通常のblessされたハッシュリファレンスを返す。このオブジェクトの値をいじれば、元のClass::InsideOutオブジェクトの値も変えられる。

## Acme::RJWETMORE::Utils

**0.01** ([RJWETMORE](https://metacpan.org/author/RJWETMORE))

> *習作モジュール*

　引数に渡した数値の合計を返す関数sum()を提供。

☞[習作モジュールとしてのAcme](../01-chapter1.md#習作としてのacmeモジュール)

## Acme::Robd::Boring

**0.002** ([ROBD](https://metacpan.org/author/ROBD))

> *Robdの習作モジュールであろう*

　Newするとオブジェクトを返す。クラス名とバージョンを返すメソッドname, versionを持つ。以上。

## Acme::Roman

**0.000002012** ([FERREIRA](https://metacpan.org/author/FERREIRA))

> *ローマ数字で計算できるようにする*

　ローマ数字で計算できるようになる。ただし足し算引き算掛け算のみ。

``` perl
use Acme::Roman;
print I + II; # III
```

　3999より大きい数字は扱えない。リスト生成( I .. X ) のようなこともできない。

## Acme::RTB

**0.01** ([ANARION](https://metacpan.org/author/ANARION))

> *realtimebattle*

　realtimebattle用のbotを生成する、とある。realtimebattleについてはhttp://realtimebattle.sourceforge.net/を参照。

## Acme::RunDoc

**0.002** ([TOBYINK](https://metacpan.org/author/TOBYINK))

> *Wordファイルに書かれたプログラムを実行する*

　MicrosoftのWord形式のファイルに書かれたPerlプログラムを実行する。

``` perl
use Acme::RunDoc;
Acme::RunDoc->do("helloworld.doc");
```

icrosoft::Wordというユーティリティが同梱しているので、下記でもok。

``` perl
perl -Microsoft::Word helloworld.doc
```

---

[← P](P.md) | [凡例・索引](../02-chapter2.md) | [S →](S.md)


[^1]: CPAN Testing Service。http://cpants.perl.org/

[^2]: CPANモジュールの質に関連する概念。qualityとは異なる。http://qa.perl.org/phalanx/kwalitee.htmlによれば、Makefile.PL等に全ての依存関係が記述されていること、よくテストされていること、よくドキュメントが書かれていること、ドキュメントの内容がコードとテストに合致していること、よくカバーされていること、Test::Podのテストに通ること、リンクが切れていないことが挙げられている。

[^3]: http://cpanratings.perl.org/dist/Acme-Raise_my_kwalitee

[^4]: http://www.dangermouse.net/esoteric/dropsort.html

[^5]: 明らかな目的、利益のないパフォーマンス芸術の一種、らしい。http://de.wikipedia.org/wiki/Rautavistik 参考。

[^6]: 『スタートレック』シリーズにおいて、船長らとともに惑星に上陸する赤いシャツを着たクルー。必ず殺される。

[^7]: http://www.imasy.or.jp/~yotti/rfc4824ej.txt 参照。2007年のジョークRFC。
