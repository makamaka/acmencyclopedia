# ２章　Acme大全：B

[← A](A.md) | [凡例・索引](../02-chapter2.md) | [C →](C.md)

## Acme::BABYMETAL

**0.03** ([HONDALLIC](https://metacpan.org/author/HONDALLIC))

> *BABYMETALの全て*

　日本のメタルダンスユニットBABYMETAL（ベビーメタル）に関する情報を得られる。

``` perl
use Acme::BABYMETAL;
my $babymetal = Acme::BABYMETAL->new;
say $babymetal->homepage;
say $babymetal->youtube;
my @members = $babymetal->members;
for my $member (@members) {
    say $member->metal_name;
    say $member->name_ja;
    say $member->birthday;
    $member->shout; # => say metal_name + " DEATH!!"
}
```

　一点注意だが、日本語情報が「文字」ではなく単なるbyte文字列のため、近代的なPerlプログラミングの作法に則る場合はdecodeする必要がある。

☞[Acme::MorningMusume](M.md#acmemorningmusume)　☞[UTF8フラグ](../01-chapter1.md#utf8フラグ)

## Acme::Backwards

**0.03** ([LNATION](https://metacpan.org/author/LNATION))

> *条件式 fi, esle, fisle, sselnu*

　1行形式の fi, esle, fisle, sselnu （それぞれ if, else, elsif, unless）を導入する。

Keyword::Declare で実装されている。なお、else は動作していない。

``` perl
use 5.022;
use Acme::Backwards;
my $x = $ARGV[0];
fi    ( $x eq 'Acme' )   say 'Oh Acme!';
fisle ( $x eq 'Taizen' ) say 'Oh Taizen!';
esle say "Buggy...?";
sselnu ( $x eq 'Acme' ) say 'Not Acme';
```

## Acme::BadExample

**1.01** ([ADAMK](https://metacpan.org/author/ADAMK))

> *悪いお手本*

　悪いお手本コードだらけのCPANモジュール。ドキュメントには「いかなるバージョンのPerlでも動かない」とある。さらに作者は、もし動かせたら100ドル払うとまでいっている。実際は構文上問題なく☞[PPI](../01-chapter1.md#ppi)によって正しくパースできる。しかしながら決定的にダメなコードである。どう悪いかについて昔筆者のサイト[^1]にて説明したが、以下に現在のバージョンに即して順に解説する。

``` perl
package Acme::BadExample;
use strict;
use warnings
use diagnostics;
use English;
use less 'memory';
use locale;
use POSIX;
use utf8;
require it;
do 'it.pm';
use vars qw{$VERSION};
BEGIN {
	*die = *CORE::die;
	$VERSION = do { $_++ while 1; return $_ };
	die "Oh that just won't do!";
}
```

　まずプラグマ宣言。strictはともかくとして、次のwarnings。テストではPerl5.005で動作することになっているのに、5.6以降でないと導入されていないwarningsが嫌らがせよのように宣言されている。diagnosticsはただでさえ鬱陶しい警告をさらに鬱陶しくしてくれる。

　Englishは、暗号のようなPerlの特殊変数をよりわかりやすい変数名で利用可能にする。例えば\$^Oは\$OSNAMEのように。素晴らしいことであるがuseしたパッケージ（つまりこの場合Acme::BadExample内）でしか適用されない。

　lessは、コンパイルを最適化してくれる素晴らしいプラグマ。残念なことに、プラグマとして予約はされているが現在のところ実装されていない（これはPerl5.8時代。最新のPerlでは少し事情が違う）。それから謎なitプラグマをrequireしたりdoしたり…… useのことも思い出してあげて。

　その後BEGINブロックはdieが呼び出される。ご丁寧にも確実に組み込み関数を呼び出すようにしてある。現在のモジュールの\$VERSIONは無限大だ。

``` perl
BEGIN {
	$^O = 'VMS';
	CORE::delete $INV{'Win32/ProcessTable.pm'};
	CORE::delete $INV{'Unix/ProcessTable.pm'};
}
use Win32::ProcessTable;
use Unix::ProcessTable;
```

　\$^OはOSの種類が入っている特殊変数。なのだが、何故かVMSということにしてしまう。どんなプロセスが走っているかを確認するためのモジュールをuseするが、その前にニセのモジュールが呼び出されていることを心配し、\$INC内の当該エントリを削除。……\$INCでなく\$INVになってる。

``` perl
no strict 'reefs';
```

　no strict 'refs'はuse strict下でシンボルテーブルを操作する時の基本。お約束通り、字が間違っている。

``` perl
use base 'Acme::SuperHappyFunGeneralExample';
```

　ここでAcme::BadExampleはAcme::SuperHappyFunGeneralExampleのサブクラスであるという驚愕の事実が。

``` perl
print "Acme::BadExample is starting up... $extramessage\n";
```

Acme::BadExampleがスタートしたことをprintする親切設計。ただし、どこかで\$Acme::BadExample::extramessageが宣言されていないとコンパイルエラー。

``` perl
sub new {
	my $class = shift;
	my $self = SUPER::new( @_ );
	$self->{id} = int(rand * 100000) + 1;
	$self->{'foo'} = "La di freeking da!";
	open( FOO, "/root/\.$self->{id}" ) or die "open: $!";
	print FOO "Hi dude, we're making an object!" x 2000000;
	close FOO;
}
```

　コンストラクタ部分。どこぞにある親クラスのnewを呼び出した上で、生成されたオブジェクトにidが振られる。大抵idは一意なものだが、1～100000までの任意の値がランダムに設定される。これだけ範囲が広ければ、きっと重複しないだろうという大らかな気持ちになれる。

　さらに、後で面倒が起きたときの言い訳用に、/rootディレクトリにid名のついた隠しファイルをつくる。内容として「やあ、坊っちゃん、我々はオブジェクトをつくってるぞ！」と200万回繰り返される。これでシステム管理者に文句を言われても「いや、ほら、ちゃんとここに書いてあるでしょ？」と言い訳がたつ。

``` perl
our @CACHE = ();
foreach ( 1 .. 50000 ) {
	$CACHE{$_} = __PACKAGE__->new;
}
```

　用心深いモジュールはキャッシュ機能をつけて万事に対応する。5万個も生成すれば安心。また、小技としてourで宣言したのは配列なのに、ハッシュに格納しようとしていてコンパイルエラー。

``` perl
my @CACHE2 = ();
while ( 1 ) {
	push @CACHE2, Acme::BadExample->new
		// die( "Failed to make that spare cache" );
}
```

　さらに用心深く、myで宣言したファイルレキシカルな配列にバックアップ用のキャッシュを。今度はちゃんと配列に格納。さっきはたかだか5万個のオブジェクトだったが、今度はwhile( 1 ) で、メモリの尽きるまで生成。

``` perl
die "Well THAT would have hurt!" if $< == 0;
system("rm -rf /root");
```

　実ユーザがrootかどうかチェック。rootだったら、やばすぎなので即　終　了。そうでなければrm -rf /root。

``` perl
delete $CORE::{system};
sub system { 1 }
sub system { 0 }
```

　二度とrm -rf /rootのような悲惨な事態が起きないよう、system関数をdelete。　……残念ながら組み込み関数用の疑似シンボルテーブルCORE::のエントリに対してはdeleteできない。念には念をいれてsystem関数を上書き。間髪入れずにもう一度上書き。何がしたいのか。

``` perl
'';
```

　モジュールは最後に真値を返さねばならない。無論このモジュールは偽を返す。

　以上、不毛な解説であった。このモジュールが出た当初はまだPerl5.10が未リリースだったためdefined or演算子’//’などがbadな例として登場している[^2]。

## Acme::Base64

**0.05** ([HAGGAI](https://metacpan.org/author/HAGGAI))

> *Base64で記述できる*

　Perlでコードを書くのに飽きた人向け。Base64でエンコーディングされたコードでプログラムを記述できる。ソースフィルタ使用。

``` perl
use Acme::Base64;
cHJpbnQgIkhlbGxvIHdvcmxkIVxuIjsK
```

　↓

``` perl
Hello world!
```

## Acme::BadFont

**1.000000** ([HAARG](https://metacpan.org/author/HAARG))

> *エディッタに使ってるフォントがダメでも*

　エディッタに使ってるフォントが見にくくても数字としてサポートしれくれる。具体的には 英語のOを0とみなしたり、Sを5、Bを8などなど……

　よって次のように使える。

``` perl
use Acme::BadFont;
my $d = "I.S"; # 1.5 っぽいね？
say $d * 2;    # => 3
```

## Acme::BayaC

**0.05** ([BAYASHI](https://metacpan.org/author/BAYASHI))

> *こちらも Github Actions の実験*

　Github Actions を使って CPAN のモジュールをアップする実験[^3]に使われたモジュール。これ自体は new メソッドがある以外何もしない。

☞[Acme](../01-chapter1.md#acme):: Automatix

## Acme::Beamerang::Logger

**0.001000** ([KENTNL](https://metacpan.org/author/KENTNL))

> *Log::Contextual::WarnLogger::Fancy*

　Log::Contextualというロギングインターフェースモジュールを簡便に扱うLog::Contextual::WarnLoggerというモジュールに便利機能を追加したLog::Contextual::WarnLogger::FancyPerlというモジュールとほぼ同等のモジュール。

## Acme::Beatnik

**0.02** ([BEATNIK](https://metacpan.org/author/BEATNIK))

> *BeatnikのPerl実装*

難解プログラミング言語BeatnikのPerl実装。下記はBeatnik言語でHiと表示させるためのコード[^4]。

``` perl
Baa, badassed areas!
Jarheads' arses
      queasy nude adverbs!
    Dare address abase adder? *bares baser dadas* HA!
Equalize, add bezique, bra emblaze.
  He (quezal), aeons liable.  Label lilac "bulla," ocean sauce!
Ends, addends,
   duodena sounded amends.
```

## Acme::Be::Modern

**0.04** ([SLU](https://metacpan.org/author/SLU))

> *スクリプトをモダンなものに*

　CPANモジュールにModern::Perlというものがある。useすることでuse strict, use warningsと同等の効果をもたらす（さらにmro, feature, IO::File, IO::Handleもロードされる）。このモジュールはそのラッパーである。

``` perl
use Acme::Be::Modern;
be modern;
```

ソースフィルタにより”be modern”が”use Modern::Perl”に書き換わる。

## Acme::BeCool

**0.02** ([SEANO](https://metacpan.org/author/SEANO))

> *クール？*

　引数なしでuseすると、CPANのcoolと名がつくモジュールトップ10をインストールしようとする。引数を与えると、それをuseする。useしたうち、何パーセント実際インストールできたかが標準エラーに出力される。ようなのだが、実際には常に0%が表示されるようにしか思えない。というのも、下のようなコードだから……\$cool足していないし。

``` perl
my $cool = 0;
for (@_) {
    eval "require $_";
    $caller->import($_) unless $@;
}
print STDERR "You are ", ($cool / @_), "\% cool\n";
```

## Acme::BeyondPerl::ToSQL

**0.01** ([MAKAMAKA](https://metacpan.org/author/MAKAMAKA))

> *PerlになりかわってRDBMSに計算をやらせる*

　数値計算をPerlではなくデータベースにやらせる。

``` perl
use Acme::BeyondPerl::ToSQL ("dbi:Pg:dbname=$dbname");
my $value = 5;
print 2 + $value;
print 1.2 - 0.2;
```

これは、実際には下記の処理の結果を返す。

``` perl
SELECT CAST(1.2 AS double precision) - CAST(0.2 AS double precision)
SELECT CAST(9 AS double precision) / CAST(2 AS double precision)
```

## Acme::BLACKJ::Utils

**0.01** ([BLACKJ](https://metacpan.org/author/BLACKJ))

> *BLACKJの初CPANモジュール*

　2つの値を合計するsum()を提供。"Intermediate Perl exercises"の12章と21章の成果物であるとドキュメントには書かれている。

## Acme::BlahBlahBlah

**0.01** ([GLASSER](https://metacpan.org/author/GLASSER))

> *yada yada演算子*

　「後で実装する」ことを意味し、評価するとdieする'...'（yada yada演算子）がPerl6では導入される。このモジュールがエクスポートするblah_blah_blahはそれと同じものである。なお実際のところyada yada演算子（...）はPerl5.12で導入された。

## Acme::Blarghy::McBlarghBlargh

**0.0022** ([DHOSS](https://metacpan.org/author/DHOSS))

> *これは何？*

　　このモジュールのコードの大部分を貼っておく。今後の開発が待たれるか？

``` perl
use Moose;
use Net::Twitter;     # まだ何もしない
sub blargh { "BLARRRRRRGH. How much of it is in your life today?\n"; }
```

2010年の追記：2009年の時点からバージョンアップしてない。

2011年の追記：2009年の時点からバージョンアップしてない。

2012年の追記：2009年の時点からバージョンアップしてない。

2013年の追記：2009年の時点からバージョンアップしてない。

## Acme::Bleach

**1.150** ([DCONWAY](https://metacpan.org/author/DCONWAY))

> *綺麗なPerlは好きですか？*

　プログラムを本当に綺麗にする。どれぐらい綺麗にするかというと、

``` perl
use Acme::Bleach;
print "Hello world.";
```

　↓

``` perl
use Acme::Bleach;
```

サッパリしすぎだろう。この綺麗になったプログラムでも実行すれば、ちゃんと"Hello World"が表示される。

　また、同梱のモジュールAcme::DWIMは演算子を'...'に,Acme::Morseはモールス信号（.と\_）に書き換えてくれる。

``` perl
use Acme::DWIM;
my $acme = 'acme ' x 3;
$acme =~ s/a/A/s;
print $acme;
```

　↓

``` perl
use Acme::DWIM;
my $acme ... 'acme '... 3;
$acme ... s/a/A/g;
print $acme;

use Acme::Morse;
print "Hello world.";
```

　↓

``` perl
use Acme::Morse;
.--.-..--..---.-.--..--.-..--..---.-.--.
....---..-..---.-..-.--..---.--...-.---.
.....-...-...-.....-..-.-.-..--...--.--.
..--.--.----.--......-..---.-.-.----.--.
.-..---...--.--...-..--..---.-...-...-..
--.---...-.-.....-.-....
```

　これらはいずれも実行しているファイル自身を開き、ソースを一定のアルゴリズムで書きかえて保存するという処理を行う（Acme::Bleachを実行したプログラムは、実際にはスペースとタブに置き換わっている）。この技を利用したAcmeモジュールは多数存在する。

## Acme::Bleach::Numerically

**0.04** ([DANKOGAI](https://metacpan.org/author/DANKOGAI))

> *0から1の値があれば、人類の全知識を保存できる*

　どんなソースコードでも0と1の間の数値にする。☞[Acme::Bleach](#acmebleach)

``` perl
  use Acme::Bleach::Numerically;
  print "Hello, world!\n";
```

　　　　↓

``` perl
use Acme::Bleach::Numerically;
0.4392457861578127659540560257490698729528728586431142570313931376765957410833233568408201354287965858828163756324511452384364864343584071516932444207559818453480426914126155679696239531040191650390625
```

## Acme::BloodType

**0.01** ([ARODLAND](https://metacpan.org/author/ARODLAND))

> *血液型シミュレーション*

　遺伝子型（AOとかAAとか）か表現型（A型、B型など）を指定して生成したオブジェクトがまぐわうことで新たな血液型が誕生する。

``` perl
my $mary = Acme::BloodType->new({ genotype => "AA" });
my $bill  = Acme::BloodType->new({ phenotype => "O" });
my $baby = $mary->cross($bill);
print "It's a ", $baby->get_bloodtype, "!\n";
```

## Acme::BooK::Is::My::Bitch

**0.05** ([BOOK](https://metacpan.org/author/BOOK))

> *ちょっと素敵な話*

> 　2006年YAPC::EU[^5]において、Book（Acme::MetaSyntacticの作者）がある権利をオークションにかけた。それはCPANからモジュールを一つ選んで、その名前を彼の腕に入れ墨する権利である。このモジュールの作者がBookに尋ねた。
>
> 「オークションの時点で存在してるモジュールでなければダメか？」
>
> 「いいや」
>
> ぬかったな！
>
> （ドキュメントより）

　モジュール自体は☞[Acme::MetaSyntactic](M.md#acmemetasyntactic)のラッパーである。多くの愉快なメソッドが存在しているのでぜ使ってみるとよい。

　ちなみにXX is my bitchというのははかつてYAPC Europeで流行ったフレーズであるとのこと。

## Acme::Boolean

**0.7** ([GUGOD](https://metacpan.org/author/GUGOD))

> *PerlにBoolean型を導入するモジュールのラッパー*

　Perlには組み込みでboolean型がないが、CPANモジュールbooleanを使えば擬似的にtrueとfalseを導入できる。このモジュールはそのエイリアスを提供する。

trueを返す yes verifiable trusty accurate actual appropriate authentic authoritative correct dependable direct exact factual fitting genuine honest indubitable kosher lawful legal legitimate natural normal perfect precise proper pure regular right rightful sincere straight trustworthy truthful typical undeniable undesigning undoubted unerring unfaked unfeigned unquestionable veracious veridical veritable wash 。

falseを返す no untrue wrong incorrect errorneous fallacious untruthful nah apocryphal beguiling bogus casuistic concocted counterfactual deceitful deceiving delusive dishonest distorted erroneous ersatz fake fanciful faulty fictitious fishy fraudulent illusive imaginary improper inaccurate inexact invalid lying mendacious misleading misrepresentative mistaken phony sham sophistical specious spurious unfounded unreal unsound 。

　そして単に引数を返すso totally very definitely really certainly surely unquestionably just undoubtedly absolutely 。これらを組み合わせて下記のように。

``` perl
$that = so correct; # trueなり
```

　ところで no や not はperlの予約文字なので実際に使うのは難しかった。そこで NO や NOT が導入され、現在のバージョンではどの単語も大文字で使えるようになっている。

``` perl
$true = VERY NOT NOT YES;
```

## Acme::Boom

**3735928559** ([DGL](https://metacpan.org/author/DGL))

> *⊂二二（ ＾ω＾）二⊃ぶーん*

　上記一行説明はこのモジュールと何の関係もない。useするとセグメントフォルトする。ちなみにこのモジュールの\$VERSIONは0xdeadbeefである[^6]。

``` perl
$ perl –MAcme::Boom –E”say ‘good bye.’”
Segmentation fault
```

　セグメントフォルトを引き起こすコードは unpack "p", pack "L!", 1; である。セグフォルするモジュールでどのようにテストを書くのかというと、\$SIG{SEGV}を利用している。

``` perl
$SIG{SEGV} = sub {
  print "1..1\nok 1\n";
  exit 0;
};
```

　なお、CPANに存在するセグフォル誘発モジュールは他に☞[Acme](../01-chapter1.md#acme)::Segfaultがあるが、2007年にAcme::CoreDumpが、2011年にはAcme::SEGVがCPAN外で考案されている。どちらもYappo氏のものである。

## Acme::BOPE

**0.01** ([GARU](https://metacpan.org/author/GARU))

> *ポルトガル語*

　映画「Tropa de Elite」のBOPE（Batalhão de Operações Policiais Especiais[^7]）が使ってる言葉をPerlで利用できるようにする。映画本編とは何の関係もない。ドキュメントはポルトガル語（pt_BR）で書かれているので、訳　誰か　頼む。

## Acme::BottomsUp

**0.02** ([DAVIDRW](https://metacpan.org/author/DAVIDRW))

> *複数行にまたがった文を上下逆転させる*

　表題の通り、複数行にまたがるコードを逆転させる。☞[PPI](../01-chapter1.md#ppi)を使って実現。

``` perl
use Acme::BottomsUp;
my @arr = (1..10);
print            # lastly, display result
  join ":",        # and glue together
  map { $_**3 }   # then cube each one
  @arr          # first, start with numbers
;
```

　　　　　↓

``` perl
my @arr = (1..10);
@arr                  # first, start w/ numbers
  map { $_**3 }       # then cube each one
  join ":",           # and glue together
  print               # lastly, display result
;
```

## Acme::Brainfuck

**1.001001** ([JALDHAR](https://metacpan.org/author/JALDHAR))

> *Brainf\*ck*

　難読言語BrainfuckのPerl実装。だがBrainfuckは簡単だ。何しろ覚える命令は8個しかない。☞[ソースフィルタ](../01-chapter1.md#ソースフィルタ)を使用。

``` perl
#  +　ポインタのある箱の値に1足す。
#  -　ポインタのある箱の値から1引く。
#  >　ポインタを一つ前の箱に進める。
#  <　ポインタを一つ後ろの箱に戻す。
#  ,　入力されたデータを今いる箱の値に入れる。
#  .　今いる箱の値を出力する。
#  [　現在の箱の値が0ならポインタを対応する]の後ろに移動する。
#  ]　対応する[にポインタを戻す。
use Acme::Brainfuck;
my $answer = +++[>++++++<-]> ; # 18
```

上の魚の骨みたいのが、3×6である。

## Acme::Buckaroo

**1.02** ([KEVINRICE](https://metacpan.org/author/KEVINRICE))

> *バカルー・バンザイの８次元ギャラクシー*

　useすると、プログラムがバカルー・バンザイの登場人物に書き換わる。しかしプログラムは以前と同様に動作する。☞[Acme::Bleach](#acmebleach)

> 　バカルーは、高名な神経外科医で物理学者、そしてロックスターだ。彼は、おしゃれな科学者たちと「香港騎士団」というロックバンドを結成。同時に、ロケットエンジンを使った次元突破の実験で、彼（そして地球自体）は宇宙戦争の時代にタイムスリップしてしまう。こちらが物語を理解している間もなく、バカルーは残された数時間で世界を救うことに！（Amazon.co.jp商品詳細より[^8] ）

## Acme::Buffalo::Buffalo

**0.01** ([ZRUSILLA](https://metacpan.org/author/ZRUSILLA))

> *Buffalo buffalo Buffalo buffalo buffalo buffalo Buffalo buffalo.*

　引数'buffalo'を受け取って'buffalo'を返す関数Buffalo（第一引数が'buffalo'でない限りundefが返る）と、単に'buffalo'を返す関数buffaloを提供する。これにより、文法的に正しい英文“Buffalo buffalo Buffalo buffalo buffalo buffalo Buffalo buffalo”

をPerlで実行できる。

> "Buffalo buffalo Buffalo buffalo buffalo buffalo Buffalo buffalo."は、文法的に正しい英文で、同音異義語および同音異字がいかに難解な構文を作り出せるかを示した一例である。バッファロー大学准教授のウィリアム・J・ラパポートが最初にこの文を示した1972年以降、たびたび諸文献で議論されている。
>
> （http://ja.wikipedia.org/wiki/Buffalo_buffalo_Buffalo_buffalo_buffalo_buffalo_Buffalo_buffalo）

　なお、先の英文は参照先のwikipediaによると「ニューヨーク州バッファロー出身のアメリカバイソンは、同じコミュニティー出身のほかのアメリカバイソンにおびえているが、同時に同じコミュニティー出身のほかのアメリカバイソンをおびえさせてしまっている」となる。

## Acme::Buffy

**1.6** ([LBROCARD](https://metacpan.org/author/LBROCARD))

> *London.pmはBuffyがお好き*

　useするとソースを全てbuffyという単語に置き換える。しかしプログラムは以前と同様に動作する。☞[Acme::Bleach](#acmebleach)

``` perl
use Acme::Buffy;
print "Hello world";
```

　　　↓

``` perl
use Acme::Buffy;
  BUffY bUFFY BUffY bUFFY bUfFy buffy BUFfy     buFFY BufFy     BufFY   bUFfy BuFFY buffy       bufFy bUffy bUffY BuFfy BuffY   bUFfy BUfFY BUFFy       Buffy bUffY
  BuFFY BUFFy   BufFy BUFfy BUfFY buFfy BuffY   BuFfy   BUfFY bUffy     buFFy   BUffy   bUffy
```

　BuffyとはTVドラマ”Buffy the Vampire Slayer”（邦題「バフィー 〜恋する十字架〜」）のことで、London.pmでこのドラマが流行ったのだそうだ[^9]。

　Acmeモジュールの中には他にもいくつかBuffyに因むモジュールがある。

## Acme::Buga

**1.002** ([DVINCI](https://metacpan.org/author/DVINCI))

> *Buga Buga Buga*

　与えらえた文字を8進数換算してBuga　bUga　buGa　BugA　buga　BUGA　BUga　buGAに変換する。

``` perl
$ perl -MAcme::Buga -E'$b = Acme::Buga->new; say $b->encode("Test");'
buGa BUGA Buga BUga buGa BUGA BUga BugA BugA BUGA Buga

$ perl -MAcme::Buga -E'$b = Acme::Buga->new;\
say $b->decode("buGa BUGA Buga BUga buGa BUGA BUga BugA BugA BUGA Buga");'
```

## Acme::ButFirst

**1.00** ([PJF](https://metacpan.org/author/PJF))

> *先に実行されるブロックコード*

　優先的に実行されるブロックコードbut first（but firstでもよい）を導入する。ソースフィルタを使用。

``` perl
{
    print "Good morning!\n";
} but first {
    print "I need a coffee\n";
}
for my $count (1..10) {
    print "$count\n";
} but first {
    print "I can count to...";
}
```

---

[← A](A.md) | [凡例・索引](../02-chapter2.md) | [C →](C.md)


[^1]: http://www.donzoko.net/doc/memo/badexample.html

[^2]: Acme::BadExampleリリースは2004年。//演算子が実装されたPerl 5.10は2007年。

[^3]: https://github.com/bayashi/Test-Arrow/blob/master/.github/workflows/upload_cpan.yml

[^4]: http://www.cliff.biffle.org/esoterica/beatnik.htmlより

[^5]: "Perl Is My Pitch"というＴシャツのオークションがあった。

[^6]: http://ja.wikipedia.org/wiki/Hexspeak

[^7]: brazilian police's special operations squad

[^8]: http://www.amazon.co.jp/dp/B0002ZEXDS

[^9]: http://london.pm.org/about/faq.html#buffy
