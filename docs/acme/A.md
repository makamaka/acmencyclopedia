# ２章　Acme大全：A

[← 0-9](0-9.md) | [凡例・索引](../02-chapter2.md) | [B →](B.md)

## Acme::Acotie

**0.02** ([YAPPO](https://metacpan.org/author/YAPPO))

> *名前空間クラッシャー*

　Class::Inspectorを用いて関数名とその対応する関数をシャッフルする。下記の例ではprint foo()はfoo, bar, bazのいずれかを出力する。

``` perl
use Acme::Acotie;
sub foo { print "foo"; }
sub bar { print "bar"; }
sub baz { print "baz"; }
print foo(), "\n"; # foo or bar or baz
```
## Acme::Addslashes

**0.001003** ([JAITKEN](https://metacpan.org/author/JAITKEN))

> *PHPのaddslashes関数をPerlでも*

　革命的で魔法のようなプログラミング言語PHPにはaddslashes()という関数がある。☞[PHP](../01-chapter1.md#php)　これは特定の文字（シングルクォート、ダブルクォート、バックスラッシュ、NUL）の前にバックスラッシュを挿入してユーザーが入力した文字列内の危険なキャラクタをエスケープしようというものだ。なんと素晴らしい[^2]。

　Perlには長らくこのような便利関数がなかったが、このモジュールはaddslashesを提供する！　しかも、もっと高度な機能で！

1.キャラクタの後ろといわず、キャラクタそのものにスラッシュを叩き込む

2.一部のキャラクタといわず、全部のキャラクタにスラッシュを叩き込む

> なぜ全ての文字にスラッシュを加えない？　スラッシュを増やせばコードはより安全になる。これは科学的事実だ。証拠はないけど科学的事実だ。

すごい、さすがPerlのaddslashes！（Perl 5.12以降で動作）

``` perl
use 5.012;
use Acme::Addslashes qw(addslashes);

my $unsafe_str       = "foo'); DROP TABLE foo; --";
my $totally_safe_str = addslashes( $unsafe_str );

say $totally_safe_str;
# ↓
```

**/////////////////////////**

``` perl
# foo'); DROP TABLE foo; --
```

　`[これはすごい][これはひどい]`

## Acme::ADEAS::Utils

**0.02** ([ALEXDEAS](https://metacpan.org/author/ALEXDEAS))

> *習作モジュール*

　引数に渡した数値の合計を返す関数sum()を提供。

☞[習作モジュールとしてのAcme](../01-chapter1.md#習作としてのacmeモジュール)

## Acme::Affinity

**0.0111** ([GENE](https://metacpan.org/author/GENE))

> *2人の親密度を計算*

　質問と回答と重要度を与えて2人の親密度を計算する。どのような計算かというと、出会い系サイトOkCupidの創業者のひとりが相性の背後にあるアルゴリズムを解説するYoutube「出会いサイトのしくみ」を参考にしている。

## Acme::Aheui

**0.05** ([RAKJIN](https://metacpan.org/author/RAKJIN))

> *プログラミング言語아희*

　ハングルを組み合わせて記述するプログラミング言語、아희（アフイ）のPerl実装。仕様についてはhttps://aheui.github.io/specification.enを参照。

``` perl
use Acme::Aheui;
use utf8;

local $/;
my $interpreter = Acme::Aheui->new( source => <DATA> );

$interpreter->execute();
# print 'Hello, world!'

__DATA__
밤밣따빠밣밟따뿌
빠맣파빨받밤뚜뭏
돋밬탕빠맣붏두붇
볻뫃박발뚷투뭏붖
뫃도뫃희멓뭏뭏붘
뫃봌토범더벌뿌뚜
뽑뽀멓멓더벓뻐뚠
뽀덩벐멓뻐덕더벅
```

## Acme::AirRead

**0.05** ([KOJIMAGI](https://metacpan.org/author/KOJIMAGI))

> *空気読まない系モジュール*

　空気を読むためのアクセサ。っていうか読まないアクセサ。デフォルトで英語、ドイツ語の空気（airとluft）を含む文字列に対してはundefを返す。詳細については空気読んで、とのこと。

``` perl
use Acme::AirRead;

write_air(
    air     => 'cant read air',
    declair => 'cant read near air',
    kuuki   => ‘can read’
);
my $air     = read_air('air');     # undef
my $declair = read_air('declair'); # undef
my $kuki    = read_air('kuuki');   # can read
```

## Acme::AjiFry

**0.09** ([MOZNION](https://metacpan.org/author/MOZNION))

> *アジフライ語*

　日本語⇔アジフライ語[^3]の変換を行う。

``` perl
use Acme::AjiFry;
my $aj  = Acme::AjiFry->new();
my $str = $aj->to_AjiFry('はろおぱある');
# 山岡食え食えああアジフライ食えアジフライ山岡食え食え社主食え食え食えああお刺身
print $aj->to_Japanese( $str );
```

## Acme::Akashic::Records

**0.01** ([DANKOGAI](https://metacpan.org/author/DANKOGAI))

> *Perlからアカシックレコードにアクセスする*

　アカシックレコード[^4]には、この宇宙で起きた全ての出来事が記録されているという。ということは、アカシックレコードにはアカシックレコード自身に記録されている記録のことも書かれていて、さらその記録の中にはアカシックレコードに記録されているアカシックレコードの記録の内容が記録されて……

　それはともかく、某人力検索サイトでの「アカシックレコードをPerlから読みたいのですがモジュールありますか。CPANを軽く捜しましたが見当たりません」という質問[^5]に応えるべく、このモジュールは作成された。

``` perl
use 5.010;
use Acme::Akashic::Records;
my $akashic = Acme::Akashic::Records->access;
say $akashic;
# 以下、いずれも↑と同じ値が返る
say $akashic->get;
say $akashic->foo_bar;
say $akashic->[0];
say $akashic->[123];
say $akashic->{hogeratta};
say $akashic->();
say <$akashic>;
```

　上記のように、どのような方法でアクセスしても、アカシックレコードはアカシックレコードを返す。デリファレンスしても同じ。

``` perl
say $$akashic;
say $$$$$$$akashic;
say $$$$$$$$$$$$$$$$$$$$$$$$$$$$$$akashic;
```

　あとコンストラクタもnewだろうがaccessだろうが何でもよい。

## Acme::Albed

**0.03** ([HAOYAYOI](https://metacpan.org/author/HAOYAYOI))

> *アルベド語*

　　与えたアルファベット及び日本語ひらがなを「ファイナルファンタジーＸ」[^6]等に登場するアルベド族の言葉に変換する。

``` perl
use utf8;
use Acme::Albed;
my $albed    = Acme::Albed->new;
my $hiragana = 'こんにちは';
my $albedian = $albed->to_albed( $hiragana );
# => ヨンシヒマ
$hiragana = $albed->from_albed( $albedian );
# => こんにちは
```

## Acme::ALEXEY::Utils

**0.04** ([ALEXEY](https://metacpan.org/author/ALEXEY))

> *習作モジュール*

　引数に渡した数値の合計を返す関数sum()を提供。

☞[習作モジュールとしてのAcme](../01-chapter1.md#習作としてのacmeモジュール)

## Acme::AlgebraicToRPN

**0.02** ([THECRAMPS](https://metacpan.org/author/THECRAMPS))

> *逆ポーランド記法*

　代数的表記を逆ポーランド記法に変換する。変換するだけだ。計算は自力で。

``` perl
$rpn = Acme::AlgebraicToRPN->new;
@RPN = $rpn->eval($equation); # 3+4 => (3 4 add)
```

## Acme::Alien::\_\_cpu_model

**0.001** ([ATHREEF](https://metacpan.org/author/ATHREEF))

> *\_\_cpu_modelを提供*

　古いGCCや最近のClangの中にはGLFW（OpenGL用ライブラリの一種）のようなライブラリが依存しているシンボル\_\_cpu_modelを欠いているものがある。

　このパッケージはリンクのためだけに\_\_cpu_modelの定義を提供する。実際には使えないのが関数を利用しない限りはちゃんとコンパイルができるという寸法。

☞[Alien::\*](../01-chapter1.md#alien)

## Acme::Alien::DontPanic

**2.2900** ([PLICEASE](https://metacpan.org/author/PLICEASE))

> *パニクるな*

　Alien::Baseシステムの有効性をテストするためのモジュール。このモジュールはAcme::Ford::Prefectによって必要とされるライブラリlibdontpanicインストールのためのツール（同梱のBuild.PL、libdontpanicアーカイブ）であり、このモジュール自体は何もしない。モジュール名のDontPanicは「銀河ヒッチハイク・ガイド」の表紙に書かれている「パニクるな」（Don't Panic）からか。

☞[Alien::\*](../01-chapter1.md#alien)　☞[Acme::Ford::Prefect](F.md#acmefordprefect)　☞[42](../01-chapter1.md#42)

## Acme::Alien::DontPanic2

**2.2901** ([PLICEASE](https://metacpan.org/author/PLICEASE))

> *パニクるな*

　Acme::Alien::DontPanicと同等。違いはAlien::Base + Alien::Buildという点。

☞[Alien::\*](../01-chapter1.md#alien)　☞[Acme::Alien::DontPanic](#acmealiendontpanic)　☞[Acme::Ford::Prefect2](F.md#acmefordprefect2)　☞[42](../01-chapter1.md#42)

## Acme::AliG

**0.0102** ([IRONCAMEL](https://metacpan.org/author/IRONCAMEL))

> *アリ・Ｇ*

　このモジュールをuseすると、与えたテキストをアリ・Ｇの話す言葉に変換する関数aligを導入する。アリ・Ｇ[^7]とは、イギリスで制作されたコメディの主人公。

``` perl
use Acme::AliG;
print alig('We are good Perl Mongers.');
# => We is wicked Perl Mongers.
```

## Acme::AllThePerlIsAStage

**0.01** ([DMUEY](https://metacpan.org/author/DMUEY))

> *Perlの各フェース*

　BEGIN、INIT、CHECKやENDなどの各フェーズの実行順を理解するための便利モジュール。☞[BEGINとEND](../01-chapter1.md#beginとend)

``` perl
$ perl -e 'use Acme::AllThePerlIsAStage;'
Acme::AllThePerlIsAStage - And so it BEGINs … (${^GLOBAL_PHASE} is 'START')
Acme::AllThePerlIsAStage::AndAllTheMenAndWomenJAPH - And so it BEGINs … (${^GLOBAL_PHASE} is 'START')
Acme::AllThePerlIsAStage::AndAllTheMenAndWomenJAPH - BEGIN 1 (${^GLOBAL_PHASE} is 'START')
Acme::AllThePerlIsAStage::AndAllTheMenAndWomenJAPH - BEGIN 2 (${^GLOBAL_PHASE} is 'START')
Acme::AllThePerlIsAStage::AndAllTheMenAndWomenJAPH - UNITCHECK 2 (${^GLOBAL_PHASE} is 'START')
Acme::AllThePerlIsAStage::AndAllTheMenAndWomenJAPH - UNITCHECK 1 (${^GLOBAL_PHASE} is 'START')
Acme::AllThePerlIsAStage::AndAllTheMenAndWomenJAPH - Global Scope 1 (${^GLOBAL_PHASE} is 'START')
Acme::AllThePerlIsAStage::AndAllTheMenAndWomenJAPH - Global Scope 2 (${^GLOBAL_PHASE} is 'START')
Acme::AllThePerlIsAStage::AndAllTheMenAndWomenJAPH - inside import() (${^GLOBAL_PHASE} is 'START')
Acme::AllThePerlIsAStage - BEGIN 1 (${^GLOBAL_PHASE} is 'START')
Acme::AllThePerlIsAStage - BEGIN 2 (${^GLOBAL_PHASE} is 'START')
Acme::AllThePerlIsAStage - UNITCHECK 2 (${^GLOBAL_PHASE} is 'START')
Acme::AllThePerlIsAStage - UNITCHECK 1 (${^GLOBAL_PHASE} is 'START')
Acme::AllThePerlIsAStage - Global Scope 1 (${^GLOBAL_PHASE} is 'START')
Acme::AllThePerlIsAStage - Global Scope 2 (${^GLOBAL_PHASE} is 'START')
Acme::AllThePerlIsAStage - inside import() (${^GLOBAL_PHASE} is 'START')
Acme::AllThePerlIsAStage - CHECK 2 (${^GLOBAL_PHASE} is 'CHECK')
Acme::AllThePerlIsAStage - CHECK 1 (${^GLOBAL_PHASE} is 'CHECK')
Acme::AllThePerlIsAStage::AndAllTheMenAndWomenJAPH - CHECK 2 (${^GLOBAL_PHASE} is 'CHECK')
Acme::AllThePerlIsAStage::AndAllTheMenAndWomenJAPH - CHECK 1 (${^GLOBAL_PHASE} is 'CHECK')
Acme::AllThePerlIsAStage::AndAllTheMenAndWomenJAPH - INIT 1 (${^GLOBAL_PHASE} is 'INIT')
Acme::AllThePerlIsAStage::AndAllTheMenAndWomenJAPH - INIT 2 (${^GLOBAL_PHASE} is 'INIT')
Acme::AllThePerlIsAStage - INIT 1 (${^GLOBAL_PHASE} is 'INIT')
Acme::AllThePerlIsAStage - INIT 2 (${^GLOBAL_PHASE} is 'INIT')
Acme::AllThePerlIsAStage - END 2 (${^GLOBAL_PHASE} is 'END')
Acme::AllThePerlIsAStage - END 1 (${^GLOBAL_PHASE} is 'END')
Acme::AllThePerlIsAStage::AndAllTheMenAndWomenJAPH - END 2 (${^GLOBAL_PHASE} is 'END')
Acme::AllThePerlIsAStage::AndAllTheMenAndWomenJAPH - END 1 (${^GLOBAL_PHASE} is 'END')
```

## Acme::Alt::Dep::Test

**0.000001** ([INGY](https://metacpan.org/author/INGY))

> *Acme::Math::XSを参照*

　この作者の他のモジュールAlt::Acme::Math::XS::EUMMのための依存テスト用モジュール。☞[Acme::Math::XS](M.md#acmemathxs)を参照

## Acme::Ane

**0.01** ([SIXEIGHT](https://metacpan.org/author/SIXEIGHT))

> *姉*

　姉オブジェクト。作者のサイト[^8]をみると習作モジュールらしい。そのページには他にもCPAN Authorとしてpauseに登録するまでの手順が丁寧に説明されている。また、CPANにはないがGithubにはAcme::Imoutoも存在している[^9]。

``` perl
use Acme::Ane;
my $ane = Acme::Ane->new($your_object);
if ($ane->is_ane) {
  say "$ane is ane";
}
# あるいはane関数をインポートできる
use Acme::Ane "ane";
my $ane = ane $obj;
```

## Acme::Anything

**0.04** ([JJORE](https://metacpan.org/author/JJORE))

> *どんなモジュールでも*

　useしたモジュールが存在しなくともエラーにならなくなる。

``` perl
use Acme::Anything;
use Acme::Taizen::2013;  # このモジュールがなくとも大丈夫
```

　例えばuse HogeするとperlはHogeモジュールを@INCにセットされているパスを前から順に検索する。パスの代わりに@INCにコードリファレンスやINCメソッドを持ったオブジェクトを入れておくと、そのコードが実行される。このモジュールは下記のコードを@INCの後ろに突っ込んでくれる。

``` perl
push @INC, sub {
  open my ($fh), '<', \1 or die "Can't open a psudeo-file: $!";
  return $fh;
};
```

　なお、openの第3引数にスカラーリファレンスを渡すとリファレンス先がファイルの中身とみなされる。よって"\1"は、ただ1というデータがはいったファイルとして扱われる[^10]。☞[Acme::Nothing](N.md#acmenothing)

## Acme::Apache::Werewolf

**1.05** ([RBOW](https://metacpan.org/author/RBOW))

> *月に代わってForbiddenよ！*

　銀の弾丸ともいえるApacheモジュール。満月になるとサイトにアクセスしてもForbiddenになる。これで狼人間が来ても安心。Apacheが狼人間になるわけではない。

　Astro::MoonPhaseを利用して月齢を取得している。設定ファイル内のMoonLengthで満月とみなす期間を設定できる。

``` perl
<Directory /myhome>
    PerlAccessHandler Acme::Apache::Werewolf
    PerlSetVar MoonLength 2
</Directory>
```

## Acme::APHILIPP::Utils

**0.05** ([APHILIPP](https://metacpan.org/author/APHILIPP))

> *習作モジュール*

　引数に渡した数値の合計を返す関数sum()を提供。

☞[習作モジュールとしてのAcme](../01-chapter1.md#習作としてのacmeモジュール)

## Acme::Archive::Mbox

**0.01** ([IANK](https://metacpan.org/author/IANK))

> *Mboxをアーカイブに*

　TarやZipになりかわり、Mboxファイルをアーカイブに利用する。

``` perl
my $archive = Acme::Archive::Mbox->new();
$archive->add_file('filename');
$archive->add_data('file/name', $contents);
$archive->write('foo.mbox');
```

## Acme::Array::MaxSize

**0.03** ([CHOROBA](https://metacpan.org/author/CHOROBA))

> *配列に制限を設定する*

　下記のように配列に制限を設定できる。上限を超えると警告を発し、それ以上

配列が大きくなることはない。

``` perl
tie my @array, 'Acme::Array::MaxSize', 3;

@array = (1..5);
say join(",", @array);

# Array too long at array_maxsize.pl line 8.
# Array too long at array_maxsize.pl line 8.
# 1,2,3
```

unshiftやspliceによる挿入の場合は後に追加したものが有効となるのに注意。

``` perl
@array = ();
unshift(@array, 1..5); # = splice(@array, 0, 0, 1..5)
say join(",", @array);

# Array too long at array_maxsize.pl line 13.
# 3,4,5
```

## Acme::ARUHI::Utils

**0.05** ([ARUHI](https://metacpan.org/author/ARUHI))

> *ARUHIによる習作モジュールか*

　引数に渡した数値の合計を返す関数sum()を提供。PAUSE ID ARUHIによるCPANにモジュールをアップする習作モジュールであろう。

習作モジュールとしてのAcme

## Acme::AsciiArt2HtmlTable

**0.01** ([COG](https://metacpan.org/author/COG))

> *ascii文字をHTMLテーブルにする*

　ascii文字からHTMLのテーブルタグを生成する。

``` perl
use Acme::AsciiArt2HtmlTable;
my $table = "ggggggggrrrrrrrrrrrrrr";
my $html = aa2ht( { td => { width => 3 , height => 3 } } , $table);
```

上記は

``` perl
<style>
.default td { height:1px; width:1px; }
.default tr {  }
</style>
<table class="default" border="0" cellpadding="0" cellspacing="0">
<tr><td bgcolor="00ff00"></td><td bgcolor="00ff00"></td>
<td bgcolor="00ff00"></td>
<td bgcolor="00ff00"></td><td bgcolor="00ff00"></td>....
```

のような具合に。色の対応づけは変更可能。サンプルファイルに素敵な例があるので参照されたし。

## Acme::AsciiArtFarts

**0.03** ([LTP](https://metacpan.org/author/LTP))

> *www.asciiartfarts.comからアスキーアートをとってくる*

　アスキーアートが大量に登録されているhttp://www.asciiartfarts.com/ からアスキーアートをとってくる。

## Acme::AsciiArtinator

**0.04** ([MOB](https://metacpan.org/author/MOB))

> *ascii artにPerlコードを埋め込む*

　表題の通り。☞[Acme::EyeDrops](E.md#acmeeyedrops)に似ている。

``` perl
# testファイルから
use Acme::AsciiArtinator;

my $art = '
XXXXXXXXXXXXXXX
 XXXXXXXXXXXXX
  XXXXXXXXXXX
   XXXXXXXXX
    XXXXXXX
     XXXXX
      XXX
       X';
my $code = '$_="rst";print"Hello",", ","world!\n" if /st/;';

print join( '', asciiartinate( code => $code, art => $art) );
```

　↓

``` perl
$_="rst";;print
 "Hello",", ",
  "world!\n"
   if /st/;#
    #######
     #####
      ###
       #
```

## Acme::AsciiEmoji

**1.00** ([LNATION](https://metacpan.org/author/LNATION))

> *絵文字（顔文字）*

　use するとテキスト絵文字（顔文字）を出力する関数が大量に導入される。

``` perl
$ perl -MAcme::AsciiEmoji -E"say table_flip"
(╯°□°）╯︵ ┻━┻
$ perl -MAcme::AsciiEmoji -E"say surprised"
（　ﾟДﾟ）
```

## Acme::AtIncPolice

**0.02** ([YTURTLE](https://metacpan.org/author/YTURTLE))

> *@INCをサブルーチンで汚染させない*

　@INCにサブルーチンリファレンスを入れるとモジュールのパスが見つからない場合にそのサブルーチンリファレンスが実行される。便利と思われるかもだが、時にはこの仕組みによって混乱をきたすこともあるだろう。

　そこでこのモジュールを予めuseしておくと、サブルーチリファレンスが@INCに入ってきたときにdie してくれる。☞[@INC](../01-chapter1.md#inc)　☞[Acme::Code::Police](C.md#acmecodepolice)

``` perl
use Acme::AtIncPolice;

BEGIN {
    push @INC, sub {
        my ($coderef, $filename) = @_;
        print "$filename\n";
        my $text = q{die 'フハハ、この@INCは乗っ取った！'};
        open( my $fh, '<', \$text );
        return $fh;
    };
}

use Foo;
```

例えば上記のようなコードを実行すると、このモジュールが例外を投げる。

``` perl
Acme::AtIncPolice does not allow contamination of @INC …
```

## Acme::Auggy

**0.003** ([AUGGY](https://metacpan.org/author/AUGGY))

> *トーク用モジュール*

　"Auggy!"と表示するsay_auggyが提供される。デモ用だそうである。律儀にしっかりバグレポートが報告されている。

## Acme::AutoColor

**0.03** ([CAVAC](https://metacpan.org/author/CAVAC))

> *色の名前っぽい関数を自動生成*

　未定義の関数を呼び出されたとき、色の名前っぽかったら16進数形式かRGB形式で数値を返す。

``` perl
use Acme::AutoColor;
my $red   = RED();    # 'ff0000'を返す
my @green = GREEN();  # (0, 255, 0)を返す
```

　名前は大文字小文字可。AUTOLOADとGraphics::ColorNamesを利用している。

☞[AUTOLOAD](../01-chapter1.md#autoload)

## Acme::AutoLoad

**0.08** ([BBB](https://metacpan.org/author/BBB))

> *超軽量自動ローダというか、このモジュール自体を動的に取得*

``` perl
# MAGIC LINE
use lib do{use IO::Socket;eval<$a>if print{$a=new IO::Socket::INET 82.46.99.88.58.52.52.51}84.76.83.10};

use some::cpan::module;
my $obj = some::cpan::module->new;
```

　上記「マジックライン」を記述すると、 “R.cX” というホストの 443ポートに接続して Acme::AutoLoad をダウンロード、以降はこのモジュールが use していないモジュールを自動でインストールしてくれるようになる。

注意として

1\. ネットワーク接続が必要

2\. 遅い

3\. ダウンロードしたモジュールはキャッシュディレクトリに保存

4\. 現時点ではPurePerlしか対応してない

5\. 重要なモジュールは予めインストールしておけ

とのこと。マジックラインはワンライナーでも使えるようにクォートとか一切していない。ぱっと見どこに繋がるか分からなくて怖いわ。

☞[@INC](../01-chapter1.md#inc) ☞[Acme::Everything](E.md#acmeeverything)

## Acme::AutoloadAll

**0.005** ([DRAKO](https://metacpan.org/author/DRAKO))

> *どこかにあった関数を呼び出す*

　このモジュールをuseした後になんらかの関数を呼び出した際、その名前空間に存在しなくても、ここまでuseないしrequireされた他のモジュール内に存在している関数を探して呼び出してくれる。

``` perl
use Scalar::Util (); # 何もインポートしない
use Acme::AutoloadAll;
# インポートしてないから本来ならエラーなのだが……
if (looks_like_number(42)) {
    print "number\n";
}
# Scalar::Util::looks_like_numberを呼び出してくれた
```

UNIVERSAL::AUTOLOADを使うことでどんなパッケージからでも使える。newはやたら色んなモジュールが使っているのでnewの呼び出しには気を付けること。

☞[AUTOLOAD](../01-chapter1.md#autoload)　☞[Acme::Everything](E.md#acmeeverything)　☞[UNIVERSAL](../01-chapter1.md#universal)

## Acme::Automatix

**0.12** ([CONTRA](https://metacpan.org/author/CONTRA))

> *Github Actions の実験*

　Github Actions である upload-to-cpan[^11] のデモとして使われている。よってこのモジュール自体は何もしない。

☞[Acme::BayaC](B.md#acmebayac)

## Acme::AwesomeQuotes

**0.02** ([CARWASH](https://metacpan.org/author/CARWASH))

> *すごいクォーテーションマークがつく*

　文字列を与えるとゴージャスなクォーテーションマークがついた文字列にして返すGetAwesomeが導入される。

``` perl
use Acme::AwesomeQuotes;
print  GetAwesome('awesome quotes');
# => `àwesome quoteś´
```

　具体的には下記の処理が加わり正規化形式Cとなる。

　・アクサングラーブ（バッククォート）とアクサンテギュで囲まれる

　・最初の文字にアクサングラーブが追加される。

　・最後の文字にアクサンテギュが追加される。

## Acme::AXP::Utils

**0.06** ([AXP](https://metacpan.org/author/AXP))

> *習作モジュール*

　『続・初めての Perl 改訂第2版』の21章の練習。引数に渡した数値の合計を返す関数sum()を提供。　☞[習作モジュールとしてのAcme](../01-chapter1.md#習作としてのacmeモジュール)

---

[← 0-9](0-9.md) | [凡例・索引](../02-chapter2.md) | [B →](B.md)


[^2]: この関数はセキュリティ上よろしくないので事あるごとに使わないことが推奨されている。

[^3]: 「アジフライ語は、『おさかな天国』で知られる全国漁業協同組合連合会（JF全漁連）が、お魚の食品としての普及を目指して開発した人工言語である。」

    http://ja.uncyclopedia.info/wiki/%E3%82%A2%E3%82%B8%E3%83%95%E3%83%A9%E3%82%A4%E8%AA%9E（※アンサイクロペディアであることに注意）

[^4]: http://ja.wikipedia.org/wiki/%E3%82%A2%E3%82%AB%E3%82%B7%E3%83%83%E3%82%AF%E3%83%AC%E3%82%B3%E3%83%BC%E3%83%89

[^5]: http://q.hatena.ne.jp/1286016172

[^6]: PS2用のゲーム。他のプラットフォームでも提供されいている。

[^7]: http://ja.wikipedia.org/wiki/%E3%82%A2%E3%83%AA%E3%83%BBG

[^8]: http://sixeight.hatenablog.com/entry/2015/02/18/181324

[^9]: http://hisaichi5518.hatenablog.jp/entry/2015/02/18/205243

[^10]: 1のリファレンスなのは、モジュールはuseされたら真値を返さないといけないため。

[^11]: https://github.com/thibaultduponchelle/action-upload-to-cpan
