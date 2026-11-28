# ３章　Acme的な、あまりにもAcme的な

## AAAAAAAAA

**1.01** ([MSCHWERN](https://metacpan.org/author/MSCHWERN))

> *AAAAAA*

AAAAAAA AAAAA。AAAAA AAAAAA。AAAAA AA AAAAAAAAAA AAAAAA。

AAAAAAA AAAAAAAAAAAA AAAAAAAAAAA[^1]。☞[Acme::Bleach](acme/B.md#acmebleach)

``` perl
use AAAAAAAAA;
print "Hello World\n";
```

　↓

``` perl
use AAAAAAAAA;
aaAAAAaAaaaAaaAaaaaaAAaAaAaaAA "AaaaaAaaaAaaaaAaAAaaAaAAaaAAAa AAaaaaaaAAAaaAaaaAaaAaAAaaaaAA\aaAAaA";
```

　このモジュールに対して現在、星5つ評価のレビューコメントがあるので、引用しておこう。

> AaAAaAaaaAAAaaAaaaaAaaAa aaAaaaaAaaAa aaAAAaaaAAaAaaaAaa aaaAaAaaAaaaaaAAaAaaaAaa aaAAAaaaaaaAaaaAaAaAaAaaaAaaAaaaaaAaaaaaaaaAaaAAaaAAAaaAaaaA. aAAaAaaaAAaAaaaaAA aAaaAAaaaAAAaaaAaa aaaaAAaaAAAaaaaaAaaAaAaaaaAAaaaaaAaaaaAAaAaAaaAAaaaaaaaAaaAAaaAaaaaaAAAaaaAAaA aaAaaaaAaaAa 100% aaaAaAaAaAaaaaAAaAaaAAaAaAAaaa!
>
> Serguei Trouchelle
>
> （http://cpanratings.perl.org/dist/AAAAAAAAAより）

　なお、大概のディストリにおいてモジュールを格納するディレクトリlibとテストファイル用のtはそれぞれaaa、aである。テストファイルはAAAAAAAAA.aである。そしてLICENSEの中身も推して知るべし。

## AAAA::Crypt::DH

**0.06** ([BINGOS](https://metacpan.org/author/BINGOS))

> *Crypt::DHのためのTask*

　Crypt::DHをインストールするための一種のTaskモジュールである。Crypt::DHはDiffie-Hellma鍵交換システムのPerl実装であるが、このディストリを単体で入れて実行すると、とんでもなく遅い（初めてインストールした際にテストが終わらないで残念な気分になった経験のある人は少なくないであろう）。Crypt::DHの行う計算は時間がかかるため、PurePerl（Math::BigInt）では実用的な速度がでないのである。

　そこで通常は、Crypt::DHと一緒にMath::BigInt::GMPかMath::BigInt::Pariをインストールする。これらのモジュールはCで実装されたライブラリを利用するため高速に計算が行われる。

　というわけで、AAAA::Crypt::DHをインストールすればMath::BigInt::GMPかMath::BigInt::PariがCrypt::DHの前にインストールされるという寸法である。

　ではなぜAAAAから始まるのか？　CPAN、CPANPLUSは依存モジュールをインストールする際にアルファベット順にソートする。頭にAAAAがついていれば、Crypt::DHより確実にこのディストリの依存モジュールの方が先にインストールされるのだ！

## AAAA::Mail::SpamAssassin

**0.002** ([SCHWIGON](https://metacpan.org/author/SCHWIGON))

> *Mail::SpamAssassinのためのTask*

　Mail::SpamAssassinをインストールするための一種のTaskモジュールである。趣旨はAAAA::Crypt::DHと同じで、普通にMail::SpamAssassinをインストールしようとすると依存関係の問題でうまくいかないことがある。そこで先にこのモジュールでMail::SpamAssassinに必要なモジュールをインストールさせる。

☞[AAAA::Crypt::DH](#aaaacryptdh)

## again

**0.08** ([NEILB](https://metacpan.org/author/NEILB))

> *なんどもuseしたい*

　mod_perlなどの永続化しているプログラム内でuseしたモジュールのコードが外部で変更された後、リロードしたいことがある。このモジュールはその手助けをする。お役立ちモジュールなのでAcme的とはいえないかもしれない。

``` perl
use again ‘Acme::Taizen’; # モジュールが更新されていたらリロード
use again ‘JSON’ qw(from_json);
```

## Bundle::Everything

**0.06** ([RSPIER](https://metacpan.org/author/RSPIER))

> *全てのモジュールをインストールする*

　Bundleモジュール。全てのCPANモジュールをインストールする……ただし2011年11月の時点のもの。リストをみると本当に全部というわけではないが、それでも5500個はあるとのこと。

　また、モジュールの作者自身もBundle::Acme::Everytingの方がいいかな、とドキュメントに書いていたりする。

　毎年コンスタントにレビューがついていて、現在5つあるが全て星1つで酷評。

☞[Bundle::\*とTask::\*](01-chapter1.md#bundleとtask)

　このモジュールは2019年8月現在、CPANからは削除されている。しかし代わりに Acme::DependOnEverything というモジュールが存在していた。が、こちらも本書執筆時点でCPANから削除された。あとBundle何某としては Bundle::Image::Info::Everything 、 Bundle::Locale::CLDR::Everything がCPANにあがっている。

　2021年12月現在、MetaCPANで検索しても出てはこないが、存在していることを確認。

## Date::Tolkien::Shire

**1.905** ([TBRAUN](https://metacpan.org/author/TBRAUN))

> *ホビット庄の暦*

　与えた日付とホビット庄の暦（J・R・R・トールキンの『指輪物語』）とを変換する。年の計算についてはドキュメントを参照。

``` perl
use strict;
use Date::Tolkien::Shire;
my $shiredate = Date::Tolkien::Shire->new( time );
print $shiredate->as_string;
# Mersday 19 Afterlithe 7474
print $shiredate->on_date;
# Mersday 19 Afterlithe 7474
#
# Funeral Escort of King Theoden leaves Minas Tirith, 1419.
```

　なお、同作者によるDateTime::Fiction::JRRTolkien::Shireがあり、そちらはDateTime用になっている。メンテナが代わって2017年に11年ぶりにアップデートされ、今も更新が続いている。

## DateTime::Calendar::Mayan

**0.0601** ([JHOBLITT](https://metacpan.org/author/JHOBLITT))

> *マヤの暦*

　マヤの長期暦、ハアブ暦とツォルキン暦の実装。

``` perl
my $dtcm = DateTime::Calendar::Mayan->new();
print $dtcm->date,"\n";
print $dtcm->haab,"\n";
print $dtcm->tzolkin,"\n";
```

　使い方がわからないのでCalendrical Calculations The Millennium Edition参照。

## DateTime::Calendar::Pataphysical

**0.06** ([PIJLL](https://metacpan.org/author/PIJLL))

> *パタフィジック暦*

　グレゴリウス暦をアルフレッド・ジャリのパタフィジック暦に変換する。パタフィジック暦では1年は13ヶ月あり、うち12ヶ月は28日で、1ヶ月は29日で構成される（このモジュールでは13ヶ月が29日で構成されている）。

## Don::Mendo

**0.0.7** ([JMERELO](https://metacpan.org/author/JMERELO))

> *ドン・メンドの復讐*

　スペインの演劇"La venganza de Don Mendo"の台詞を取り出す。全部モジュールのソースに入っている。☞[Acme::PM::Barcelona](acme/P.md#acmepmbarcelona)

## Games::Nintendo::Mario

**0.208** ([RJBS](https://metacpan.org/author/RJBS))

> *イタリアの配管工*

　なんかすごく有名なゲームの主人公を表してるのだけれども、ネタ的に大丈夫だったんだろうか。無印、３、US版、そしてNewスーパーマリオWiiなどをそれぞれカバーしている。

``` perl
use Games::Nintendo::Mario;
my $hero = Games::Nintendo::Mario->new(name => 'Luigi');
```

　しかし2013年のバージョン0.208において、これが最後のアップデートになるかもしれないと述べている。新しいマリオをサポートしたいのはやまやまだが、ハードウェアがない。寄付してくれれば新しいバージョンアップにつながるだろうし、さらに望むべくはGames::Nintendo::Metroidも出せるかもとのこと。

　ちなみにGames::Nintendo::Wii::MiiというのもCPANにある。

## K

**0.10** ([WHITNEY](https://metacpan.org/author/WHITNEY))

> *Kインターフェース*

　ｋ[^2]ライブラリへのインターフェース。1文字のディストリビューションは珍しいので取り上げた。

## L

**1.01** ([SONGMU](https://metacpan.org/author/SONGMU))

> *ワンライナーに便利*

　コマンドラインからperlモジュールを使うときに-Mオプションつけるのは割と面倒くさい。このモジュールを使うと-Mでモジュールをロードすることなしにモジュールを呼び出せる。

``` perl
$ perl -ML -E'say JSON->new->pretty->encode({foo => "bar"})'
```

　AUTOLOADを利用。言うまでも無く割とデンジャラスなのでワンライナーでだけ使えとのこと。

　1文字のディストリビューションは珍しいので取り上げた。

## M

**1.000001** ([MSTROUT](https://metacpan.org/author/MSTROUT))

> *Moより軽量*

　☞[Mo](#mo)でも機能が多過ぎる場合におすすめ。このモジュールは“何もしない”ので自分でオブジェクト指向になるようコードを書くべし。

``` perl
package Acme::Taizen;
use M;
# ここから自力でコードを書く
```

　Changesをみると「このパッケージは何もしてこなかったし、何もしないだろう。もし変更があったらそれはバグだ」とある。

## Mo

**0.40** ([INGY](https://metacpan.org/author/INGY))

> *Mooより軽量……*

　☞[Moo](#moo)　Mooでも機能が多過ぎる場合におすすめ。newとhasとextendsしかない。

``` perl
package Acme::Taizen;
use Mo;
extends ‘Todays::Acme’; # 単一継承のみ
has madness => ();      # getter/setterのみ
```

Moのソースコード自体もものすごく軽量である。

## Moo

**2.005004** ([HAARG](https://metacpan.org/author/HAARG))

> *Mooseの軽量版*

　重たいMooseから機能を省いて軽くしたもの。このモジュールは他のモジュールからも結構依存されており、普及している。☞[Moose](01-chapter1.md#moose)

``` perl
package Acme::Taizen;
use Moo;
has madness => ( is => ‘ro’ );
```

## Noose

**0.001** ([DOHERTY](https://metacpan.org/author/DOHERTY))

> *Mを超えて*

　☞[Moose](01-chapter1.md#moose)　☞[Moo](#moo)　☞[Mo](#mo)　☞[M](#m)

　Mの続き。newだけ用意されてる。

## ore::Beer

**0.02** ([LETO](https://metacpan.org/author/LETO))

> *ビールもう一杯*

``` perl
perl -More::Beer
```

　特になにをするわけでもない。PDX.pmでの成果物。PDX.pmのオレゴン州ポートランドはビールが美味い、らしい[^3]。

## orz

**0.24** ([INGY](https://metacpan.org/author/INGY))

> *orz...*

　use orzからno orzまでを無視してくれる。がっかりするコードを書いてしまったらorzで挟んであげよう。

``` perl
use orz;

die "hoge";

no orz;

print "ok\n";
```

Module::Compileを利用しているため、plcファイルが生成され、これが実行される。

``` perl
# Generated by orz 0.13 (Module::Compile 0.23) - do not edit!
################((( 32-bit Checksum Validator III )))################
#line 1
BEGIN { use 5.006; local (*F, $/); ($F = __FILE__) =~ s!c$!!; open(F)
or die "Cannot open $F: $!"; binmode(F, ':crlf'); if (unpack('%32N*',
$F=readline(*F)) != 0x37CC4937) { use Filter::Util::Call; my $f = $F;
filter_add(sub { filter_del(); 1 while &filter_read; $_ = $f; 1; })}}
#line 1
# orz...
#
# die "hoge";
#

print "ok\n";
```

## P

**1.1.41** ([LAWALSH](https://metacpan.org/author/LAWALSH))

> *sprintf, printf, print + say...*

　Pで始まるsprintf系の関数（printf, sprintf, printf, say）を統合した関数Pを提供。1文字のディストリビューションは珍しいので取り上げた。

　ちなみにレビューでは酷評を受け、さらには批判記事まで書かれてる（名前空間についてかなりの分量が割かれてる）[^4]。

## Semi::Semicolons

**0.04** ([DHA](https://metacpan.org/author/DHA))

> *セミコロン*

　Perlでは文の終端は通常セミコロンを使うが、このモジュールを使うとPeterbiltという単語をセミコロンの代わりに使えるようになる。また、useの際に引数を渡すとそちらをセミコロンの代わりに使える。

``` perl
use Semi::Semicolons;
print "Hello World"Peterbilt
```

　読みはセミコロンズセミコロンズだそうだ。あとPeterbilt（ピータービルト）はたぶんアメリカのトラックの製造会社。

## Sex

**0.69** ([MSCHWERN](https://metacpan.org/author/MSCHWERN))

> *Perl、性教育について大いに語る*

　モジュール同士の愛の営みから新たな子供を誕生させる。生命の神秘。

``` perl
package Man;
sub foo { print "foo\n"; }

package Woman;
sub bar { print "bar\n"; }

package Child;
use Sex qw( Woman Man ); # 最中

package main;
Child::foo();
Child::bar();
print Child->isa( 'Woman' ), "\n";
print Child->isa( 'Man' ), "\n";
```

　　↓

``` perl
Does it get bigger? Let's talk about our relationship.
foo
bar
1
1
```

　子供は両親の関数とグローバル変数を兼ね備える。さらには自分自身でやったり、単体で試してみたりすると……

``` perl
package Child;
use Sex qw(Child); # 自分自身の場合は辞書的な説明で終了

package Child;
use Sex qw(Man); # 単性生殖はサポートしていない
```

　さらに、同時に3個以上のモジュールの場合も（警告が出るとはいえ）サポートしている[^5]。このモジュールのリリース（2000年）から12年後、INGY によってAlt::Sex::INGY が誕生した。

## Symbol::Approx::Sub

**3.13** ([DAVECROSS](https://metacpan.org/author/DAVECROSS))

> *だいたいあってる*

　このモジュールをuseすると似たようなサブルーチン名でも呼び出せるようになる。マッチのさせ方などはいくつかのバリエーションから指定できる。

``` perl
use Symbol::Approx::Sub ( match => 'String::Approx' );

hello_word(); # だいたいあってるので "Hello World\n"

sub hello_world {
    print "Hello World\n";
}
```

## Text::CSV::UniqueColumns

**0.4** ([TUSHAR](https://metacpan.org/author/TUSHAR))

> *ユニークなのはカラムではなくモジュール本体だった*

　CSVファイルからユニークな値を調べるモジュール。なのだが……

``` perl
$headerHash{"Composite$iCount"} = `cut -f$headerHash{$sCol} -d , $self->{'_file'}`;

my $sCmd = "paste  -d , $sPasteFiles > pasteOutput ";
push (@cleanup, 'pasteOutput');
$sPasteOutput = `$sCmd`;
my $iCount1 =  `cat pasteOutput | sed s/' '//g | wc -l`;
my $iCount2 =  `cat pasteOutput | sed s/' '//g | sort | uniq |  wc -l`;

my $sCmd = "cut -f$iField -d , $self->{'_file'} | sed s/' '//g | wc -l;";
$sCmd .= "cut -f$iField -d ,  $self->{'_file'} | sed s/' '//g | sort | uniq | wc -l";
```

なんと全編システムコール。Perl関係ないし。

## thanks

**0.005** ([TOBYINK](https://metacpan.org/author/TOBYINK))

> *お断りします*

　使い方としてはuseするのではなくnoする。

``` perl
no thanks qw(Foo Bar);
```

こうするとFoo, Barをロードしたことになるので実際にFoo.pmやBar.pmが存在しなくても大丈夫になる。

　また、引数なしでno thanksすると現在のパッケージがno thanksされる。

## Time::Warp

**0.54** ([SZABGAB](https://metacpan.org/author/SZABGAB))

> *宇宙の法則が乱れる！*

　時間を先に進めるtoや時間の進みを早めるscaleなどを提供する。

``` perl
use Time::Warp qw(scale to time);
to(time + 3600);  # 1時間先の未来へ移動する
say time;         # 本来より+3600
scale(2);         # 2倍速で時が流れる
```

　このモジュール独自のtimeが導入されることで成り立たせている。

☞[Acme::Time::Constant](acme/T.md#acmetimeconstant)

## UNIVERSAL::new

**0.001** ([DAGOLDEN](https://metacpan.org/author/DAGOLDEN))

> *newすると勝手にモジュールをロードしてくれる*

　このモジュールをuseした後、newメソッドを呼ぶと勝手にそのクラスをrequireしてくれる。

``` perl
use UNIVERSAL::new;
my $object = HTTP::Tiny->new; # require HTTP::Tiny される！
```

　名前の通りUNIVERSAL::newに呼び出し用サブルーチンを設定することで実現している。

　Uというエイリアスモジュールが同梱しているため、下記のようにワンライナーできる。

``` perl
$ perl -MU -we 'HTTP::Tiny->new'
```

## V

**0.15** ([ABELTJE](https://metacpan.org/author/ABELTJE))

> *ヴはヴァージョンのヴ*

　あるモジュールのバージョンをワンライナーで知ろうとすると

``` perl
$ perl -MJSON -E"say JSON->VERSION"
2.57
```

上記のように-Mオプションでモジュールをロードした上で-\>VERSIONを呼び出さないといけない。このモジュールを使うと

``` perl
$ perl -MV=JSON
JSON
        /module/path/JSON.pm: 2.57
```

非常に簡潔に書ける。また実際にロードされたモジュールのパスもわかる。

1文字のディストリビューションは珍しいので取り上げた。

## XML::Toolkit

**0.15** ([PERIGRIN](https://metacpan.org/author/PERIGRIN))

> *サンプル用のAcmeがたくさんあったので*

　XMLを操作するためのモジュール群。Acme的なところはない。が、同梱しているサンプルモジュールにAcmeで始まるものが多数含まれているのでなんとなく取り上げてみた。

``` perl
Acme::City
Acme::Continent
Acme::Country
Acme::Date
Acme::Domain
Acme::Email
Acme::Group
Acme::Latitude
Acme::Location
Acme::Longitude
Acme::Mailing_list
Acme::Name
Acme::Pause_id
Acme::Perl_mongers
Acme::Region
Acme::State
Acme::Subscribe
Acme::Tsar
Acme::Unsubscribe
Acme::User
Acme::Web
```

　Acme::Stateは実際既に存在しているCPANモジュールである。

## XXX

**0.38** ([INGY](https://metacpan.org/author/INGY))

> *XXX...*

　use XXXするとYAML形式でデータをダンプしてdieするXXX関数をインポートする。視覚的にもわかりやすくどこにでもおける、という利便性を考えるとAcme的ですらないが、まあ名前のインパクトってことで。

``` perl
$ perl -MXXX -MCGI -lwe"XXX new CGI;
--- !!perl/hash:CGI
.charset: ISO-8859-1
.fieldnames: {}
.parameters: []
escape: 1
param: {}
...
```

　デフォルトでは前述のようにYAML.pmでダンプするが、他のダンプ用モジュールを指定できる。

``` perl
use XXX -with => 'Data::Dumper';
```

　インポートされる関数にはXXX以外にも、warnするWWW、dieしないYYYそしてCarp::confess相当のZZZがある。他にもXXXを利用したモジュールにYYZとかあるけど、もう説明はいいよね。

　MOを使用しているクラスにxxxを追加するMO::xxxとういディストリビューションもある。

　最新のバージョン0.38ではインタラクティブなデバッガを起動するDDDが追加された。

## Yada::Yada::Yada

**1.00** ([TMTM](https://metacpan.org/author/TMTM))

> *今となっては実装されてしまったが*

　Perl6で導入されるはずだった未実装を表す...（yadayada演算子）をPerl5でも使えるようにする。なおyadayada演算子「...」はPerl5.12で実装された。　☞[Acme::BlahBlahBlah](acme/B.md#acmeblahblahblah)

　ソースフィルタを使用。


[^1]: http://uncyclopedia.wikia.com/wiki/AAAAAAAAA!

[^2]: http://code.kx.com/wiki/Cookbook/InterfacingWithC

[^3]: 「ポートランドには５２のビール醸造所があり、世界の都市で最も醸造所が多い。ビールのイベントも多く、米国初のオーガニック（有機）ビールの祭典「ポートランド・ビア・ウィーク」など、年間を通してビール祭りが開催されている。」（おいしいビールが味わえる米都市８選http://www.cnn.co.jp/travel/35033596.htmlより）

[^4]: http://ledgersmbdev.blogspot.co.uk/2013/11/on-cpan-community-and-p-case-study-in.html

[^5]: http://perl-users.jp/articles/advent-calendar/2009/casual/05.htmlも参照
