# ２章　Acme大全：P

[← O](O.md) | [凡例・索引](../02-chapter2.md) | [R →](R.md)

## Acme::Padre::PlayCode

**0.13** ([FAYLAND](https://metacpan.org/author/FAYLAND))

> *Acme::PlayCodeのPadreプラグイン*

　Perl用IDEPであるPadre用のプラグイン。☞[Acme::PlayCode](#acmeplaycode)

## Acme::Palindrome

**0.1** ([CWEST](https://metacpan.org/author/CWEST))

> *回文*

　useするとプログラムのコードが上下左右ひっくりかえる。しかしコードは以前と全く同様に動きつづける。☞[Acme::Bleach](B.md#acmebleach)

``` perl
use Acme::Palindrome;
print "Hello World";
```

　↓

``` perl
use Acme::Palindrome;

;"dlroW olleH" tnirp
```

## Acme::Pano::Util

**0.011** ([HEYPANO](https://metacpan.org/author/HEYPANO))

> *Panoの習作モジュールであろう*

　文字列を\[a-zA-Z\]とアンダースコアと数字（ただし先頭は数字で始まらない）だけに変換するtoBarewordと、それを元の文字列に戻すfromBarewordを提供する。つまり、☞[裸の単語（ワード）](../01-chapter1.md#裸の単語ワード)に変換するということだ。

## Acme::Partitioner

**0.01** ([BJOERN](https://metacpan.org/author/BJOERN))

> *Partition refinementアルゴリズム*

　Partition refinementアルゴリズムのためのインターフェース。

SYNOPSIS他ドキュメントみても今いちよくわからない……？

## Acme::PBP

**0.00_01** ([KANE](https://metacpan.org/author/KANE))

> *Perlベストプラクティス*

　Perlベストプラクティスに関係するモジュール。ドキュメントがほとんどないため、「London Perl Workshopメモその7：Perl Best Practices（Perlベストプラクティス再考）」[^1]より引用する。

> このベストプラクティスには若干疑問点があるので、独自のルールをAcme::PBPとして書いてみた、というのがトークの趣旨。
>
> \* タブ文字をソースコード中に書くのは禁止
>
> \* barewordなファイルハンドルは使わない→これは元のPBPと同じポリシーだがチェックの仕方が独自なのでソース参照とのこと。
>
> \* プロトタイプ禁止→同じく
>
> \* 正規表現にいつでも/xmsのスイッチをつけなければいけない、というのには反対
>
> 　　　　　　→Acme::PBPではxmsを強制的に削除
>
> \* POD→最後に書かなくてはいけないってどうよ
>
> \* Smart::CommentsはInline::Fileと一緒に動かない→削除
>
> \* 10.0.1といったバージョン番号の付け方はよくない。\<=\>で比較できない→禁止

　内部でPerl::TidyとPPIを利用。開発者リリースのため、インデックス化されていない。本書で取り上げるべきかどうか迷ったが、一応入れておくことにした。

## Acme::PDF::rescale

**0.2** ([HERVE](https://metacpan.org/author/HERVE))

> *習作ということか*

　CPANにアップロードする練習で作成されたモジュール。PDFをリスケールするpdfrescaleが同梱されている。

## Acme::People::Happy

**0.05** ([SKIM](https://metacpan.org/author/SKIM))

> *ハピハピ*

　are_you_happyとeverybodyメソッドを持つオブジェクトを生成する。

``` perl
 use Acme::People::Happy;
 my $people  = Acme::People::Happy->new;
 say $people->are_you_happy; # Yes, i'm.
 say $people->everybody;     # Everybody can be happy.
```

以上です。

## Acme::PERL::Autocorrect

**1.20110629** ([CHROMATIC](https://metacpan.org/author/CHROMATIC))

> *PERLをPerlに直す*

　このモジュールはPerlの間違いを訂正してくれる。どんな間違いかというと、PERLではなく、Perlということ。というわけで、useすると実行時に定数文字列"PERL"を"Perl"に変更する。

``` perl
use Acme::PERL::Autocorrect;
print "Hello PERL!\n";
# => Hello Perl!
print ‘PE’ . ‘RL’ . “\n";
# => Perl
```

　Acmeモジュールの中では珍しくoptimizerを使っていて、OPコード自体を書き換えている。

## Acme::PERLANCAR::Dummy

## Acme::PERLANCAR::Dummy::POD

## Acme::PERLANCAR::DumpImportArgs

## Acme::PERLANCAR::Prime

## Acme::PERLANCAR::Test::Dependency::One

## Acme::PERLANCAR::Test::Dependency::Three

## Acme::PERLANCAR::Test::Dependency::Two

## Acme::PERLANCAR::Test::Images

## Acme::PERLANCAR::Test::MetaCPAN::HTML

## Acme::PERLANCAR::Test::Versioning

以上、10モジュールは「はじめに」で述べたように解説しない。

## Acme::Perl::Consensual

**0.002** ([TOBYINK](https://metacpan.org/author/TOBYINK))

> *Perlの性的同意年齢*

　Perlのバージョンが性的同意年齢に達しているかどうかをチェックする。……自分で書いていながら何を言ってるのかよくわからないが、各国に対応している。

``` perl
use Acme::Perl::Consensual;
use Test::More;

my $jp = Acme::Perl::Consensual->new(locale => 'jp');

ok not $jp->perl_can('5.14.0'); # 2011-05-14リリース
ok     $jp->perl_can('5.001');  # 1995-03-13リリース
ok     $jp->perl_can('5.005');  # 1998-07-22リリース
```

> 「日本の刑法176条（強制わいせつ罪）の規定においては、男女ともに性的同意年齢は13歳に設定されている。（中略）性的同意年齢に達した人間は性的主体として法的に認められる。この性的主体としての権利とは望まない性行為に対し拒む権利である。」（Wikipedia:性的同意年齢[^2]より）

レビューには星１つのマジレスがついている。

## Acme::Perl::VM

**0.006** ([GFUJI](https://metacpan.org/author/GFUJI))

> *PurePerlなPerl5仮想マシン*

　Perlのコードはperlによってパース、コンパイルされPerl仮想マシン（これもperl）によって実行される。そのPerl仮想マシン（VM）をPerlで実装している。

``` perl
BEGIN{ $ENV{APVM} = 'trace' }

use Acme::Perl::VM;

run_block {
    my $foo = 2;
    print 1+$foo;
};
```

　↓

``` perl
.entersub(&__ANON__) VOID
.nextstate(main acme_perl_vm.pl:5) VOID
.const(2) SCALAR
.padsv($foo) INTRO SCALAR REF MOD SPECIAL
.sassign VOID KIDS STACKED
.nextstate(main acme_perl_vm.pl:6) VOID
.pushmark SCALAR
.const(1) SCALAR
.padsv($foo) SCALAR
.add SCALAR KIDS
.print SCALAR KIDS
.leavesub KIDS
```

> Perlディストリビューションにはコンパイルされた構文木にアクセスするためのモジュールが用意されており，B - The Perl Compilerと呼ばれています。 APVMはこのBモジュールを利用して構文木を解釈・実行するモジュールです。
>
> （日本語ドキュメントより）

　モジュールの作者曰く、このモジュール自身は役に立たないが、このとき得た知識が元でText::Xslateができたので無駄ではなかったと[^3]。

## Acme::PerlML

**1.00** ([ADAMK](https://metacpan.org/author/ADAMK))

> *XMLなPerl*

　useするとプログラムから見苦しいPerlコードが消えて、代わりに洗練されたXMLに書き換わる。しかしコードは以前と全く同様に動きつづける。☞[Acme::Bleach](B.md#acmebleach)

``` perl
print "Hello World";
```

　　↓

``` perl
<document><statement><token_word>print</token_word><token_whitespace> </token_whitespace><token_quote_double>&quot;Hello World&quot;</token_quote_double><token_structure>;</token_structure></statement><token_whitespace>
</token_whitespace><token_whitespace>
</token_whitespace></document>
```

## Acme::PerlTidy

**0.02** ([XERN](https://metacpan.org/author/XERN))

> *ソースコードの美化向上*

　プログラムを実行する度にPerl::Tidyを使ってコードを綺麗にしてくれる。☞[Acme::Bleach](B.md#acmebleach)

``` perl
use Acme::PerlTidy;

sub test{
my ($mes)=@_;
print $mes,"\n";
}
```

　　↓

``` perl
use Acme::PerlTidy;

sub test {
    my ($mes) = @_;
    print $mes, "\n";
}
```

## Acme::PETEK::Testkit

**1.00** ([PETEK](https://metacpan.org/author/PETEK))

> *下記の説明を参照*

　YAPC::NA 2005で作者がテスター用の小道具サンプルコードとして公演に使ったモジュール。

## Acme::PGPSign

**0.01** ([UNDERMINE](https://metacpan.org/author/UNDERMINE))

> *PGP署名*

　useするとプログラムをPGPで署名されたものに書き換える。しかしコードは以前と全く同様に動きつづける。Crypt::OpenPGPを利用している。☞[Acme::Bleach](B.md#acmebleach)

## Acme::Phlegethoth

**1.05** ([RCAPUTO](https://metacpan.org/author/RCAPUTO))

> *ここは地獄の一丁目*

　useするとプログラムはアクロ語[^4]に書き換わる。しかしコードは以前と全く同様に動きつづける。クトゥルー[^5]にプログラムをアウトソーシングするのに最適。

``` perl
use Acme::Phlegethoth;
print "goodbye, world!\n";
```

　　↓

``` perl
use Acme'Phlegethoth;
ia ia! ph'kaDIShtU r'lUHOr NilGh'RI syHA'N fM'LatgH nNNNw h'sgn'wAhl gOf'nn H'thROD hlIRgH SLL'hA NgTHARaNAk r'lUh nAFlgOtha VUlGtm YA NAfLr'Luh!  F'Syha'N ThRod y'bthnK goF'NNnYTH kADIShTU nnNsgN'WAhl!  nNNhAI wgaH'n tHRoDor naLi'hee VULgTlaGLN!  'aI Hai R'luhNytH UaAAH gnaIiHoth y [Text ends abruptly.]
```

　ソースを見るとroll_sanity_checkなどが実装されている。

　昨年（2012年）の春は「這いよれ! ニャル子さん」[^6]がネットでブームだったのでこのモジュールの需要が増える！　わけもなく……

　しかし今年（2013年）の春は「這いよれ! ニャル子さんW」が放映されてこのモジュールの需要が増える！　わけもなく……　☞[Acme::Bleach](B.md#acmebleach)

　それはともかく、この名状しがたきAcmeモジュールを活用して、あなたのプログラミングライフを有意義なも窓に！　窓に！

## Acme::Pi

**3.1415** ([ETHER](https://metacpan.org/author/ETHER))

> *3月14日はΠの日*

　このモジュールは

``` perl
$Acme::Pi::VERSION = atan2(1,1) * 4;
```

が全てである。ディストリビューションとしてはバージョン3.1であるが、モジュール自体は3.14159265358979である。実際にはPAUSEにあげるために下記のコードとなっている。

``` perl
my $version = atan2(1,1) * 4; $Acme::Pi::VERSION = "$version";
```

　これはPAUSEサーバがモジュールのバージョンを取得するのに\$VERSIONと書かれている行をevalしていたためである。CPAN上の\$VERSIONの扱いについてはhttp://www.dagolden.com/index.php/2191/real-versions-on-cpan/ (Real \$VERSIONs on CPAN)などを参照。

バージョン3.1415で変数\$πがインポートされるようになった。

　なお、3月14日はπの日である。ということで、その日にリリースされている（2014 QA Hackathon in Lyonにて）。

## Acme::Pi::Abrahamic

**7.77** ([ASHLEY](https://metacpan.org/author/ASHLEY))

> *アブラハムの宗教[^7]的な意味でのΠ*

　3を返すpi()を導入する。

``` perl
use Acme::Pi::Abrahamic;
my $pi = pi(); # 3
```

　もしもこのモジュールが日本で作られていたら、恐らくAcme::Pi::JP::Oyosoとかどうとか名づけられていたことだろう。

## Acme::PIA::Export

**0.019** ([CHRWIN](https://metacpan.org/author/CHRWIN))

> *あってるかどうか自信ない*

　www.arcor.deメールアカウント付属のプライマリ相互運用機能アセンブリウェブアプリケーションからデータをエクスポートする。この説明であってる？

## Acme::Pills

**0.01** ([SODASODA](https://metacpan.org/author/SODASODA))

> *皮肉か何か？*

　ソースはAcme::Incorporatedそのもの。パッケージ名だけAcme::Pillsになっているので、このままでは動かないはず。作者は薬販売のサイトになっている……？☞[Acme::Incorporated](I.md#acmeincorporated)

## Acme::Pinoko

**0.02** ([PAWAPAWA](https://metacpan.org/author/PAWAPAWA))

> *ピノコ語*

　与えた日本語を、手塚治虫の漫画『ブラック・ジャック』に登場するピノコのしゃべり方に変換する。

``` perl
use Acme::Pinoko;
use utf8; binmode(*STDOUT, ':utf8');
my $pinoko = Acme::Pinoko->new();
print $pinoko->say('先生の奥さんなのよ'), "\n";
# 先生のおくたんなのよさ
```

　作者曰く、「ブラック・ジャック（秋田文庫 Ver.）全１７巻を読み漁って」ルールを構築したとのこと[^8]。

## Acme::Plack::Middleware::Acme::Werewolf

**0.02** ([MAKAMAKA](https://metacpan.org/author/MAKAMAKA))

> *Plack版Acme::Apache::Werewolf*

　ApacheモジュールであるAcme::Apache::WerewolfをPlack::Middlewareに移植したもの。　☞[Acme::Apache::Werewolf](A.md#acmeapachewerewolf)　☞[P](../03-chapter3.md#p)SGIとPlcak

``` perl
use Plack::Middleware::Acme::Werewolf;

my $handler = builder {
    enable "Plack::Middleware::Acme::Werewolf", moonlength => 4;
    sub {
        [ 200, ['Content-Type' => 'text/plain'], ['ok'] ];
    };
};
```

## Acme::PlayCode

**0.12** ([FAYLAND](https://metacpan.org/author/FAYLAND))

> *コードを弄る*

　プラガブルにコードを色々操作する。ダブルクォートをシングルクォートに変えたり、printで使われる.（ドット）を,（カンマ）に変えたり。

## Acme::Playwright

**0.02** ([SIFUKURT](https://metacpan.org/author/SIFUKURT))

> *ステガノグラフィ*

　データ隠蔽モジュール……　テキストを入れると関係ない文に変換してくれる。

## Acme::please

**0.01** ([DAVIDNICO](https://metacpan.org/author/DAVIDNICO))

> *礼儀正しい変数*

　一定の確率で、空文字か予め指定した文字列を返すtie変数。　デフォルトでは25%の確率で空文字、75%の確率で' please'を返す。また、暗黙的に変数\$pleaseがインポートされる。

## Acme::PM::Barcelona

**0.06** ([ALEXM](https://metacpan.org/author/ALEXM))

> *Barcelona.PM*

　2009年9月のソフトウェアフリーダムデイでBarcelona.pmが行った12の5分間トークの内容。7年ぶりにアップデートされ0.05になったが特に内容は変わっていないもよう。

## Acme::PM::Berlin::Meetings

**202009.26** ([SREZIC](https://metacpan.org/author/SREZIC))

> *次回のBerlin.PMのミーティング日時を取得する*

　Berlin.PMの次回のミーティングを取得できる。

``` perl
use Acme::PM::Berlin::Meetings;
my ($dt) = next_meeting(1); # DateTimeオブジェクトが返る
# 引数で何回分かを指定できる。戻り値はリスト
```

## Acme::PM::Paris::Meetings

**200905.04** ([DOLMEN](https://metacpan.org/author/DOLMEN))

> *次回のParis.PMのミーティング日時を取得する*

　表題の通り。

## Acme::Pod::MathJax

**0.03** ([JBERGER](https://metacpan.org/author/JBERGER))

> *All your math are belong to us！*

　Webブラウザ上で数式を表示するJavaScriptライブラリにMathJaxというものがある。このモジュールはpod部分にHTMLソースが仕込まれており、search.cpan.orgでドキュメントを閲覧するとMathJaxを使用して数式を表示する。　☞[Acme::XSS](X.md#acmexss)

<img src="../media/image5.png" width="343" height="322" alt="acme_mathjax" />

## Acme::PodOnly

**0.001003** ([HAARG](https://metacpan.org/author/HAARG))

> *PODファイルだけ*

　PODファイルだけのディストリビューションがCPANにインデックスされるかの実験。 cpanm install などはできるが metacpan 上では見つからない。

## Acme::POE::Acronym::Generator

**1.20** ([BINGOS](https://metacpan.org/author/BINGOS))

> *POEは何の略？*

　POE[^9]は何の頭文字を意味するのか[^10]？　これは人類共通の課題で、人々は色々な展開名を考えている。このモジュールはランダムにPOEの名前を生成する。

　辞書ファイルへのパスや単語リストを渡すことができるが、デフォルトでも若干の単語を用意しているようだ。例えば"Purple Orange Elephant"とか。

## Acme::POE::Knee

**1.12** ([BINGOS](https://metacpan.org/author/BINGOS))

> *みんな大好きポニー*

　POE::Knee、つまり「ポニー」。みんなが大好きなPony[^11]。そして、みんな競馬好きじゃない？　ということで、このモジュールはPOEを使ってお馬のレースを行う。

``` perl
use Acme::POE::Knee;
my $pony = new Acme::POE::Knee;
$pony->race();
```

　↓スタート

``` perl
Starting pony       acme
Starting pony    Co-Kane
Starting pony        MJD
Starting pony    Abigail
Starting pony      dngor
Pony        MJD has reached stage   1
Pony      dngor has reached stage   1
Pony      dngor has reached stage   2
Pony    Abigail has reached stage   1
Pony       acme has reached stage   1
Pony    Co-Kane has reached stage   1
Pony        MJD has reached stage   2
Pony      dngor has reached stage   3
Pony      dngor has reached stage   4
Pony        MJD has reached stage   3
Pony       acme has reached stage   2
Pony      dngor has reached stage   5
Pony       acme has reached stage   3
Pony    Co-Kane has reached stage   2
Pony    Abigail has reached stage   2
Pony      dngor has reached stage   6
Pony    Abigail has reached stage   3
Pony        MJD has reached stage   4
Pony    Co-Kane has reached stage   3
Pony    Co-Kane has reached stage   4
Pony      dngor has reached stage   7
Pony       acme has reached stage   4
Pony    Abigail has reached stage   4
Pony    Co-Kane has reached stage   5
Pony       acme has reached stage   5
Pony        MJD has reached stage   5
Pony    Abigail has reached stage   5
Pony      dngor has reached stage   8
Pony    Co-Kane has reached stage   6
Pony      dngor has reached stage   9
Pony    Abigail has reached stage   6
Pony       acme has reached stage   6
Pony        MJD has reached stage   6
Pony      dngor has reached stage  10
Pony        MJD has reached stage   7
Pony       acme has reached stage   7
Pony    Co-Kane has reached stage   7
Pony    Abigail has reached stage   7
Pony       acme has reached stage   8
Pony    Abigail has reached stage   8
Pony      dngor has reached stage  11
dngor won the race!
```

　勝ったかな？

## Acme::POE::Tree

**1.022** ([RCAPUTO](https://metacpan.org/author/RCAPUTO))

> *クリスマスツリー*

　IO::TtyとCursesを使って、ぴかぴか光るクリスマスツリーを画面に表示する。

``` perl
perl -MAcme::POE::Tree -e 'Acme::POE::Tree->new()->run()'
```

　　↓

``` perl
|                                            |                                           |
|                                           \|/                                          |
|                                         --=O=--                                        |
|                                           /|\                                          |
|                                         /  |  \                                        |
|                                       /         \                                      |
|                                     /   o         \                                    |
|                                       /         \                                      |
|                                     /    o        \                                    |
|                                   /         o       \                                  |
|                                 /    o                \                                |
|                                   / o          o    \                                  |
|                                 /       o        o    \                                |
|                               /                         \                              |
|                             /                     o     o \                            |
|                               /         o         o     \                              |
|                             /              o              \                            |
|                           /      o           o      o       \                          |
|                         /                         o           \                        |
|                           /     o        o            o     \                          |
|                         /                        o        o   \                        |
|                       /                         o               \                      |
|                     /                       o                     \                    |
|                       /            o         o         o        \                      |
|                     /         o        o        o            o    \                    |
|                   /                          o                      \                  |
|                 /       o                                             \                |
|                   /            o          o                   o     \                  |
|                 /            o                            o           \                |
|               /                      o     o             o              \              |
|             / o                                       o                   \            |
|                                                                                        |
|                                                                                        |
```

　電飾部分がカラフルにキラキラ光る。映像をお見せできないのが残念である。

## Acme::Pointer

**0.03** ([CODEHEX](https://metacpan.org/author/CODEHEX))

> *deref( Acme::Ref )*

　リファレンスを文字列内に埋め込むとHASH(0x2953d8)のような形式で展開される。この文字列は単なる文字列であるので、ここからリファレンスを辿ったりすることはできない。しかしこのモジュールが提供するderefは展開された文字列からリファレンス先を返す。

　以上の文言は同様のモジュール Acme::Ref からコピペした。このモジュールでは HASH() や CODE() のところを省いた文字列を渡してデリファレンスする pointer も提供している。　☞[Acme::Ref](R.md#acmeref)

## Acme::Pony

**1.001002** ([DCANTRELL](https://metacpan.org/author/DCANTRELL))

> *ポニー*

　useするとプログラムから見苦しいPerlコードが消えて、代わりに可愛らしいポニーに書き換わる。しかしコードは以前と全く同様に動きつづける。……やっぱりbuffyなのか。☞[Acme::Bleach](B.md#acmebleach)　☞[Acme::Buffy](B.md#acmebuffy)

``` perl
print "Hello World";
```

　　↓

``` perl
        buf
       fYBUffY
       buFFYbUf
      fYbUFfyBUF
     fYBuffYbUFFy
       buffyBuffY
       bufFybuffY        buF
      fYbUffYBuffYBuFFybuFFyB
 UfFYBUfFYbuffybUffYBUfFyBuFFY
BuF   FybUffYBUffyBUfFYbufFybUF
  fyB   uffYbuFFyBUFfybUfFybuffY
          bUff   ybUFFYBuFfYBUFF
          yBuF       fYbufFybUFF
           ybU         ffyBuffYb
           UF        FYB uF fYBU
           FF        yB  uX  XX
         XXX             XX
         XXX             XX
```

## Acme::Pony::Pink

**0.003** ([TOBYINK](https://metacpan.org/author/TOBYINK))

> *コードがピンクのポニーに！*

　Perlスクリプトをみんなが大好きなポニー（ってかユニコーンっぽい。マイリトルポニーのキャラ？）のgifアニメアイコンに変換するよ。でもperl –xで起動すればもとのスクリプトとして動作するよ！

``` perl
# 同梱のperl-pink-ponyで簡単に……
# hello.plはprint “Hello World!\n”;

$ perl-pink-pony hello.pl pink_pony.gif

$ perl –x pink_pony.gif
Hello World!
```

![](../media/image6.png)

　Acme::Pony::Pink内に格納されている画像データにソースが埋め込まれる。perlの–xオプションはPerlスクリプトが埋め込まれているファイルに対して#! とperlが含まれている行までを無視させる。

☞[Acme::Pony](#acmepony)　☞[Acme::POE::Knee](#acmepoeknee)

## Acme::Postmodern::Perl

**0.11** ([FWIE](https://metacpan.org/author/FWIE))

> *ポストモダンなPerl*

　ポストモダンなPerlを必要とするモジュール。次期安定版バージョンを要求する。バージョン0.10時点ではPerl 5.32だったが、このバージョンではPerl 7 を要求する！　現時点では cpanm などでインストールできないので、直接インストールしてね。 ☞[Perl 7](../01-chapter1.md#perl-7)

　また、このモジュール自身、Perl 5.12から導入されたpackage Name version構文が取り入れられている（当時最先端だった）。☞[Acme::Very::Modern::Perl](V.md#acmeverymodernperl)

## Acme::PPIx::MetaSyntactic

**0.004** ([TOBYINK](https://metacpan.org/author/TOBYINK))

> *変数名をAcme::MetaSyntacticのテーマに*

　与えたコードの変数名、関数名をAcme::MetaSyntacticのテーマに従って書き換える。デフォルトのテーマは"haddock"である。

　引数themeで他のテーマを指定できるとあるが実際には機能していない模様（0.04で直っている？）。☞[Acme::MetaSyntactic](M.md#acmemetasyntactic)　☞[PPI](../01-chapter1.md#ppi)

## Acme::Prereq::A

**0.01** ([MSCHILLI](https://metacpan.org/author/MSCHILLI))

> *Acme::Prereq::Bを見よ*

　このモジュール自体は何もしないが、インストールするのにAcme::Prereq::Bが必要である。☞[Acme::Prereq::B](#acmeprereqb)

``` perl
Recursive dependency detected:
    Acme::Prereq::A
 => M/MS/MSCHILLI/Acme-Prereq-A-0.01.tar.gz
 => Acme::Prereq::B
 => M/MS/MSCHILLI/Acme-Prereq-B-0.01.tar.gz
 => Acme::Prereq::A.
Cannot continue.
```

## Acme::Prereq::B

**0.01** ([MSCHILLI](https://metacpan.org/author/MSCHILLI))

> *Acme::Prereq::Aを見よ*

　このモジュール自体は何もしないが、インストールするのにAcme::Prereq::Aが必要である。☞[Acme::Prereq::A](#acmeprereqa)

``` perl
Recursive dependency detected:
    Acme::Prereq::B
 => M/MS/MSCHILLI/Acme-Prereq-B-0.01.tar.gz
 => Acme::Prereq::A
 => M/MS/MSCHILLI/Acme-Prereq-A-0.01.tar.gz
 => Acme::Prereq::B.
Cannot continue.
```

## Acme::Prereq::BigDistro

**0.02** ([BBYRD](https://metacpan.org/author/BBYRD))

> *Acme::Prereq::Aを見よ*

　このモジュール自体は何もしない。巨大なディストリビューションを模してインストール・アンインストールのテストをするためのもの。

☞[Acme::Prereq::A](#acmeprereqa)　☞[Acme::Prereq::B](#acmeprereqb)　☞[Acme::Prereq::None](#acmeprereqnone)

## Acme::Prereq::C

**0.01** ([CONTRA](https://metacpan.org/author/CONTRA))

> *Acme::Prereq::DとAcme::Prereq::Eに依存*

　このモジュール自体は何もしない。インストールするのにAcme::Prereq::D, Acme::Prereq::Eが必要である。DとEはFが必要だが、DとEでそぞれ必要とするバージョンが排他なので実際にはインストールできない。Cのインストールに失敗した後、 改めてF をインストールしてからならCをインストールできる。分かりにくいな。　☞[Acme::Prereq::D](#acmeprereqd) ☞[Acme::Prereq::E](#acmeprereqe)

## Acme::Prereq::D

**0.03** ([CONTRA](https://metacpan.org/author/CONTRA))

> *Acme::Prereq::Fに依存*

　このモジュール自体は何もしない。インストールするのにバージョン1.0以下のAcme::Prereq::Fが必要である。☞[Acme::Prereq::F](#acmeprereqf)

## Acme::Prereq::E

**0.03** ([CONTRA](https://metacpan.org/author/CONTRA))

> *Acme::Prereq::Fに依存*

　このモジュール自体は何もしない。インストールするのにバージョン2.0以上のAcme::Prereq::Fが必要である。☞[Acme::Prereq::F](#acmeprereqf)

## Acme::Prereq::F

**2.00** ([CONTRA](https://metacpan.org/author/CONTRA))

> *Acme::Prereq::DとAcme::Prereq::Eに依存されてる*

　Acme::Prereq::CはAcme::Prereq::DとAcme::Prereq::Eに依存して、DとEはこのFに依存している。ただしバージョン違いなので 一発でC がインストールされる日は来ないだろう。お疲れ様、このモジュールは依存していない。

　他の依存モジュールが何もしないの対し、このモジュールにはそれぞれ　One と Two を print するメソッド one(), two() が実装されている。

☞[Acme::Prereq::C](#acmeprereqc)　☞[Acme::Prereq::D](#acmeprereqd)　☞[Acme::Prereq::E](#acmeprereqe)

## Acme::Prereq::Itself

**0.01** ([CONTRA](https://metacpan.org/author/CONTRA))

> *自分自身に依存*

　このモジュール自体は何もしない。インストールするのに Acme::Prereq::Itself 自身が必要である。当然インストール前にはインストールされていないので cpanm install のような方法ではインストールに失敗する。

## Acme::Prereq::None

**0.01** ([MSCHILLI](https://metacpan.org/author/MSCHILLI))

> *何もいらない*

　このモジュール自体は何もしないし、インストールするのに必要な依存モジュールもない。☞[Acme::Prereq::A](#acmeprereqa)　☞[Acme::Prereq::B](#acmeprereqb)

## Acme::PrettyCure

**0.1.3** ([MIKIHOSHI](https://metacpan.org/author/MIKIHOSHI))

> *プリキュア！*

　日本のアニメ「プリキュア」シリーズのデータを得られる。

``` perl
use Acme::PrettyCure;
use Encode;

my @allstar =  Acme::PrettyCure->girls('AllStar');    # 全てのシリーズ
my @first    = Acme::PrettyCure->girls;               # 無印
my @mh       = Acme::PrettyCure->girls('MaxHeart');   # マックスハート
my @five     = Acme::PrettyCure->girls('Five');       # GoGo!
my $now      = Acme::PrettyCure->now;                 # 現在放映中

my @girls = Acme::PrettyCure->girls('Fresh');

for my $girl ( @girls ) {
    printf ( "%s (%d)\n", encode_utf8($girl->name), $girl->age );
    $girl->transform;
    print encode_utf8($girl->name), "\n";
}
```

　各プリキュアオブジェクトはtransformで変身する（かけ声がSTDOUTに出力される）。変身前は本来の名前、変身後はプリキュアとしての名前となる。

　言うまでもなく、無印やマックスハートのキュアブラックとキュアホワイトなどのように、二人一緒でないと変身できない場合にはtransformの引数に相方を渡さなければならない。ところでこの項目がやたらと説明が詳しいと言われることがあるが、気のせいである。

　バージョン0.07からターミナルの環境によっては変身時の名乗りが各キャラのシンボルカラーで表示されるようになった。0.08では公式サイトから画像を取得しaviewを利用してターミナルに表示できる機能が試験的に追加された[^12]。

　2012年度放映の「スマイルプリキュア！」ではキュアピースが変身時の名乗りでジャンケンを行うのだが、これも再現されている。

　このバージョンは「ドキドキ！プリキュア」まで対応しているが、残念ながら2014年以降放映されたているプリキュアシリーズには対応していない。

``` perl
my $peace = Acme::PrettyCure::Girl::CurePeace->new;
$peace->challenge_with_jankenpon; # (グー|チョキ|パー)♪
$peace->challenge_with_jankenpon(3); # 各話数での結果
```

　なお、誠にどうでもいいことであるが、筆者の一押しはキュアルージュである。

``` perl
$ perl -MAcme::PrettyCure::Girl::CureRouge
  -lwe"Acme::PrettyCure::Girl::CureRouge->new->transform"
情熱の赤い炎、キュアルージュ!
```

## Acme::PricelessMethods

**0.01** ([COG](https://metacpan.org/author/COG))

> *値はつけられない*

　これは本当にすごいモジュールだ。newすると以下の真偽判定メソッドを持つオブジェクトが生成される。

``` perl
is_perl_installed       # Perlがインストールされていたら真
is_machine_on           # マシンが動いてたら真
universe_still_exists   # 宇宙がまだ存在していたら真
is_program_running      # プログラムが実行されていれば真
is_time_moving_forward  # 時間が進むなら真
is_true_true            # 真値が真値なら真
```

　全て（universe_still_existsすら）実際に真偽を判定している。ちなみにソースの一部を抜粋するとこんな感じ。

``` perl
sub is_machine_on {
    return 1 if return 1;
}

sub is_true_true {
    if (1) {
        return 1;
    }
    else {
        return 1;
    }
}
```

　is_machine_on はreturn 1できるなら動いているから1を返す（本当か？）。また、is_true_true が偽なら偽は真だから、どちらにしろ1というわけだ。

　というわけで、価格を比較すると

> PerlMonksに登録　……無料
>
> Perlの勉強　　　　……\$40
>
> YAPCへの参加　　……\$100
>
> YAPCでPerlトレ　……\$200
>
> このモジュールがつくれるようになる……超高額！
>
> （ドキュメントより）

## Acme::PriPara

**0.04** ([ANATOFUZ](https://metacpan.org/author/ANATOFUZ))

> *プリパラ*

　日本のアニメ「プリパラ」のキャラクター情報を取得できる。バージョンが上がってついにセリフがつくようになった。

``` perl
use Acme::PriPara;

my ($laara, $mirei, $sophy, $sion, $dorothy, $reona)
                           = Acme::PriPara->main_members;

say $dorothy->name; # ドロシー・ウェスト
say $dorothy->say;  # テンションマーックス!

# プリパラタウンへ
$dorothy->pripara_change( $reona ); # 彼女にはレオナが必要
say $dorothy->costume_brand;
say $dorothy->color;
```

## Acme::ProgressBar

**1.129** ([RJBS](https://metacpan.org/author/RJBS))

> *素晴らしいプログレスバー*

　一見すると、時間のかかる処理の残り時間をグラフィカルに表示してくれる素敵モジュールに見える。

``` perl
progress {  # 時間のかかる処理  };
#  Progress: [==        ] 8s remaining
```

　しかし実際には、progress()にコードリファレンスを渡すと最初に1度だけ実行され、かかった時間が計測される。後は9回繰り返したと仮定して残り時間がカウントダウンされる。

## Acme::PSON

**0.05** ([TOMYHERO](https://metacpan.org/author/TOMYHERO))

> *JSONではなくPSON*

　JSON[^13]ならぬPSON(PerlScript Object Notation)用モジュール。Data::Dumperでダンプ、evalするだけ。

## Acme::Python

**0.01** ([IAMCAL](https://metacpan.org/author/IAMCAL))

> *本当のpythonプログラム*

　useするとプログラムから見苦しいPerl構文が消えて、代わりにパイソンの話し言葉に書き換わる。すなわち、蛇のシャーという音（hiss）に変換される。しかしコードは以前と全く同様に動きつづける。☞[Acme::Bleach](B.md#acmebleach)

``` perl
use Acme::Python;
print "Hello World";
```

　　↓

``` perl
Hisssssssssssssssss
hisssss Hissss hisss Hiss hisss Hissss hiss
（省略）
```

## Acme::Pythonic

**0.47** ([FXN](https://metacpan.org/author/FXN))

> *Pythonチックなプログラミング*

　useするとPython風の書き方ができるようになる。ソースフィルタを利用。

> ・ブロックはインデントで表され、{}の代わりに最初に:をつける
>
> ・簡単な文はセミコロンの代わりに改行で分けられる
>
> ・制御フロー内の式は()で括らなくて良い

``` perl
# ドキュメントから
for my $n in 1..100:
    while $n != 1:
        if $n % 2:
            $n = 3*$n + 1
        else:
            $n /= 2
```

## Acme::Pythonic::Functions

**0.40** ([HLUBENOW](https://metacpan.org/author/HLUBENOW))

> *Pythonチックな関数*

　プログラミング言語Pythonのベーシックな関数と同機能のものをPerlに導入する。たくさんあるのでドキュメントを参照されたし。3年ぶりのバージョンアップでprintの代わりにprontが導入された。そしてさらに5年ぶりのバージョンアップがなされprontからpyprintになった。

---

[← O](O.md) | [凡例・索引](../02-chapter2.md) | [R →](R.md)


[^1]: http://googlewhacks.blogspot.com/2008/02/london-perl-workshop7perl-best.html　眠人氏が2008年にロンドンで発表された公演をメモされている。

[^2]: http://ja.wikipedia.org/wiki/%E6%80%A7%E7%9A%84%E5%90%8C%E6%84%8F%E5%B9%B4%E9%BD%A2

[^3]: http://twitter.com/#!/\_\_gfx\_\_/status/40401444737785856

[^4]: ラヴクラフトの作品に出てくる架空の古代言語。

[^5]: Cthulhu。ラヴクラフトの作品に登場する邪神。

[^6]: http://ja.wikipedia.org/wiki/%E9%80%99%E3%81%84%E3%82%88%E3%82%8C!\_%E3%83%8B%E3%83%A3%E3%83%AB%E5%AD%90%E3%81%95%E3%82%93

[^7]: ユダヤ教、キリスト教、イスラム教

[^8]: http://pawafuru.com/pg/perl/227.html

[^9]: CPANモジュールの一つ。"portable multitasking and networking framework for Perl "。

[^10]: 元々は"persistent object environment"から来ているらしい。

[^11]: Ponie及び関連のParrot等については、http://oreilly.com/news/parrotstory_0401.html、http://www.perl.com/pub/a/2004/01/09/survey.html （邦訳 http://www.geocities.jp/ogaponman/TechnoInf/Perl/survey.html）参照。

[^12]: 現在は画像のリンク切れのため表示できないようだ。

[^13]: JavaScript Object Notation。http://tools.ietf.org/html/rfc4627
