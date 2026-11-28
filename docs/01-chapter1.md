# １章　Acmeの一歩

<a name="chapter1-index"></a>**索引**（143項目）

[Perl、Acmeの基礎知識](#perlacmeの基礎知識) · [Perl](#perl) · [Perl6](#perl6) · [Raku](#raku) · [Perl 7](#perl-7) · [perlの実行](#perlの実行) · [perldoc](#perldoc) · [cpandoc](#cpandoc) · [Perlモジュール](#perlモジュール) · [CPAN](#cpan) · [名前空間](#名前空間) · [Acme](#acme) · [PAUSE](#pause) · [\$VERSION](#version) · [パッケージ名](#パッケージ名) · [インデックス化されない](#インデックス化されない) · [昔ながらのモジュールのインストール](#昔ながらのモジュールのインストール) · [cpanmによるお手軽なモジュールのインストール](#cpanmによるお手軽なモジュールのインストール) · [cpm](#cpm) · [モジュールの依存関係（prerequisites = prereqs）](#モジュールの依存関係prerequisites--prereqs) · [cpanfile](#cpanfile) · [Carton](#carton) · [Carmel](#carmel) · [tool-chain～モジュールビルダー、デプロイメントツール](#tool-chainモジュールビルダーデプロイメントツール) · [Dist::Zilla](#distzilla) · [色々なPerlのバージョンを使う](#色々なperlのバージョンを使う) · [plenvによるPerlのインストール](#plenvによるperlのインストール) · [Bundle::\*とTask::\*](#bundleとtask) · [習作としてのAcmeモジュール](#習作としてのacmeモジュール) · [Alien::\*](#alien) · [POD](#pod) · [テスト!　テスト!!　テスト!!!](#テストテストテスト) · [CPAN Testers](#cpan-testers) · [サブルーチン](#サブルーチン) · [変数](#変数) · [ハッシュとランダムなキー](#ハッシュとランダムなキー) · [変数宣言](#変数宣言) · [シジル](#シジル) · [暗号みたいな変数](#暗号みたいな変数) · [\$aと\$b](#aとb) · [リファレンス](#リファレンス) · [Perl 5.14以降のデリファレンス、のその後](#perl-514以降のデリファレンスのその後) · [後置デリファレンス](#後置デリファレンス) · [型グロブ](#型グロブ) · [シンボルテーブル](#シンボルテーブル) · [レキシカルスコープ](#レキシカルスコープ10) · [裸の単語（ワード）](#裸の単語ワード) · [ファットアロー演算子](#ファットアロー演算子) · [evalと例外](#evalと例外) · [正規↑表現↓](#正規表現) · [bless](#bless) · [@ISA](#isa) · [UNIVERSAL](#universal) · [tie変数](#tie変数) · [use](#use) · [no](#no) · [エクスポート、インポート](#エクスポートインポート) · [@INC](#inc) · [%INC](#inc-1) · [UTF8フラグ](#utf8フラグ) · [プラグマ](#プラグマ) · [use strict;](#use-strict) · [use feature;](#use-feature) · [use utf8;](#use-utf8) · [use base と use parent](#use-base-と-use-parent) · [overload](#overload) · [use version](#use-version) · [COREとCORE::GLOBAL](#coreとcoreglobal) · [debuggerモード](#debuggerモード) · [名前空間DB](#名前空間db) · [名前空間Devel](#名前空間devel) · [プロトタイプ](#プロトタイプ) · [定数](#定数) · [第一引数のサブルーチンリファレンス](#第一引数のサブルーチンリファレンス) · [波括弧の前のプラス（+{ }）](#波括弧の前のプラス-) · [コンテキスト](#コンテキスト) · [boolean](#boolean) · [0E0](#0e0) · [!!!0](#0) · [後置のif](#後置のif) · [シグナル](#シグナル) · [opcode（オプコード）](#opcodeオプコード) · [B::Deparse](#bdeparse) · [42](#42) · [サブルーチンの属性](#サブルーチンの属性) · [lvalue](#lvalue) · [間接オブジェクト記法](#間接オブジェクト記法) · [...（yada yada演算子）](#yada-yada演算子) · [say](#say) · [switch](#switch) · [\~~（スマートマッチ演算子）](#スマートマッチ演算子) · [try catch](#try-catch) · [XSとPP](#xsとpp) · [AUTOLOAD](#autoload) · [goto &subroutine](#goto-subroutine) · [ソースフィルタ](#ソースフィルタ) · [Keyword::Simple](#keywordsimple) · [PadWalker](#padwalker) · [PPI](#ppi) · [LWP](#lwp) · [Furl](#furl) · [Moose](#moose) · [WAF類](#waf類) · [ORM類](#orm類) · [テンプレートエンジン](#テンプレートエンジン) · [PSGIとPlack](#psgiとplack) · [ithread](#ithread) · [forks](#forks) · [Coro](#coro) · [stableperl](#stableperl) · [POE](#poe) · [らくだ](#らくだ) · [リャマ](#リャマ) · [アルパカ](#アルパカ) · [ポニー](#ポニー) · [Parrot](#parrot) · [Pugs](#pugs) · [Rakudo](#rakudo) · [PHP](#php) · [Python](#python) · [Ruby](#ruby) · [LISP](#lisp) · [The Perl Foundation (TPF)](#the-perl-foundation-tpf) · [PM](#pm) · [YAPC](#yapc) · [YAPC::Asia](#yapcasia) · [アドベントカレンダー](#アドベントカレンダー) · [CPANTS](#cpants) · [AnnoCPAN](#annocpan) · [BackPAN](#backpan) · [DarkPAN](#darkpan) · [NoPAN](#nopan) · [OrePAN](#orepan) · [FrePAN](#frepan) · [PrePAN](#prepan) · [MetaCPAN](#metacpan) · [AnPAN](#anpan) · [KanPAN](#kanpan) · [search.cpan.org](#searchcpanorg) · [PBP](#pbp) · [BEGINとEND](#beginとend) · [最後の1;](#最後の1) · [\_\_END\_\_](#__end__)

### Perl、Acmeの基礎知識

　本書のAcmeモジュール解説部分では「yada yada演算子」や「ソースフィルタ」といった読者がある程度Perlに慣れていることを前提とする単語が頻出する。そのため、Perl初学者・初心者には何のことかわからず、戸惑うことは想像に難くない。

　そこで、この章では、Perlを始めたばかりの人が知っておくと本書理解の助けになると思われる単語を出来る限り収録した。これらの用語を予め知っておけば、本書を2.56倍は楽しめるかもしれない気分になるかもしれない。また昨今のPerl界隈（どこ？）で流行しているトピックも筆者の独断と偏見で取り上げている。これだけで本書はオライリー社の『続・初めてのPerl』3冊分の価値を……すみません、寝言は寝て言うべきでした。

　各用語の正確性・妥当性には出来る限りの努力を払おうとしたが、正確性・妥当性を犠牲にしても、なお得られる「何か」があるために、結構適当なことを書いてたりする。このセクションで得た知見を誰かに真顔で話すなどということは避けた方が無難であることを、予めお断りしておく。

　それと、このセクションでモジュールの例としてAcme::Taizenという名が出てくるが、これは本書執筆時点では架空のCPANモジュールである。今後もしかして実際にこの名前のモジュールがCPANにアップされるかもしれない。

### Perl

　Perl（パール）とは世に数多あるプログラミング言語のうちの一つである。もっとも今この本をお読みになっている方はPerlが何であるかご存知のはず……といえるかというと、そうでもない。というのも、本書をお渡しすることになるうちの少なからぬ人々から「Perlって何ですか？」と言われるからである。ぐぬぬ。

　しかしご安心を。今現在Perlについて全くわからなくとも、この章を読みすすめれば「なるほどPerlとはberlのようなものであったか！」と膝を叩いて膝の皿が割れて病院へ駆け込めること請け合いである。

　話を戻すと、Perlは前世紀（たぶん20世紀）にLarry Wallによって作られた。正規表現に強いと専らの噂である。☞[正規↑表現↓](#正規表現)

　現在も開発は進んでおり、本書執筆時点での安定した最新バージョンは5.30系（5.34.0）である。5.35など奇数は開発バージョンなので、偶数版を使うと良い。Perlのインストールにはperlbrewあるいはplenvを使うのがお勧めだ。

　Perlで記述されたソースコードを実行するプログラム自体は、小文字表記でperlと書き表す。perlは現在のところ実用に耐える唯一のPerlの処理系である。

　本書で取り上げているモジュールの多くは5.8以降を前提としているが、中にはかなり古いバージョンでも動くものもあるし、逆に5.12や5.16以降でないと動かないものもある。後述するPerl6と区別して現在のPerlをPerl5と表現することがしばしばある。また、Perl 7が登場することが2020年に発表された（別項）。

　なお、Perl 5.6より前のバージョンでは5.00503といった表記であったため、互換性の観点からプログラム内でPerlのバージョンを比較するには5.008001などの数値を使うことが多い（001部分はマイナーバージョン）。

``` perl
if ( $] < 5.008 ) { # $]は実行しているperlのバージョン
    print "Perl 5.8より前のバージョン";
}
```

　上記の\$\]は実行中のPerlのバージョンを表す特殊変数である。他に\$^Vがあるが、こちらは表示が若干違う（☞[use version](#use-version)）。

``` perl
$ perl -E'say $]'
5.020000
$ perl -E'say $^V'
v5.20.0
```

　また、Perl6という今のPerl5系統とは全く異なるものも開発されている。Perl6は仕様であり、その実装は複数あるが、現在は収れんしてきている。

☞[Raku](#raku)　☞[Perl6](#perl6)　☞[Pugs](#pugs)　☞[Rakudo](#rakudo)　☞[Parrot](#parrot)

　最後にPerlは本書の主人公Acmeモジュール達の生活の場でもある。つまりPerlがあるおかげで、本書も存在している。ありがたやありがたや。

### Perl6

　Perlの後継バージョン……ではない。現在主流のPerlはいわゆるPerl5であり全く別物である。例えるならPerl5とPerl6の間にはJavaとJavaScript並の違いがある。あるいはカセットビジョンとスーパーカセットビジョン[^1]、暇つぶしとひつまぶし……。Perl6とは「berlのようなもの」か何かだと思ってけおけば良い。CPANモジュールの中には、Perl6の機能をPerl5でも先取りして利用するためのモジュールがあり、それらはPerl6という名前空間で始まる。☞[名前空間](#名前空間)

　そういうわけで、歴史的経緯とはいえ紛らわしいので2019年、 Raku という名前に変更された。Rakuは言語仕様であり、実装は別となる。

### Raku

　プログラミング言語のひとつ。かつては Perl6 と呼ばれた。言語仕様であり、実装は別に開発されている。公式の処理系として☞[Rakudo](#rakudo) がある。　☞[Perl6](#perl6)

### Perl 7

　Perlの次期バージョンだ。6でないのは二つ前の項目の通り。2020年6月にThe Perl FoundationからPerl 5.32とほぼ同じ動作となるバージョン7を出すことがアナウンスされた[^2]。2021年12月現在、まだリリースされていない。

``` perl
use 7;
```

　いずれ上記のように記述できる……はず。

### perlの実行

　コマンドラインから実行する時に、本書でよく登場するオプションはだいたい次のようなものがある。

``` perl
$ perl -I./lib –e’print “Hello World!\n”’;
$ perl –E’say “Hello World!”’;
$ perl –x perlcode.jpg
$ perl –MJSON –E’say encode_json({ foo => ‘bar’ })’
$ perl –d:NYTProf
```

　特に重要なのはモジュールへのパスを指定する-I、モジュールを予めロードするための-M、コードを実行する-e、-eと同等だがuse feature;が追加される-Eなど。まあとりあえずperldoc perlrunして確認を。　☞[perldoc](#perldoc)　☞[use feature;](#use-feature)

### perldoc

　Perlのリファレンスやモジュールのドキュメントをみるためのコマンド。Perlでわからないことがあったらまずは perldocしてみるとよい。

``` perl
$ perldoc perlfaq
$ perldoc perlvar
$ perldoc Acme::Taizen
# -f で組み込み関数の説明
$ perldoc -f bless
```

### cpandoc

　CPANモジュールPod::Cpandocに同梱のユーティリティ。perldocがインストール済みのモジュールのドキュメントを表示するのに対して、cpandocはインストールされていない場合☞[MetaCPAN](#metacpan)を通じてデータを取ってくるので、いつでもドキュメントを表示できる。

``` perl
$ cpandoc Acme::Taizen
# インストールされてなければ外部からデータをとってくる
```

### Perlモジュール

　特定の目的のために機能を一つにまとめたPerlプログラムのファイルである。例えば多倍長整数の演算を行いたい場合、Perlそのものはそのための機能を持っていない。しかしMath::BigIntというモジュールを使うことで実現できる。

　モジュールのファイル名には'.pm'がつく。また'::'に対応してディレクトリデリミタをつける。例えばAcmeディレクトリの直下にあるTaizen.pm（Acme/Taizen.pm）というファイルのモジュール名はAcme::Taizenになる。先のMath::BigIntも実際のディレクトリ配置・ファイル名はMath/BigInt.pmとなる。

　モジュールにはPerlに標準で付いてくる標準モジュール（コアモジュール）と、それ以外のモジュールに分かれる。先のMath::BigIntなどは標準モジュールである。CPANという場所に行けば、多くの有益なモジュールに出会える。CPANには世界中からモジュールが集まり、多くのユーザーによってテスト、評価、バグレポートがされている。☞[CPAN](#cpan)

### CPAN

　The Comprehensive Perl Archive Networkの略。Perlモジュール、ライブラリの集積場である。Perlユーザーが必要としている機能の多くは、既に誰かがモジュールとして実装していることが多い。そしてそれらの多くがCPANにアップされている。CPANの発音は「しーぱん」。しかし数年前の日本において「しーぱん」か「くぱん」かをめぐって血みどろの闘争が行われた。

　本書ではCPANに蓄えられてるモジュールをCPANモジュール、またモジュールの作者をCPAN作家（CPAN Author）と呼んでいる。本書で取り上げるAcmeモジュールもまたCPANモジュールである。世の中には「野良Acmeモジュール」も多く存在するが、残念ながら本書では取り上げない。

　CPANにアップされているモジュールへの一番簡単なアクセスの仕方は、https://metacpan.org/ を訪れることである。ここからモジュールの検索やドキュメント、ソースコードの閲覧ができる（かつて紹介していたsearch.cpan.orgは閉鎖されてmetacpanにリダイレクトされる）。☞metacpan

　また、CPANモジュールをインストールするためのモジュール名としてCPANやCPANPLUSがある。☞[モジュールのインストール](#昔ながらのモジュールのインストール)

### 名前空間

　プログラム上の観点からは、変数や関数を別個に保持するための仕組み（☞[パッケージ名](#パッケージ名)☞[シンボルテーブル](#シンボルテーブル)　☞[レキシカルスコープ](#レキシカルスコープ10)）であるが、この項では主としてCPANモジュールのカテゴリ分類について取り上げる。

　モジュールの名前空間は重要である。それは一見して何のためのモジュールかを把握するのに役立つからでもある。例えばMIDIファイルを操作したいなら、ずばりMIDIという名前のモジュールがあるし、CSVファイルを操作したいならText::CSVがある。MIDIは名前空間MIDI::と同じ名前を持ったモジュールであり、この他にもMIDI::で始まる様々なモジュールが存在する。またText::CSVの場合は、まずTextというトップレベルの名前空間があり、その下にCSVという名前がつく。さらにText::CSVという名前空間の下にText::CSV::Encodedという名前のモジュールがあり、これはText::CSVを利用してさらに機能を拡張したものである（ただし、モジュールによっては必ずしも上位の名前と関連するとは限らない）。

　Acmeという名前空間（Acme::）に属するモジュール、これこそが本書が総力を上げて解説せんとする対象である。

　モジュール名（☞[Perlモジュール](#perlモジュール)）とは別にディストリビューション名（以下ディストリ名）がある。CPANモジュールはテストファイル、README、Changes等をひとまとめにしてアーカイブ化されており、その多くはtar.gz形式で圧縮されている。先ほどのMIDIモジュールの場合は、例えばMIDI-Perl-0.82.tar.gzとなる（0.82はバージョン）。

　本書で紹介するAcmeモジュールはディストリ名を基本としている。しかしながら、項目の見出しは「-」を「::」に代えて、バージョン部分も除いている。すなわち、Acme-Taizen-2012.tar.gz（2012はバージョン）はAcme::Taizenとなる。

### Acme

　本書の主人公である。一名前空間として、そりゃあもう大活躍。人々をPerl界に引きずり込んだり、笑わせたり、憤らせたりしている。

　そもそもacmeは辞書的な意味としては「絶頂」であり[^3]、おかげで「Acme大全」をネットで検索すると、エロサイトがわらわらとひっかかる。それはさておき、CPANモジュールの観点からすると、名前空間Acme::は冗談モジュールのカテゴリーになる。これは、前世紀末から台頭してきた冗談モジュールを野放しにしないため、今世紀初頭Damian Conwayによって提唱されたもので、Acmeの由来は「バックス・バニー・ショー」でワイリー・コヨーテに欠陥商品を送ってくる通販会社のアクメ社からである[^4]。

　さて、Acmeモジュール達の活躍はTVドラマにもなった。下記に有名な作品の一つを紹介する。　ちゃーちゃちゃちゃー　ちゃらっら～

> 特攻野郎ＡＣｍｅ（エーシーム）
>
> デスマで鳴らした俺達投入部隊は、納期を遅らせられ当局に拘束されたが、タコ部屋を脱出し、地下にもぐった。しかし、地下でくすぶっているような俺達じゃあない。コンパイルさえ通れば洒落次第でなんでもやってのける恥知らず、不可能を可能にし巨大なバグを粉飾する、俺達、特攻野郎ＡＣｍｅ！
>
> 俺はリーダー Acme::Bleach。通称open 0, "\>\$0"
>
> ソース上書きと変換の名人。俺のような変態モジュールでなければ百戦錬磨のキワモノどものリーダーは務まらん。
>
> 俺はAcme::EyeDrops。通称Ascii Art。
>
> 変換後のルックスに、Perlerはみんなイチコロさ。Asciiかましてlarryからautrijusまで何でもそろえてみせるぜ。
>
> ようお待ちどう。俺様こそAcme::Playmate。通称use LWP::UserAgent。
>
> 引っこ抜きとしての腕は天下一品！　アク禁？　それPla？　だから何？
>
> Acme::Brainfuck。通称use Filter::Simple。
>
> 無茶の変態だ。どんなソースでもブンまわしてみせらぁ。でも他のFilter系との併用だけはかんべんな。
>
> 俺達は、道理の通らぬコードにあえて挑戦する。頼りになる神出鬼没の、特攻野郎 ＡＣｍｅ！　助けを借りたいときは、いつでも言ってくれ。

　いらん。

### PAUSE

　CPANにファイルをアップするためのサーバ。CPANモジュール作家になるには、まずはここに登録してPAUSE ID（CPAN ID）を取得する。登録は人力で行われているのでたまに忘れて放置されてしまう場合があるらしい。その時はメールで催促してみよう。

　Gravatar（www.gravatar.com）というWebサービスを利用して各CPANモジュール作家はアバター（自画像）を用意できる。

### \$VERSION

　プログラム内で\$VERSIONに設定した値が、そのモジュールのバージョンとなる。CPANにアップするモジュールにはバージョンを設定することが強く推奨されている。☞[use version](#use-version)

　PAUSEサーバは\$VERSIONを含んだ行をevalしてバージョンを把握する。これがうまくいかないとバージョン不明になったり、ちゃんとインデックス化されなかったりする。　☞[PAUSE](#pause)　☞[evalと例外](#evalと例外)　☞[インデックス化されない](#インデックス化されない)

### パッケージ名

　package 宣言によって指定される名前空間。一つのファイルの中で何度でもpackage宣言できる。なお、デフォルトのパッケージ名はmainである。

``` perl
package Acme::Taizen;
$VERSION = '1.00';
```

　上記の場合、パッケージ名はAcme::Taizen。もしもこのプログラムソースがAcme/Taizen.pmというファイル構成になっていればパッケージ名とモジュール名が一致することになる。しかし一致させなければならないわけではない。

☞[シンボルテーブル](#シンボルテーブル)　☞[\$VERSION](#version)

### インデックス化されない

　☞[PAUSE](#pause)サーバにアップされたファイルはパッケージ名やバージョンのチェックがなされ、最終的に02packages.details.txt等のファイルにリスト化される。cpanコマンドでモジュールをインストールする際はこれらのファイルが使われる。

　しかしパッケージ名やバージョンがうまく取得できないと、ファイルに載らない。これを本書では「インデックス化されない」と勝手に呼んでいる。この状態のモジュールはcpan Acme::Taizenとやってもインストールできない（そもそも検索対象外）。authorname/distro-version.tar.gzのような形式でないとインストールできないやっかいな代物である。Acmeモジュールにはこういうものがいくつかある。そのようなディストリについては本書内でその旨明示しているので安心してもらいたい。☞[モジュールのインストール](#昔ながらのモジュールのインストール)

　また、バージョンの後ろに「\_数字」がつくと開発者向けリリース版となり、これもインデックスの対象外となる。☞[\$VERSION](#version)

### 昔ながらのモジュールのインストール

　もっとも基本的なインストールの作法は以下のようになる。

``` perl
$ perl Makefile.PL
$ make
$ make test
$ make install
```

　また、Module::Buildで作成されたディストリの場合は

``` perl
$ perl Build.PL
$ ./Build
$ ./Build test
$ ./Build install
```

である。いずれにしろREADMEなどにインストール方法が書いてある場合が多い（というほどでもない）ので確認するとよい。

　しかし一般的には、わざわざこのようなことをしなくても、依存関係のモジュールのインストールからテストまでを自動で行ってくれる方法がある。一昔前までポピュラーだったのが、標準モジュールのCPANあるいは付属のcpanコマンドを使う方法である。

``` perl
$ perl -MCPAN -eshell
install Acme::Taizen

# 付属のcpanコマンドを使えばもっと簡単
$ cpan Acme::Taizen
```

　ところがCPANモジュールは非常にメモリ消費が大きく、動作が遅いといった短所があった。そこで宮川達彦氏のcpanmが登場した。非常に軽く、賢いのでこれを使うといっそうインストールが楽になる。

☞[cpanmによる（高速な）モジュールのインストール](#cpanmによるお手軽なモジュールのインストール)

### cpanmによるお手軽なモジュールのインストール

　CPAN.pmの軽量・高速バージョン。CPANにApp::cpanminusとしてアップされている他、下記の方法ですぐにインストールできる。

``` perl
$ curl -L http://cpanmin.us | perl - --sudo App::cpanminus
```

　上記はシステムにインストールされたperlと連動するため、sudoを使わなければならない。後述の☞[色々なperlのバージョンを使う](#色々なperlのバージョンを使う)　で説明するperlbrewと組み合わせれば

``` perl
$ curl -L http://cpanmin.us | perl - App::cpanminus
```

　となる。使い方も簡単で、多くのオプションがある。

``` perl
# モジュールのインストール
$ cpanm Acme::Taizen
# 依存関係だけインストール
$ cpanm --installdeps .
```

　cpanmとperlbrewの併用をお勧めする。☞[色々なPerlのバージョンを使う](#色々なperlのバージョンを使う)

　また、バージョン1.6からは細かいバージョンの指定や、git経由のインストールにも対応している。

``` perl
$ cpanm Acme::Tizen@2.010
installed Acme::Tizen 2.010

$ cpanm Acme::Tizen~">= 2.011, < 2.013"
installed Acme::Tizen 2.012
```

### cpm

　cpanmを並列に実行して高速にモジュールをインストールする。

### モジュールの依存関係（prerequisites = prereqs）

　あるCPANモジュールが動作するために他のCPANモジュールを要求していることが多い（テストのためだけでさえ）。prereqなモジュールとバージョンをMakefile.PLやBuild.PLなどに記述しておくことで、cpanやcpanmが自動的にインストールしてくれる[^5]。

　最近はcpanfileでより細かく依存関係を設定できる流れにあり、cpanmもバージョン1.6からはcpanfileをサポートしている。☞[cpanfile](#cpanfile)

### cpanfile

　prereqsを記述するためのDSL[^6]。Rubyのgemfileにインスパイアされている。下記はインストール時の依存モジュールのバージョン指定の例。

``` perl
requires 'Acme::Taizen', '== 2.013';
requires 'Acme::Taizen', '<  2.013';
requires 'Acme::Taizen', '>= 2.009';
requires 'Acme::Taizen', '<= 2.013, > 2.010';
```

### Carton

　miyagawa氏が開発している依存モジュール管理ツール（RubyのBundlerにインスパイア）。cpanfileを利用。

### Carmel

　miyagawa氏が開発しているモジュール管理ツール。

### tool-chain～モジュールビルダー、デプロイメントツール

　Perlでは伝統的なモジュール作成ツールとしてExtUtils::MakeMakerがある。近年はDist::Milla、Minilla、Dist::Zillaなどを使うことでモジュールの雛形を生成するだけでなく、プラグインを通じてバージョンチェックやスペルチェック、テストの自動化、PODの自動生成など様々な処理を行ってくれる。Acme的プラグインがあるDist::Zillaを別項目で取り上げている。　☞[Dist::Zilla](#distzilla)

### Dist::Zilla

　tool-chainの一種。モジュールの生成からCPANへのアップロードまでの工程を様々なプラグインを通じて行える。AcmeモジュールにはDist::Zillaのプラグインもいくつか存在する。Zilla::Distという関連モジュールもある。

### 色々なPerlのバージョンを使う

　様々なAcmeモジュールを試そうと思うなら、比較的新しいPerlが必要になることがある。少し前まで複数バージョンのPerlを併存させるのは面倒なことであったが、劉康民氏のperlbrewによって容易になった。

``` perl
$ curl -L http://xrl.us/perlbrewinstall | bash
# あとは画面の指示に従って.bashrcや.cshrcに設定を加える
```

　また、App::perlbrewをCPANからインストールすることもできる。perlbrewをインストールしたら後は下記のようにして様々なバージョンのPerlをインストールしたり、切り替えたりできる。

``` perl
$ perlbrew init
$ perlbrew install perl-5.24.2
$ perlbrew switch perl-5.24.2
```

　perlbrewと前項のcpanmを使えば、root権限がなくても、好きなようにPerl環境を構築できる[^7]。様々なオプションがあるので、必ずドキュメントに目を通して欲しい。

☞[cpanmによる（高速な）モジュールのインストール](#cpanmによるお手軽なモジュールのインストール)

☞[plenvによるPerlのインストール](#plenvによるperlのインストール)

### plenvによるPerlのインストール

　tokuhirom氏が開発したインストールツール。perlbrew同様Perlのインストールができる（Perl-Buildという別モジュールを内部で利用）他、プロジェクト（ディレクトリ）毎に使用するPerlのバージョンを設定できる。

``` perl
plenv global 5.22.2
# 特定のディレクトリ
plenv local 5.16.0
```

　githubにリポジトリがあるので、適宜インストールを。

☞[色々なPerlのバージョンを使う](#色々なperlのバージョンを使う)

### Bundle::\*とTask::\*

　多くのモジュールを一度にインストールするための仕組みとしてBundleから始まるディストリビューションがある（例えばCPAN.pm用のBundle::CPAN）。このモジュールはソースコードに所定のフォーマットでモジュール名が列挙されているだけである。Bundleに対応しているクライアント（☞[CPAN](#cpan)、CPANPLSU、cpanm）はそのリストにあがっているモジュールを自動的にインストールしてくれる。

　しかしBundleは、例えばOSに応じてインストールしたいファイルを切り替えられないことや、そもそもクライアントが対応していないといけないなどの、不便な点がある。そこで近年はTaskという名前で始まるディストリビューションが普及している。こちらは単にMakefile.PLに依存モジュールが書かれているだけであるので、動的に依存ファイルを切り替えることができるし、何よりクライアントに依存しない。

　大抵は依存モジュールの多い中～大規模ディストリ用に利用されている（例えばTask::Catalyst）が、特定のユーザー、企業が自分たちの環境に入れているモジュールを再現したTask::BeLike::\*という名前空間も結構存在する。また、お勧めのモジュールセットのためのTaskディストリもある。

　本書に関連した情報として、Taskシリーズの中には全Acme::CPANAuthorsをインストールする☞Task::CPANAuthorsがある。

### 習作としてのAcmeモジュール

　名前空間Acmeは初めてCPANにモジュールをアップロードするための「習作モジュール」としてもよく利用されている。大半の習作モジュールは、与えた数値を合計するsumという関数だけを提供する。とはいえsumの実装は人それぞれだ。最近は下記のものが流行っている。

``` perl
sub sum {
  my $sum;
  $sum += $_ for @_;
  $sum;
}
```

変わり種だとこんなのもある。

``` perl
sub sum {
    my $sum;
    for (grep /^\d+$/, @_) { $sum += $_ }
    $sum;
}
```

　sum以外だと、モジュールを自動生成するユーティリティを使って最初からドキュメントについてくるfunction1, function2などがあるが、この場合大抵は何も実装されていない。歴史的経緯[^8]でAcme::XXX::Utilsについては本編で取り上げているが、それ以外の明らかに習作モジュールとわかるものの場合は、別章で一覧掲載している場合があるのでご了承されたい。

### Alien::\*

　Perlモジュールによって必要とされる（例えばCで書かれた）外部ライブラリのインストールを目的に提案された名前空間。Build.PLを利用する。

### POD

　Plain Old Documentの略。一般的にPerlモジュールのドキュメントはこの形式で書かれる。ソースコード自体に書かれている場合もれば、.pod拡張子で独立したドキュメントになっている場合もある。　☞[perldoc](#perldoc)

### テスト!　テスト!!　テスト!!!

　Perl / CPANモジュールといえばテスト、と（誰に？）いわれるぐらいPerl文化ではテストを重んじる。Perlには標準モジュールとしてTest::Moreが含まれており、以下のような様々な関数を提供する。

``` perl
use Test::More;

BEGIN { use_ok(‘Acme::Taizen’); } # useできた？

isa_ok( Acme::Taizen->new(), ‘Acme::Taizen’ ); # object?

ok( $true_or_false );                # 真かどうか
is( $result, $expected );            # 両者が同じかどうか
is_deeply( $obj, $expected_deeply ); # データ構造が一致するか
like( $str, qr/foo/ );               # 正規表現

done_testing;
```

　CPANには本当にたくさんのTest::\*系モジュールがあり、あなたのテストを様々な形でサポートしてくれる。

　通常CPANモジュールのディストリには ‘ t/ ’ディレクトリ配下に拡張子 ’ .t ’のテストファイルが同根されている。make testでテストできるだけでなく、proveコマンドで直接一括テストが可能だ（make testはこれを利用している）。

``` perl
$ prove –b –c t
```

　Test::More以外にも様々なテストモジュールがあるが、Test::Moreも含め多くのテストモジュールがTest::Builder::Moduleを利用している。このモジュールを使えば独自仕様のok関数等を提供できる。もちろんAcmeモジュールでも大活躍だ。

### CPAN Testers

　世界中の有志によって、様々なプラットフォームの様々なPerlのバージョンでCPANモジュールは日々テストされている。その結果はウェブサイト http://www.cpantesters.org/ に集約されている。OS、Perlのバージョン、モジュールのバージョンでテストの成否が一覧でき、失敗時の出力も確認できる。テストに失敗した報告はCPAN作家にもメールで届く。

### サブルーチン

　Perlにおいてサブルーチンの利用は一般的に下記のような感じになる。

``` perl
foo(1); # 定義前に記述する場合は括弧必須

sub foo { # 定義
    my ( @args ) = @_;
    ....
}

foo 2;  # 定義の後なら括弧が省略できる

sub hoge; # 定義せず先に宣言だけもできる
```

　はるか昔、Perl 4の時代はサブルーチンの呼び出しに&をつけなければならなかった。現在のPerl 5では不要となったが、後方互換性のため&をつけても問題ない。また、特殊な場合には今でも&をつける場合がある。

``` perl
$sub = \&foo; # サブルーチンのリファレンスを取得

sub bar ($) { # プロトタイプ宣言：引数を必ず1つとる
    ...
}
&bar; # プロトタイプ宣言を無視するために&をつける

sub AUTOLOAD {
    ...
    goto &baz; # あたかも最初からbazが呼ばれたかのように
}
```

Perl 5.18からレキシカルサブルーチンが実験的に導入され、5.26で正式な機能となった。

``` perl
{
  my sub foo {
    ...
  }
  foo(); # このブロック内でのみ呼び出せる
}
```

変数同様 my, state, our で宣言できる。

5.20からは実験的にサブルーチンシグネチャが使えるようになった。

``` perl
use feature 'signatures';
sub foo ($x, $y) {
  ...
}
```

### 変数

　Perlの変数にはスカラー（\$scalar）、配列（@array）、ハッシュ（%hash）そして型グロブ（\*GLOB）がある。ハッシュはかつて連想配列と呼ばれていた。

``` perl
$number = 100;
$string = ‘文字’;
@somethings = ($number, $string);
%pairs      = ( ‘number’ => $number, ‘string’ => $string );
```

　型グロブについては別項で扱う。☞[変数宣言](#変数宣言)　☞[型グロブ](#型グロブ)

### ハッシュとランダムなキー

　ハッシュのキーを取得するにはkeysを使うが、その順序はランダムである。とはいえ昔のPerlでは同じキー、値であれば、その順番には再現性があった。しかしPerl 5.18.0からはセキュリティ対策として完全にランダムになった。

　同時に環境変数PERL_PERTURB_KEYSが導入され、0もしくは”NO”を指定すると、以前のバージョンと同じ動作をする。

``` perl
# ramdom_keys.pl
my %hash1 = map { $_ => 1 } ('a'..'e');
my %hash2 = map { $_ => 1 } ('a'..'e');
say join(', ', keys %hash1);
say join(', ', keys %hash2);
####
$ PERL_PERTURB_KEYS=0 perl random_keys.pl
c, d, a, e, b
c, d, a, e, b
```

PERL_PERTURB_KEYSに1か”RANDOM”をセットすると完全にランダムに出力される（デフォルトの動作）。2か”DETERMINISTIC”だとランダムだが同じプロセス内では再現性のある戻り値になる。

### 変数宣言

　変数の宣言にはmy, our, stateがある。

　our宣言[^9]により（パッケージ）グローバル変数となり、my宣言によりプライベート変数となる（型グロブは宣言できない）。また、パッケージ名を省略することなく記述することで特に宣言することなく変数を利用できる。

``` perl
package Acme::Taizen;

our $global; # ファイル内のどこからでも見える
             # $Acme::Taizen::globalでファイル外からも見える

my  $file_lexical; # ファイル内のどこからでも見える

sub foo {
    my $lexical ; # サブルーチンfooの中だけで見える
}
```

　state宣言はPerl 5.9.4で導入された。変数を永続化する。

``` perl
use feature 'state'; # featureしないと使えない
sub count { state $x; return ++$x }
# count()を呼び出す毎に$xはインクリメントされる
```

　他にlocal（宣言ではなく実行時演算子）を使ってグローバル変数の値を一時的に待避（ローカル化）させることができる。

　use strict;していない場合は変数宣言をしなくてもコンパイルエラーにならない。use strict;するべし、するべし、するべし！　☞[use strict;](#use-strict)　☞[変数](#変数)　☞[型グロブ](#型グロブ)

### シジル

　しじみ汁の略だと推察する。あるいは変数の頭についてる’\$’とか’@’とか’%’とかのアレ（sigil）のことかもしれない。

### 暗号みたいな変数

　Perlの変数はわけがわからない、とよくいわれる。

``` perl
$_ ... デフォルト引数
@_ ... サブルーチンの引数
$/ ... レコード区切りキャラクタ
```

　確かにわけがわからない。　よろしい、ならば標準モジュールEnglishだ。

``` perl
use English;
$ARG; # = $_
@ARG; # = @_
$INPUT_RECORD_SEPARATOR; # = $/
```

　大概の変数にわかりやすい名前がついたといえよう。Perlで定義済みの変数を調べるにはperldoc perlvarするとよい。

### \$aと\$b

　Perlにおいて\$aと\$bはソート関数で使用される特別な変数である。use strictしていてもこれらはmy宣言せずに使える。これを知らなかったり忘れたりしてるとうっかりはまることがある。　☞[use strict;](#use-strict)

``` perl
sort { $a <=> $b };
```

### リファレンス

　この本のことだ（Acmeのリファレンス）。それはともかく、おそらくリファレンスとは変数の値を参照することであろう。参照してる方をリファレンス。参照されてる方はリファレント。参照先をたぐりよせるのがデリファレンス。

　Perlでリファレンスをつくるには変数のシジルに’\\（バックシュラッシュ）をつける。☞[シジル](#シジル)　　　あるいは無名配列、無名ハッシュ、無名サブルーチンを渡す。

``` perl
# 参照元
$scalar = ”hoge”; @array = (1,2,3);
%hash = (‘foo’ => ‘acme’, ‘bar’ => 2010);
sub some_func {
    ...
}
# リファレンス
$scalar_ref = \$scalar;      $scalar_ref = \”hoge”;
$array_ref  = \@array_ref;   $array_ref  = [1,2,3];
$hash_ref   = \%hash;        $hash_ref   = { ‘foo’ => ‘acme’ };
$code_ref   = \&some_func;   $code_ref   = sub {  ...  };

# 無名なんちゃら
$list_ref  = [1,2,3];
$hash_ref  = { ‘foo’ => ‘bar’ };
$sub_ref   = sub { 123 };
```

　デリファレンスするには対応するシジルをつける。あるいは矢印演算子（-\>）を使う。

``` perl
# デリファレンス
$scalar = $$scalar_ref;
@array  = @$array_ref;
%hash   = %$hash_ref;
&$code_ref();

# 矢印演算子を使ってのデリファレンス
$scalar = $array_ref->[0];
$scalar = $hash_ref->{ ‘foo’ };
$code_ref->();
```

### Perl 5.14以降のデリファレンス、のその後

　Perl 5.14からはpushやkeysなど、配列、ハッシュを受け取る関数が暗黙のデリファレンスをしてくれるようになった。

``` perl
# 今まで
my $list = [];
push @$list, ‘foo’;

# Perl 5.14以降
no warnings 'experimental::autoderef'; # 警告を抑制
push $list, ‘foo’;
```

であったのだが、Perl 5.24で廃止となった。

### 後置デリファレンス

　Perl 5.20から後置デリファレンスが試験的に導入された。

``` perl
use feature 'postderef';
use warnings;
no warnings 'experimental::postderef';
# 警告"Postfix dereference is experimental"を抑制

my $scalar_ref = \'foo';
my $list_ref   = [1,2,3];
my $hash_ref   = { 'foo' => 'bar' };

$scalar_ref->$*; # = $$scalar_ref
$list_ref->@*;   # = @$lsit_ref
$hash_ref->%*;   # = %$hash_ref
```

　Perl 5.24からexperimentalでなくなったので、feature宣言しなくてもいつでも使えるようになった。

### 型グロブ

　型グロブはシンボルテーブル全体を表す。

``` perl
*foo ... $foo, @foo, %foo, &foo, ...

*hoge = *foo; # エイリアスをつくる

# リファレンスをつくるのに利用したり
$scalar_ref = *foo{SCALAR};   # \$foo
$array_ref  = *ARGV{ARRAY};   # \@ARGV
$hash_ref   = *ENV{HASH};     # \%ENV
$code_ref   = *handler{CODE}; # \&handler
$stdin      = *STDIN{IO};     # \*STDIN
```

　かつてはファイルハンドルとして利用されていたが、近年は大概使わなくてよい。

``` perl
# 古い書き方
open(*FH, $path) or die $!;
$line = <*FH>
....

# モダン
open( my $fh, ‘<’, $path ) or die $!;
$line = <$fh>;
```

☞[シンボルテーブル](#シンボルテーブル)　☞[リファレンス](#リファレンス)

### シンボルテーブル

　名前空間。パッケージ名に::をつけたハッシュ。パッケージ内のスカラー、配列、ハッシュ、サブルーチン、ファイルハンドル等の管理をしている。

``` perl
%main:: # %::でもよい
*bar = %Foo::{ 'bar' }; # = *Foo::bar

$scalar_ref = *bar{SCALAR};
$array_ref  = *bar{ARRAY};
$hash_ref   = *bar{HASH};
$code_ref   = *bar{CODE};
$io_ref     = *bar{IO};
```

　シンボルテーブルについては最初のうちは知らなくて良い気もするが、Acmeモジュールでは時に取り上げられるので念のため触れてみた。

☞[パッケージ名](#パッケージ名)　☞[レキシカルスコープ](#レキシカルスコープ10)　☞[型グロブ](#型グロブ)

### レキシカルスコープ[^10]

　名前空間。ただし名前はない。レキシカルスコープの中から外は（その時点で宣言されていれば）参照できるが、外からは中は参照できない。

``` perl
my  $fuga = 10;  # このファイルのとこからでも参照できる
sub foo {
    my $foo = 1; # このサブルーチンブロック内のどこからも参照可
    {
        my $bar = 1; このブロック内でのみ参照可能。
    }
    # この位置からは$fugaは参照できるが$barは参照できない
}
my $hoge; # この下の行のどこからも参照可。sub fooからは見えない。
```

### 裸の単語（ワード）

　裸のワード（barewords）とは「"」でも「'」でも囲まれていない文字列のこと。perlが文法的に解釈できない裸のワードはクォートされた文字列扱いになるので注意。use strict;していれば解釈できない裸のワードはコンパイル時エラーになる。

　また、小文字だけからなる裸のワードは将来予約語になるかもしれないのでこれも注意。☞[use strict;](#use-strict)

### ファットアロー演算子

　これや→「=\>」　ファットカンマ演算子。カンマ演算子（「,」リストをつくる）と同機能だが、違うところとして左側の裸のワードを文字列とみなしてくれる。また先頭文字が「-」（ハイフン）でもコンパイル時エラーにならない。☞[裸の単語](#裸の単語ワード)

``` perl
my %idol = ( Makoto => 17, Yukiho => 17, Miki => 15 );
my %foo  = (-foo => ‘bar’);
```

### evalと例外

　Perlでは例外を補足するのにevalブロックを利用する。例外が発生したら特殊変数\$@でエラー内容が入る。「いけてない」と感じるかもしれないが、CPANにはtry catchのようなコーディングスタイルで例外を補足するためのモジュールもある（内部ではevalを使うのだが）。なおPerl 5.34 でついに ☞[try catch](#try-catch)　構文が導入された！

　evalにブロックでなく文字列を与えると若干動作が変わるが、ここでは割愛する。

``` perl
my $result = eval {
  # なんかやばい処理。例えば
  die "Yo!";
};
if ( $@ ) {
  print $@; # Yo!
}
```

### 正規↑表現↓

　言わずと知れたRegular Expression。文字列の集合を文字列で表す。Perlでは正規表現の取り扱いが簡単・強力とされる。

``` perl
# いずれも同じ内容
$_ =~ /foo?/i;

$_ =~ m{foo?}i;

my $regexp = qr/foo?/i;
$_ =~ $regexp;
```

　表題の矢印（↑↓）は2011年夏に流行ったイントネーションだ。

### bless

　Perlは元々オブジェクト指向言語ではない。しかしそれを実現することはできる。それにはリファレンスをパッケージ名で祝福（bless）する。

``` perl
my $cat = bless { name => 'Tama' }, 'Cat';
$cat->sleep;

package Cat;
sub sleep {
    my ( $self ) = @_;
    print 'Zzz'
};
```

　blessされたオブジェクトは矢印を使ってメソッドを呼び出せる。メソッドの第1引数にはオブジェクト自身が渡される。慣習的に\$selfという変数名をあてることが多い。また、コンストラクタは慣習的にnewという名前にすることが多いが、別に違ってもいいし、そもそもコンストラクタ用のサブルーチンを適宜しなくてもよい。要はblessすること。☞[パッケージ名](#パッケージ名)　☞[Moose](#moose)

### @ISA

　クラスの継承につかうグローバルな配列変数。

``` perl
my $cat = bless { name => 'Tama' }, 'Cat';
$cat->sleep; # Animalで定義されていれば呼び出される
package Cat;
our @ISA = qw( Animal ); # = use base qw( Animal );
```

　多重継承が可能。その場合のメソッドの解決順序（MRO）については、伝統的に深さ優先探索であったが、Perl 5.9.5以降、C3というMROが標準で使用できるようになった[^11]。

### UNIVERSAL

　Perlにあって最上位のクラス。全てのクラスはUNIVERSALを継承しているとみなされる。デフォルトでisa、can、VERSION等のメソッドが利用できる[^12]。ゆえにUNIVERSAL::hogehogeというメソッドを用意すると、全てのクラスからhogehogeメソッドを呼び出せるようになる。

### tie変数

　組み込み関数tie()によって特定のパッケージと結びつけられた変数のことである。この変数に値を代入したり取り出したり、何らかの操作（配列ならshiftやpush、ハッシュならexistsやdelete）をすると、対応するメソッドが呼び出される。tie変数にはスカラー、配列、ハッシュ、ハンドルの四種類がある。

### use

　モジュールを使うための　お・ま・じ・な・い。

``` perl
use Acme::Taizen;
```

はAcme/Taizen.pmを読み込む。このとき引数をつけることで関数を☞インポートしたり、何らかの初期化的な処理を行わせたりする。具体的にはimportという関数が呼び出される[^13]。似たものにrequireがあるが、こちらはimportが呼ばれない[^14]。また、数字を与えるとその値以上のバージョンが必要であることを意味する。

``` perl
use Acme::Taizen 1.02; # 1.02以上のバージョンが必要

use Acme::Taizen qw( hello_world ); # hello_worldをインポート
```

　useの後に数値だけの場合は、必要なPerlのバージョンになる。

``` perl
use 5.014; # Perl 5.14以降が必要
```

　なお、useしなくても最初から使えるモジュールとして☞[UNIVERSAL](#universal)やutf8、関数としてInternals::SvREADONLY[^15]などがある。

### no

　useの反対。モジュールの使用をやめる宣言のようなものである。ただしnoしたからといってモジュールがアンロードされるというわけではない。unimportというクラスメソッドが呼ばれるので、ここで何か処理したいことをやらせる。☞[use](#use)

### エクスポート、インポート

　モジュールのシンボル（変数や関数等）を呼び出し側の名前空間に導入すること。モジュールによってはuseするだけで自動的に発動する関数や変数がある。それらは通常ドキュメントに書かれている（はずだ）。☞[use](#use)　☞[no](#no)

### @INC

　モジュールをuseした時、perlは特殊な配列変数@INC内にあるパスを順に探していく。この配列変数にパスを追加することで、システムデフォルトの場所以外にあるモジュールを呼び出せる。

``` perl
unshift @INC, '/your/path/to/modules';
use lib qw(/your/path/to/modules); # 通常はlibプラグマで
```

　@INCにはデフォルトで '.' （カレントディレクトリ）が入っている。しかしこれはセキュリティ的によろしくない、ということでPerl 5.26で取り除かれた。

　@INCにはパス以外にも、コードリファレンスかINCメソッドを持ったオブジェクトを入れておくと、そのコードが実行される。実行されるコード（あるいはINCメソッド）は第1引数に自分自身、第2引数にuseしたモジュールのファイル名（パス含む）がくる。ファイルが見つかったらファイルハンドルを返さなければならない。

``` perl
push @INC, sub {
  my ( $self, $name ) = @_;
  # ゴニョゴニョやって
  return $fh; # $fhはファイルハンドル
}; # 全てのパスで見つからなかったとき、実行される
```

　なんだかとってもAcmeモジュールに利用できそうでしょう？　後でまたお会いしましょうね。

### %INC

　useしたモジュールはモジュールのファイル名（Acme/Taizen.pm）をキー、フルパスを値として%INCに格納される。%INCを調べることで、あるモジュールがロードされたかがわかる。また%INCに値を入れることで、ロードしていないモジュールをロードしたことにできる。

``` perl
use lib qw(/your/path/to/modules); # 通常はlibプラグマで
use Acme::Taizen;
print $INC{ 'Acme/Taizen.pm' };
# => /your/path/to/modules/Acme/Taizen.pm というぐあい
```

　なんだかとってもAcmeモジュールに利用できそうでしょう？　後でまたお会いしましょうね。

### UTF8フラグ

「裏で　手を引く　ファザー　8人衆」の略。Perlの文字列界で暗躍する謎のフラグだ。初心者がこれに手を出すと文字化けやら何やらで痛い目にあう。そこで近年はモジュール作成者以外はこのフラグについて触れないのが良いとされている。君子危うきに近よらず。

　少しだけ補足すると、近代的なPerl[^16]は文字列をUnicodeとして扱える[^17]。グレート！　ところがエンコーディングに関してPerlはぶっちゃけlatin-1かutf-8しか認識しない上に基本latin-1扱い（っていうか単なるバイトの連なり）。なのでutf-8の場合はその旨Perlに伝えておく必要がある。utf-8でエンコードされてると認識するとPerlはその文字列をUnicodeとして扱ってくれる。この時、文字列の「裏」でutf-8でエンコーディングされてることを教えるのがUTF8フラグ。だからこのフラグが立つとフラグ名に反してその文字列はUTF-8でエンコーディングされたキャラクタの集まりじゃなくなる。

　さあ、今聞いたことは忘れて、日常生活に戻って。

### プラグマ

　コンパイル時にコンパイラへ指示を出すためのオプション。といっても、実体は通常のモジュールと同じ。慣習的に全て小文字の名前。

　プラグマの中にはスコープ（ブロック）内でのみ有効となるレキシカルプラグマがある。

### use strict;

　Perlプログラム必須のプラグマ。何はともあれこれを最初に書く癖をつけるのが、良いPerl使いの第一歩。レキシカルプラグマ。☞[プラグマ](#プラグマ)

``` perl
use strict; # 否応なくやろう
no strict;  # この本のことだ
```

　本書のコードサンプルは紙面の都合上use strictしていないが、原則use strictしているものとして読み替えてもらいたい。

### use feature;

　Perl 5.8系より後のPerlでは、switchやsay、stateといった新しい構文を利用するためにfeatureプラグマがある。レキシカルプラグマ。☞[プラグマ](#プラグマ)

``` perl
use feature qw(say switch);
say "Hello World"; # print "Hello World\n"

use feature ":5.10"; # 最新のPerl5.10.xの機能が全て有効

use 5.10.0; # 自動でuse feature ":5.10.0";
```

　ワンライナー的には-Eオプション。

``` perl
$ perl -E"say q{Hello World}"
```

　これらfeatureを通じて利用する機能は、後のバージョンで正式導入されてuse featureしなくてよくなったり、逆に廃止されて利用できなくなったりする。

### use utf8;

　useとUTF8フラグの夢のコラボ。ではなく、ソースコードがutf-8でエンコーディングされていることをperlに伝えるためのプラグマ。これによりスコープ内の文字列はUnicodeとして扱われる。レキシカルプラグマ。プログラムをutf-8で書いたらつけておこう。☞[プラグマ](#プラグマ)　☞[UTF8フラグ](#utf8フラグ)

``` perl
use utf8; # でもこの原稿はshiftjisなのよ

no utf8;  # つまりこの本のことだ
```

### use base と use parent

　クラスを継承するには☞[@ISA](#isa)を使う。もっとも、一昔前はbaseプラグマを使うことが多かった。現在ではPerl 5.10.1から標準モジュールになったparentを使うのが推奨される。　☞[プラグマ](#プラグマ)

``` perl
# 生で使う
package Cat;
our @ISA = qw( Animal );

# 昔の定番
use base qw( Animal );

# use 5.0101;
use parent qw( Animal );
```

### overload

　演算子の動作を変更するプラグマ。　☞[プラグマ](#プラグマ)

``` perl
use 5.014;

package String;
use overload (
    '""' => sub { $_[0]->{ str } },
    '+'  => \&add,
);

sub new { bless { str => $_[1] }, $_[0] }

sub add {
    my ( $self, $other, $swap ) = @_;
    if ( $swap ) {
        $other . $self->{ str };
    }
    else {
        $self->{ str } . $other;
    }
}

package main;

my $foo = String->new('foo');
my $bar = String->new('bar');

say $foo + 'bar'; # foobar
say 'bar' + $foo; # barfoo
say $foo + $bar;  # foobar
```

　文字列演算子、比較演算子、論理演算子等々、様々な演算子をオーバーロードできるのでAcmeでも大活躍だ。

### use version

　versionオブジェクトを利用して\$VERSIONの値を生成する。

``` perl
use version;
our $VERSION = version->new("5.12.1");
print $version;               # 5.12.1
print $version->nomal;        # v5.12.1
print $version->numify;       # 5.012001

use version;
our $VERSION = qv("1.2.3");
```

### COREとCORE::GLOBAL

　疑似名前空間。組み込み関数を上書きするのに利用する[^18]。以下に簡単な例を。☞[名前空間](#名前空間)

``` perl
BEGIN {
  *CORE::GLOBAL::exit = sub { print "hello exit;" };
}
exit; # CORE::GLOBAL::exitが呼び出される
CORE::exit; # 本来の組み込みのexitが呼ばれる
```

5.16以降CORE::が強化され、以前よりも多くのPerlキーワードが名前空間COREを通じてサブルーチンとして利用できる。

### debuggerモード

　perl –dで対話形式のdebuggerモードで実行される。

### 名前空間DB

　名前空間DBはperlをdebuggerモードで起動したときの様々なAPIを提供する。DBを継承することで独自のデバッグツールが書ける。☞[debuggerモード](#debuggerモード)

### 名前空間Devel

　名前空間Develは開発用（Development）モジュールに使われる。perl –d:Foo したとき、use Devel::Foo;相当になる。

### プロトタイプ

　Perlにおいてプロトタイプとは、コンパイル時に関数の引数の数と型（スカラーかリストかなど）をperlにチェックさせることである。下記のような表記。

``` perl
sub foo ($$;$) { # 2つのスカラーをとり、3つ目はオプション
  ...
}
foo 1,2; # ()つけなくても理解してくれる
&foo(1); # &呼び出しだとチェックされない
```

　引数がマッチしないとコンパイル時エラーになる。

　また、サブルーチンシグネチャが使えるようになった関係でprotptypeアトリビュートが導入された。　☞[サブルーチンの属性](#サブルーチンの属性)

``` perl
sub foo : prototype($$){}.
```

### 定数

　下記のようなプロトタイプを宣言すると、perlはコンパイル時に呼び出し部分を定数に展開してくれる（定数関数）。☞[プロトタイプ](#プロトタイプ)

``` perl
sub PI () { 3.14; };
print PI; # コンパイル時にPIが3に展開される
```

　これを端折るものとしてconstantプラグマがある。　☞[プラグマ](#プラグマ)

``` perl
 use constatnt PI => 3.14;
```

### 第一引数のサブルーチンリファレンス

　プロトタイプで第一引数にサブルーチンを指定しておくと、sub { }でなく、単なる{ }表記で無名サブルーチンを渡せる。

``` perl
sub my_map (&@) {
    my ( $subref, @args ) = @_;
    my @results;
    for ( @args ) {
        push @results,  $subref->( $_ );
    }
    return @results;
}

my @mapped_list = my_map {  print $_[0];  }, @list;
```

### 波括弧の前のプラス（+{ }）

　ときどき +{ } という表記を見かけて「これはなんだろう」と首をかしげる人がいる。ググろうにもどうやって検索すればいいのやら……

　要はperlに「これは無名ハッシュだ」と教えるためのものである。{ }はブロック（スコープブロック、サブルーチンブロック）と無名ハッシュの両方で使われるため、時々perlが混乱するからだ。

``` perl
use Data::Dumper;
# 引数をとってハッシュリファレンスにして返すつもりだが……
sub wrong_func {  { @_ };  }
print Dumper wrong_func( ‘foo’,’bar’ ); # foo, barだ！
# +をつければ……
sub right_func { +{ @_ }; }
print Dumper righat_func(‘foo’,’bar’); # { ‘foo’ => ‘bar’ }
# この場合 return { @_ }; でもいいけど
```

### コンテキスト

　Perlが式を解釈するときに期待される文脈。スカラーとしてか、リストとしてか、真偽（boolean）としてか。

### boolean

　Perlにはboolean型はないが、booleanコンテキストはある。booleanコンテキストにおいて空文字と文字列”0”（”0.0”などはだめ）、数値の0、undefが偽となる。それ以外は全て真である。☞[0E0](#0e0)　☞[!!!0](#0)　☞[overload](#overload)

### 0E0

　文字列”0E0”は真偽（boolean）という観点では真値になるが、数値として扱うと0になる。そのため次のような振る舞いになる。

``` perl
use 5.14.0;
say ‘0E0’;      # => 0e0
say ‘0E0’ + 1;  # => 1
if ( ‘0E0’ ) { say ‘true’; } # true
```

　例えばデータベースが0件の処理に成功した場合、この文字列を返すことで処理としては成功、件数は0という返り値を実現できる。（DBIモジュールなどで実際に活用されている）。

### !!!0

　否定の論理演算子”!” を0に適用すると1になる。1に適用すると空文字になる。空文字に適用すると1になる。1を否定しても0にならないことに注意。

``` perl
use 5.10.0;
say !1;     #
say !!1;    # 1
say 0;      # 0
say !0;     # 1
say !!0;    #
say !!!0;   # 1
```

### 後置のif

　Perlでよく使われる構文。unlessも使える。

``` perl
print “ok\n” if $foo == 1;
```

　人によってこの書き方は好みがわかれるので共同作業の時は気をつけたい。それから変数宣言と一緒に使ってはならない。

``` perl
my $foo = 1 if $ARGV[0] eq ‘foo’; # ダメ、絶対
```

　上記の振る舞いは未定義である。Perlのバージョンによって結果がどうなるか保証されていない。バグの原因に なるので気をつけて。

### シグナル

　シグナルをキャッチするには特殊変数%SIGを使う。

``` perl
$SIG{INT}  = sub { print "Oops"; };
$SIG{ALRM} = \&wakeup;
```

### opcode（オプコード）

　Perlはプログラムをパースすると構文木を生成する。この構文木のノードがopcode。次にPerl仮想マシンがopcodeを辿っていくことで処理が実現する。

### B::Deparse

　Perlが生成した☞opcodeからPerlのソースコードを生成するモジュール。

``` perl
use strict;
use B::Deparse;
my $deparse = B::Deparse->new("-p", "-sC");
print $deparse->coderef2text( \&acme_hoge );
sub acme_hoge {
    my $foo = 1 + 2 +3 + 4;
    print "Hello World\n";
}
```

　↓

``` perl
{
    use strict 'refs';
    (my $foo = 10);
    print("Hello World\n");
}

$ perl -MO=Deparse b_deparse.pl # B系モジュールはOで指定する
```

　↓

``` perl
use B::Deparse;
use strict 'refs';
my $deparse = 'B::Deparse'->new('-p', '-sC');
print $deparse->coderef2text(\&acme_hoge);
sub acme_hoge {
    use strict 'refs';
    my $foo = 10;
    print "Hello World\n";
}
```

### 42

　よく使われる数字。perl付属のドキュメントにも時々顔を出すが、特にAcmeモジュールで。何しろ生命・宇宙・全てのことについての答えだから。とりあえず『銀河ヒッチハイクガイド』シリーズを読んでください。

> 「もう二度と、朝に目覚めて頭を悩ますことはないのです－－わたしは何者なのか、わたしの生きる目的はなんなのか、わたしが起きあがらず仕事に行かなかったからと言って、この宇宙にほんの少しでも影響があるのかと。なぜなら今日、ついに単純にして明快な答えが、生命と宇宙とその他もろもろという悩ましい問題を、すべて一挙に解きあかす答えが出るからです！」（Ｄ・アダムス『銀河ヒッチハイク・ガイド』河出文庫p.238より）

　この項目、一時期この42ページ目に記載されていたのだが、その後どんどんずれて残念な感じだった。今回一念発起してこのページに持ってきた。しかし項目動かすと色々大変……

### サブルーチンの属性

　こういう感じでサブルーチンに任意の属性を持たせられる。属性の設定などに関してはattributesプラグマを使うが説明は省略。

``` perl
sub method : foo : bar(‘baz’) { ... }
```

　Perl使いは誰しも一度はこのattributeにはまるとか（そして不要なものとして去っていく）。

### lvalue

　ここではサブルーチンが左辺値を返すことを意味する。☞[サブルーチン](#サブルーチン)属性

``` perl
my $value;
lvalue_test() = 3;
print $value; # 3
sub lvalue_test : lvalue {
    $value;
}
```

　これを応用して下記のようなことも。

``` perl
my $obj = FooBarObj->new;
$obj->baz = 10; # ←注目
print $obj->baz;

package FooBarObj;
sub new { bless { baz => undef }, shift; }
sub baz : lvalue {
    $_[0]->{ baz };
}
```

### 間接オブジェクト記法

　↓こんな感じ。

``` perl
package Taizen;
sub Acme { # Tiazen::Acmeでも同じ
    print "Hello Acme!\n";
}
Acme Taizen; # Taizen->Acme
```

　これによりprint STDERR \$strとかnew FooBar などか可能に。

### ...（yada yada演算子）

　未実装であることを明示するための三つの連続するピリオド。ヤダヤダ演算子。実行すると"Unimplemented"というメッセージを出して例外を発生させる。Perl 5.11.0から導入された。これによりいくつかのAcmeモジュールとそれに類するモジュールはその使命を終えた。

### say

　Perl5.9.3より導入された組み込み関数。機能上printの最後に改行をつけるのと同等。☞[use feature;](#use-feature)

### switch

　よくPerlにはswitch文がないのかと質問する人がいる。Perl5.8以降、ソースフィルタで擬似的に実現するSwitch.pmがコアモジュールとして存在していた。しかしPerl5.9.2から組み込みで本当にswitch文が使えるようになった。これはgivenとwhenを使う。☞[ソースフィルタ](#ソースフィルタ)

　しかし動作がトリッキーで予期した結果にならなかったりと色々すったもんだでPerl 5.18からexperimental（実験的機能）となった。☞[use feature;](#use-feature)

``` perl
use feature qw(switch);
given ($foo) {
    when (1)          { say "\$foo == 1" }
    when ([2,3])      { say "\$foo == 2 || \$foo == 3" }
    when (/^a[bc]d$/) { say "\$foo eq 'abd' || \$foo eq 'acd'" }
    when ($_ > 100)   { say "\$foo > 100" }
    default           { say "None of the above" }
}
# feature.podより
```

### \~~（スマートマッチ演算子）

　Perl 5.10.1（厳密には5.10だが）からスマートマッチ演算子 \~~ が導入された。

``` perl
%hash  ~~ $regexp;  # grep /$regexp/, keys %hash と同等
@array ~~ @expeced; # 配列の内容が同じか？
$scalar ~~ [1,2,3]; # grep { $_ == $b }(1,2,3) と同等
```

　値の種類により振る舞いが違う。その挙動の分かりにくさが混乱をもたらし、色々すったもんだでPerl 5.18からexperimental（実験的機能）となった。

### try catch

　ながらくPerlにはtry catch 構文がなかった。それを補うための様々なCPANモジュールもある。しかしPerl 5.34から try catch 構文が導入された。ただし、まだ実験的であり feature しないといけない。☞[evalと例外](#evalと例外)　☞[use feature;](#use-feature)

``` perl
use feature 'try';
try {
    some_function();
}
catch ($e) {
    warn "An error occurred: $e";
}
```

### XSとPP

　XSはPerlとCとをつなぐもの。CやC++で書かれたPerlモジュールを指すこともある。これに対してPerl（と、場合によってはPerlに付属の標準モジュール）だけで書かれたコードはPP（Puer Perl）という。

　速度が非常に重要な場合や、Perlの内部APIを直接利用する場合にはXSモジュールが必要となる。

### AUTOLOAD

　この名前の関数を定義しておくと、未定義の関数が呼ばれたときに代わりにこの関数が呼ばれる（元々の関数名は完全修飾名で変数\$AUTOLOADに格納される）。これを利用すると予め関数を定義しなくても動的に別のファンクションを呼び出すといった芸当が可能。

### goto &subroutine

　黒魔術の誉れが高いgotoだ。あるサブルーチンfoo内でgoto &bazすると、あたかも最初からbazが呼ばれたかのように（つまりfooから呼ばれたということがbazからは知ることができなくなる）振る舞う（fooに渡された引数もそのままbazに送られる）。AUTOLOADとセットで使うことが多い。というか元々そのために用意された。

　上記で述べたbazが何処から呼ばれたかを知るにcallerを使う。caller(\$n)すると\$nの数値分だけスタックを遡り、関数名やファイル名などの情報を返す。これがgoto &bazされると、遡ることができなくなるということ。

### ソースフィルタ

　perlがソースをパースするまえに、そのソースに変更を加えることができる。なんでもできてしまうのでAcme御用達（Acmeだけじゃないけど）。かなり古いPerlのバージョンでも内部的には使えたが、Perl5.8からは標準モジュールのFilterを通じて利用可能になっている。

　また、より発展的にPerl内部のAPIを利用しつつフィルタリングを行うCPANモジュールとしてDevel::Declareがある。

### Keyword::Simple

　プログラム実行時に新しいキーワードを導入してくれる。ソースフィルタに似ているがimport, unimportを通じてレキシカルに導入できるのでより細かい制御が可能だ。　☞[use](#use)　☞[no](#no)

### PadWalker

　黒魔術的CPANモジュール。通常は参照できない呼び出し側のレキシカル変数をいじれる。Acmeモジュールでもしばしば使われる。

``` perl
use PadWalker qw(peek_my);
sub foo { # 本来この中では$xは参照できない
    my $h = peek_my(1);
    ${ $h->{'$x'} }++;
}
my $x = 1;
foo();
print $x, "\n"; # 2
```

### PPI

　PurePerlなCPANモジュール。Perlで書かれたプログラムをパースできるのはperlだけとされるが、このPPIはコードをドキュメントとして解析・操作できる。ソースコードに対し様々な操作を動的に行う上でPPIは非常に協力な武器となる。

### LWP

　libwww-perl。ネットワークアクセスのための標準モジュール、CPANモジュール。例えば下記のような使い方。

``` perl
use LWP::UserAgent;

my $ua       = LWP::UserAgent->new;
my $response = $ua->get('http://search.cpan.org/');

if ($response->is_success) {
    print $response->decoded_content;
}
else {
    print $response->status_line;
}
```

　近年一部のプロトコル（https）が分離されたためこのパッケージに依存するモジュールが不具合を出すことが多い。要チェック。外部サイトからデータをとってくるという用途でAcmeモジュールでも大活躍している[^19]。☞[Furl](#furl)

### Furl

　LWPの天敵。日本のPerl Mongerらによって改良されまくった高速・軽量なネットワークアクセス用のモジュール。☞[LWP](#lwp)

### Moose

　北米のヘラジカ。Perlで近代的なオブジェクト指向を実現するのに使ったり使わなかったり。しかし重たいので軽くて互換性の非常に高いMouseもある。さらには両方を切り替えるAny::Mooseもある。

　Mooseがあんまり重いので、軽量版としてMooが作られた（Mouseのような互換性は持たない）。それからMooの機能を削った軽量版としてMoが作られた。Moを削って……Mができた[^20]。さらにその後にはNooseがきた。（3章で紹介）☞[Moo](03-chapter3.md#moo), Mo, M, Noose

　Mooは現在、CPANモジュールの多くで活用されている。

### WAF類

　Webアプリケーションフレームワーク。CPANにいっぱいあるので一々とりあげられないが、Acme的にはCatalyst用のものがある。自作WAFづくりは誰もが一度はかかる病気であるとかないとか。

### ORM類

　データベースとオブジェクトを云々かんぬん。CPANにいっぱいあるので一々とりあげられないが、自作ORMづくりは誰もが一度はかかる病気であるとかないとか。

### テンプレートエンジン

　CPANに色々あるので一々とりあげられないが、Acmeと若干関わるものとしてCPAN上のテンプレートエンジンの中で最速のText::Xslateを指摘しておく。☞[Acme::Perl::VM](acme/P.md#acmeperlvm)

### PSGIとPlack

　miyagawa氏によって進められたWebサーバとWebアプリケーションフレームワークとをつなぐインタフェースの仕様。PythonのWSGIから影響を受けている。各Webフレームワークがこの仕様に基づいていれば、開発者はサーバとの接続まわりを気にせずにすむという寸法。

``` perl
my $app = sub {
    my $env = shift; # 環境変数へのリファレンス
    return [ # status code、headers、bodyの順
        200,
        [ 'Content-Type' => 'text/plain' ],
        [ "ok!" ],
    ];
};
```

　PSGIの実装の一つがPlack。PSGIサーバやユーティリティ、ミドルウェアが付属している。

### ithread

　Perl5.8から標準モジュールthreadsを通じて利用できるマルチスレッド機構。interpreter threadの略。なぜinterpreterかというと、スレッドの一つひとつがperl interpreterそのものだから。メモリ喰い、遅い、不安定（すぐクラッシュする）と三拍子そろって良いところがなく、しょっちゅうディスられてる不遇の子。その愛されなさっぷりに、筆者は「愛スレっ娘」と呼んでいる。頑張れ、応援してるぞ。使ってないけど。

　ちなみに筆者は2000年代初頭threads関連の和訳を精力的にやってたのでちょっと思い入れがある。使ってないけど。

　そしてPerl 5.20で公式に使用が「非推奨」になった！！　南無……

### forks

　ithreadの天敵。forkを使ってithreadsをエミュレートする。　☞[ithread](#ithread)　☞[Acme::Damn](acme/D.md#acmedamn)

### Coro

　ithreadの天敵。Perlにとっての真のスレッドシステム。と、ドキュメントには書いてある。また丁寧なithreads批判もこのドキュメントにある。

``` perl
use Coro;

async {
   print "2\n";
   cede;
   print "4\n";
};

print "1\n";
cede;
print "3\n";
cede;
```

　まさかこのモジュールをネタにあんなAcmeモジュールが作られるとは作者のMarc Lehmannも思いもよらなかっただろう。　☞[ithread](#ithread)　☞[Acme::Coro::Suke](acme/C.md#acmecorosuke)

　Perl 5.22で内部実装の互換性が崩れ、Coroが動かなくなって大きな問題になった。☞[stableperl](#stableperl)　　現在はCoroが動くパッチが登場している。

### stableperl

　Perlの内部互換性が5.22で壊れたため、Coroが動かなくなるなどの不具合が発生した。業を煮やした作者（Marc Lehmann）がとうとう標準Perlをforkしてstableperlをリリースした。stableperlの運命や如何。

　なおstableperlについてはhttp://blog.schmorp.de/2015-06-06-a-stable-perl.htmlを参照。

　リーマン氏によるMakefile.PLに入れてバージョンチェックを行うCanary::Stabilityを「Acme的なあまりにもAcme的な」の章に入れようかとも思ったが、ここに記載するにとどめる。

### POE

　定番の非同期処理フレームワーク。つまり……ithreadの天敵。☞[ithread](#ithread)

### らくだ

　Perlのトレードマーク。例えば「らくだ本」と言えば一般的にはオライリー社の『プログラミングPerl』を指す。表紙を飾っているのだ。トレードマークの詳細についてはhttp://oreilly.com/pub/a/oreilly/perl/usage/を参照。

　ラクダを使うには許可が必要という指摘を受け、筆者は『Pythons & Perlmongers』[^21]をつくる際に同人誌でラクダの独自イラストを使ってもいいかO'Reillyにメールで問い合わせたが、ガン無視されてしまう。極東の同人誌など全く相手にされないというのがよく分かる悲話である。むかついたので次の同人誌『本日のAcme』では交尾しているラクダのシルエットを表紙に使った[^22]。今は昔の物語である。そんなわけで本書も元々は、だらけたラクダ「ダラク」の表紙が構想されていたが、代わりに酔っぱらったダメ人間が表紙を飾っている次第である。

☞巻末の「表紙の説明」

### リャマ

　オライリー社の『初めてのPerl』の表紙を飾る。らくだ科の動物。

### アルパカ

　オライリー社の『続・初めてのPerl』の表紙を飾る。らくだ科の動物。

### ポニー

　子馬。あるいはPONIE（Perl On New Internal Engine）。PONIEはPerl5からPerl6への橋渡しを目標として2003年から2006年まで開発された[^23]。　☞[Perl6](#perl6)

### Parrot

　オウム。この上でPerl6も動くらしいよ。Perl6実装の動向についてはhttp://gihyo.jp/dev/serial/01/modern-perl/0014が大変詳しいので参照されたし。☞[Perl6](#perl6)　　現在は廃れた。

### Pugs

　犬。Perl6も動くらしいよ。関数型言語Haskellで実装された。☞[Perl6](#perl6)

### Rakudo

　Rakuの公式実装。☞[Raku](#raku)　☞[Perl6](#perl6)

### PHP

　革命的で魔法のような言語[^24]。

### Python

　モンティパイソンとかニシキヘビ。あるいはプログラミング言語。Acmeモジュールで時々顔を出す。

### Ruby

　そうね、誕生石ならルビーなの[^25]。プログラミング言語。

### LISP

　声優ユニット。（（（もしくは括弧いいプログラミング言語）））

### The Perl Foundation (TPF)

　オープンな議論、コラボレーション、デザインとコードを通じてPerlとRakuの発展に貢献する非営利団体[^26]。Perlプロジェクトを金銭的に支援したり、YAPCをサポートしたり。

　2021年、Perlコミュニティの人種差別問題を放置してきたこと、行動規範をめぐる決定などが要因となってコアメンバの数人が辞任、Perl開発から離れるという問題が起きた[^27]。

### PM

　Perl Mongerの略。Perl使い。また、各都市・地域でのPerl Mongerの集まりもPM。例えばロンドンを拠点とするのはLondon.pm。

　日本国内ではSibuya.pm、Kansai.pm、Yokohama.pm、Kamakura.pm、Fukuoka.pm、Hokkaido.pm、Nagoya.pm、Sendai.pm、Okayama.pm、Niigata.pmなど。また公認ではないがHachioji.pmなども。

　公式PM一覧 http://www.pm.org/groups/

### YAPC

　Yet Another Perl Conference。Perlのお祭り。YAPC::EuropeやYAPC::Asiaなど様々な地域で開かれる。

　YAPC::NA 2012においてCPANに自作モジュールをアップしようという趣旨のトークがあり、その際に大量にAcme::\*モジュールがアップされた。本編ではこれらのモジュールを取り上げないので、アップされたモジュールを巻末の資料に掲載した。

### YAPC::Asia

　アジアで行われるYAPC。最初の開催の2006年から2015年まで全て日本の東京で開催された。そしてそこには『Acme大全』を売る作者の姿が……YAPC::Asiaで僕と握メ！　（YAPC::Asia 2012では出展していない）

　2015年でいったん終了したが、2016年以降は新体制のもと、年２回ペースで地方開催されている。

### アドベントカレンダー

　キリスト教のアドベント（待降節）の期間中、一日ごとに窓を開けていくカレンダー。技術系の世界においてはtipsを掲載していく。Perl界隈では2000年より始まっていて、2008年にtokuhirom氏によって日本に紹介された[^28]。

　JPerl Advent Calendarについては近年、http://perl-users.jp/articles/advent-calendar/　に集約されている。

　CPANには2000年から2010年までの取り上げられたモジュールをリストアップしたAdvent::Bundlesがある。　☞[Bundle::\*とTask::\*](#bundleとtask)

### CPANTS

　CPAN Testing Serviceの略。しーぱんつ。http://cpants.perl.org/。CPAN上の各ディストリビューションのメタデータや品質的な何か（Kwalitee）の情報を提供している。

### AnnoCPAN

　Annotated CPAN。CPANモジュールのPODに対して注釈をつけることができるWebサービス。http://www.annocpan.org/。

### BackPAN

　http://backpan.perl.org/。CPAN墓場。過去PAUSEサーバにアップされたモジュールがauthor別に保管されている。手に入らないAcmeモジュールがあったらGO![^29]

### DarkPAN

　企業のファイヤウォールの内側や、その他の隠れた場所で使われている、公にされることのないPerlモジュールを指す[^30]。DarkPANの管理、インストールのノウハウはよく話題になる。

### NoPAN

　奥 一穂氏によるsvnやgitなどのリポジトリから直接CPANモジュールをインストールするためのツールnopan。Not-only CPANの略[^31]。なお、CPANにあがっているApp::NoPANにはテスト用のデータとしてAcme::Hokというジュールが同梱されている。☞[DarkPAN](#darkpan)

### OrePAN

　tokuhirom氏によるcpanmと連携して動作するDarkPANマネージャー[^32]。2013年にOrePAN2が登場した。

☞[DarkPAN](#darkpan)　☞[cpanmによるお手軽なモジュールのインストール](#cpanmによるお手軽なモジュールのインストール)

### FrePAN

　search.cpan.orgはミラーリングの関係で、アップロードされたばかりのCPANモジュールの情報に遅れがでる。FrePAN（http://frepan.org/）はsearch.cpan.orgよりも早く最新情報を得ることのできるサイト。システム一式もhttps://github.com/tokuhirom/frepanから取得して自前で立ち上げることができる。現在はmetacpan APIを利用するようになった。　☞[MetaCPAN](#metacpan)

### PrePAN

　実際にCPANにアップロードする前に、有識者（？）にレビューを求めるためのサイト。antipop氏が立ちあげた[^33]。

### MetaCPAN

　CPANモジュールのMetaデータを提供するAPI。ソースコードも公開されている。例えばhttp://api.metacpan.org/source/Acme::ManekiNekoにGETメソッドでリクエストするとテキストデータが得られる。あるいはhttp://api.metacpan.org/author/MAKAMAKA に対してはJSON形式でデータが返ってくる。このAPIを利用して実装されているサイトの例としてはhttp://metacpan.org/やhttp://frepan.org/などがある。また、tokuhirom氏によるMeta CPAN API Explore　http://explorer.metacpan.org/。

☞[CPAN](#cpan)　☞[FrePAN](#frepan)

### AnPAN

　聞いたことがない。ご存じの方がいたらご教示ください。

### KanPAN

　さすがにKanPANもなさそう。

### search.cpan.org

　かつて多くの人々はCPANモジュールを検索するのにこのサイトを使った。2018年6月に閉鎖。現在アクセスするとmetacpanにリダイレクトされる。

### PBP

　Perlベストプラクティス（Perl Best Practices[^34]）。良いとされるPerlのコーディングスタイル。絶対というわけではないが、参考になることや学ぶべき点がたくさんある。これを元にしたCPANモジュールPerl::Criticがある。

### BEGINとEND

　perlはファイルをパース中にBEGINブロックをみつけると、直ちにその内容を実行する。ENDブロックはperlの実行が終了したときに定義した順番とは逆に実行される。この他にCHECKブロックとINITブロックがある。CHECKはコンパイルフェーズ終了後に実行される。INITはランタイム直前に実行される。

``` perl
# Perl 5.8.8のperlmodより
print         " 8. Ordinary code runs at runtime.\n";
END   { print "14.   So this is the end of the tale.\n" }
INIT  { print " 5. INIT blocks run FIFO just before runtime.\n" }
CHECK { print " 4.   So this is the fourth line.\n" }
print         " 9.   It runs in order, of course.\n";
BEGIN { print " 1. BEGIN blocks run FIFO during compilation.\n" }
END   { print "13.   Read perlmod for the rest of the story.\n" }
CHECK { print " 3. CHECK blocks run LIFO at compilation's end.\n" }
INIT  { print " 6.   Run this again, using Perl's -c switch.\n" }
print         "10.   This is anti-obfuscated code.\n";
END   { print "12. END blocks run LIFO at quitting time.\n" }
BEGIN { print " 2.   So this line comes out second.\n" }
INIT  { print " 7.   You'll see the difference right away.\n" }
print         "11.   It merely _looks_ like it should be confusing.\n";
```

　あとPerl 5.7.2からCLONEブロックがある。これはthreads利用の際、新しいスレッドが生成される度に呼び出される（親スレッドのコンテキストで）ので、モジュールの初期化などに利用する。☞[Acme::AllThePerlIsAStage](acme/A.md#acmealltheperlisastage)

### 最後の1;

　requireやuseした際に、モジュールの読み込みが成功したかどうかは、そのモジュールが真値を返すかどうかで判断される。偽値の場合にはPerlはエラーを出して終了する。そのため、真値を返すためにファイルの最後の行に1;をつけるのが慣習となっている。☞[use](#use)　☞[Acme::ReturnValue](acme/R.md#acmereturnvalue)

> 憔悴したプログラマ
>
> 「この最後の1行が落ちるとき、dieするのね」
>
> その晩、徹夜作業の嵐。コードはグチャグチャ。
>
> 目が覚めたプログラマがファイルを開いてみると、滅茶苦茶なコードの中でしっかりと最後の1;は残っていた。
>
> 傍らには';'のキーに指を置いたまま力尽きたペーアプログラマンさんの爆睡体が……
>
> オー・ラインリィー「最後の1;の行」より[^35]

　Perl5.13.2以降、package NAME block, package NAME version block構文が導入された。しかしファイルの最後に真値を返さなければならにことに変わりはない。

``` perl
# other.pl
use 5.014;
use Acme::Taizen;

say Acme::Taizen->VERSION;
Acme::Taizen->test;

# Acme/Taizen.pm

package Acme::Taizen 2011.0 {
    sub test {
        print "hello world\n";
    }
}
1;
```

### \_\_END\_\_

　リテラルトークンの一つ。ソースの終端を表す。これを見つけるとPerlはここから先を無視する。他に現在のパッケージ名を表す\_\_PACKAGE\_\_、フィル名の\_\_FILE\_\_、行数\_\_LINE\_\_、データパートの\_\_DATA\_\_がある。

``` perl
print __FILE__,"\n";
print __LINE__,"\n";
print __PACKAGE__,"\n";
__END__
ここから下は無視される
```

　↓

``` perl
literal_token.pl
2
main
```

　また、Perl 5.16から現在のサブルーチンへのリファレンスを返す\_\_SUB\_\_が導入された。

　というわけで、これでこの章はおしまい。

1;

\_\_END\_\_


[^1]: それぞれ1981年、1984年にエポック社が発売した家庭用ゲーム機。

[^2]: https://www.perl.com/article/announcing-perl-7/

[^3]: その他、Acmeというテキストエディッタもある。

[^4]: 冨田尚樹氏のhttp://e8y.net/mag/010-acme-bleach/ とその元記事であるhttp://www.perlmonks.org/?node_id=410774を参照されたし。また冨田氏からはAcmeの由来についてYAPC::Asia2009にて直接ご教示いただいた。

[^5]: 他にもMETA.yaml、META.jsonなど。

[^6]: https://speakerdeck.com/miyagawa/carton-1-dot-0-at-oscon-2013

[^7]: install-cpanmオプションなどもある

[^8]: 数年前まではほとんど存在してなかったので取り上げる余力があった。そのため今でもこの名前形式の場合は取り上げている。今後それらも一括して別章に移動させるかもしれない。

[^9]: Perl 5.6から。それ以前（後方互換を考慮して今でも）はvarsプラグマを使った。

[^10]: padとも呼ばれる。

[^11]: デフォルトは既存の動作。mroプラグマに引数'c3'を渡して利用する。

[^12]: Perl5.9.4からはDOESもある。

[^13]: 空の引数を渡せば呼ばれない。

[^14]: 他にもファイルを読み込む組み込み関数にdoがある。

[^15]: 変数を変更不能にする。Internals::系はこの他にもいくつかあるが、この関数は本書で言及されるているため、ここに記した。

[^16]: 一応5.6からだが、まともに動作するためには5.8.1以降。

[^17]: 最近はUnicodeという言い方も非推奨で単に「文字列」とよぶ。

[^18]: 全ての組み込み関数が対象ではない。prototype()で真値を返すもののみ。

[^19]: しかし非常に重いので最近（2010年当初）はWWW::Curl系が注目されていたが、現在はFurlというモジュールが爆速であるとして重宝されている。ただしAcmeモジュールで対応したものはまだ見たことがない。

[^20]: さらにMoosやMousseなどについても触れているakyim氏の記事なども参照：http://perl-users.jp/articles/advent-calendar/2012/casual/6

[^21]: どんぞこ楽屋の記念すべき同人誌第一冊目。2008年8月刊。

[^22]: 本当は「使ってくれ」と友人からもらった画像なので何とか使おうとしただけのこと。

[^23]: http://en.wikipedia.org/wiki/PONIE

[^24]: 星一開発セクション『革命的で魔法のような言語PHP』より

[^25]: 寺尾聰「ルビーの指環」より

[^26]: https://www.perlfoundation.org/

[^27]: https://arstechnica.com/gadgets/2021/08/the-perl-foundation-is-fragmenting-over-code-of-conduct-enforcement/

[^28]: http://blog.64p.org/entry/20081216/1229387324

[^29]: http://perl-users.jp/articles/advent-calendar/2009/casual/22.html参照。

[^30]: https://www.socialtext.net/perl5/darkpan

[^31]: http://d.hatena.ne.jp/kazuhooku/20100115/1263532644

[^32]: http://d.hatena.ne.jp/tokuhirom/20101117/1289952012

[^33]: http://blog.kentarok.org/entry/20111004/1317741098

[^34]: Damian Conway著。邦訳『Perlベストプラクティス』。

[^35]: 参考「最後の一枚の葉」http://www.aozora.gr.jp/cards/000097/card532.html
