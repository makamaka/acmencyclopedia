# ２章　Acme大全：S

[← R](R.md) | [凡例・索引](../02-chapter2.md) | [T →](T.md)

## Acme::SaBalTongMun

**1.100830** ([KEEDI](https://metacpan.org/author/KEEDI))

> *傘連判状をつくる*

　サバルトンムンをつくる。サバルトンムン（沙鉢通文）とは韓国語[^1]で円形上申書（傘連判状）のこと。東学農民革命（甲午農民戦争）の時代に使用された[^2]。

``` perl
use Acme::SaBalTongMun;
my $sabal = Acme::SaBalTongMun->new(
    radius    => 30,
    font      => '/usr/share/fonts/japanese/TrueType/sazanami-mincho.ttf',
    font_size => 20, color     => '#000000',
    people    => [
      'Acme太郎', 'Acme子',
      'Acme次郎', 'Acme左右衛門',
      'まかまか般若波羅蜜', 'どんぞこ楽屋',
    ],
);
my $image = $sabal->generate;
binmode STDOUT;
print $image->png;
```

<img src="../media/image7.png" width="195" height="195" alt="SaBalTongMun" />

## Acme::SafetyGoggles

**0.06** ([MOB](https://metacpan.org/author/MOB))

> *安全ゴーグル*

　利用しているモジュールがソースフィルタを利用しているかチェックする。信用できないプログラムでこのモジュールを使えばフィルタ前後で差分を表示してくれる。

　ちなみに警告はしてくれるけど実行はされる。

``` perl
#（untrust.pl）
use Acme::Echo qw/lines/;
use Acme::SafetyGoggles;
print "hello world\n";
```

　　↓

``` perl
File untrust.pl has been source filtered!
1,4c1,2
< use Acme::Echo qw/lines/;
< use Acme::SafetyGoggles;
< print "hello world\n";
<
---
> print $Acme::Echo::fh q{print "hello world\n";
> }; print "hello world\n";
===
 at untrust.pl line 4
use Acme::SafetyGoggles;
print "hello world\n";
hello world
```

## Acme::Samurai

**0.04** ([TOMITA](https://metacpan.org/author/TOMITA))

> *侍でござ候*

　日本語テキストを侍言葉に変換するでござる[^3]。

``` perl
# ドキュメントより
use Acme::Samurai;
use utf8;
Acme::Samurai->gozaru("私、侍です"); # それがし、侍でござる
```

## Acme::Schlong

**0.001** ([DBR](https://metacpan.org/author/DBR))

> *ナニのサイズを測る？*

``` perl
$lenght = Acme::Schlong->new->size; # cm?
```

　あなたがお使いのマシンのナニのサイズを測るモジュールである。……何？

このモジュールの作者がかつて打ち込んだ謎の呪文

``` perl
echo `uptime|grep days|sed 's/.*up \([0-9]*\) day.*/\1\/10+/'; cat /proc/cpuinfo|grep MHz|awk '{print $4"/30 +";}'; free|grep '^Mem' | awk '{print $3"/1024/3+"}'; df -P -k -x nfs | grep -v 1k | awk '{if ($1 ~ "/dev/(scsi|sd)"){ s+= $2} s+= $2;} END {print s/1024/50"/15+70";}'`|bc|sed 's/\(.$\)/.\1cm/'
```

に触発されてつくったらしい。ちなみに上記のコードを実行するとマシンの起動時間、CPU、メモリ、ディスク容量から数値が決定される。

## Acme::Scripticide

**0.000004** ([DMUEY](https://metacpan.org/author/DMUEY))

> *この残酷な世界にさようなら*

　good_bye_cruel_world()を提供する。引数を与えれば、その台詞を残してuseしたプログラムは上書きされる。そうでなければプログラム自体が削除される。単に use Acme::Scripticide;してもプログラムは削除される。

## Acme::ScriptoPhrenic

**0.000002** ([DMUEY](https://metacpan.org/author/DMUEY))

> *スクリプト的人格*

　use Acme::ScriptoPhrenic;から下の行にある（ファイルのパス）をスクリプトの人格とみたてる。プログラムを実行するたびにランダムにそれらのファイルが実行される。

``` perl
use Acme::ScriptoPhrenic;
/path/script1.pl
/path/script2.pl
...
```

## Acme::Scurvy::Whoreson::BilgeRat

**1.0** ([DCANTRELL](https://metacpan.org/author/DCANTRELL))

> *多言語罵り言葉生成装置*

　「万国海賊のように話す日」[^4]にちなんでつくられた。☞[Acme](../01-chapter1.md#acme)::Lingua::Pirate::Perl

## Acme::Scurvy::Whoreson::BilgeRat::Backend::insultserver

**1.0** ([SIMONW](https://metacpan.org/author/SIMONW))

> *すごいサービスがあったものだ*

　かつてhttp://insulthost.colorado.eduのport1695にtelnet接続するとランダムに侮辱してくれるサーバがあったらしいのだが、現在はダウンしている。その代わりにつくられたのが、Acme::Scurvy::Whoreson::BilgeRatを利用したこのモジュールである。☞[Acme::Scurvy::Whoreson::BilgeRat](#acmescurvywhoresonbilgerat)

## Acme::SDUM::Renew

**0.02** ([ROOT](https://metacpan.org/author/ROOT))

> *Minho大学の電子図書館関連*

　ポルトガルのMinho大学の電子図書館[^5]の利用に関わるモジュール、らしいことまではわかった。

## Acme::September::Eternal

**1.0** ([CAVAC](https://metacpan.org/author/CAVAC))

> *終わらない9月からの日数を計算*

> 永遠の9月または終わらない9月とは、1993年9月以降を指すUsenetスラングである。この月にインターネットサービスプロバイダAmerica Online（AOL）がUsenetアクセスの提供を開始して、圧倒的な数の新規ユーザが流入したことにより、既存のオンラインフォーラムの文化が不可逆に変わってしまった現象を指す。[^6]

　与えられた日付が永遠の9月から数えて何日目かを返す関数を提供する。

``` perl
perl -MAcme::September::Eternal -E"say eternalseptemberize('2021-12-31 00:00:00')"
Fri, 10349th et. Sept. 1993 00:00:00
```

　このモジュールがやがて ☞[Acme::December::Eternal](D.md#acmedecembereternal) を生み出す。

## Acme::SexualReproduction

**0.013** ([AITAP](https://metacpan.org/author/AITAP))

> *なんかk選択に適しているモジュールらしいんだけど*

　子プロセスを生成するする関数femaleと子種を渡す関数maleを提供する。これにより二つのプロセスの「遺伝子」を継承することで、より生き残りやすいプログラムを生成する。　……えーと、言ってること伝わってる？

``` perl
use Acme::SexualReproduction qw(male female);
use Data::Dumper;
use utf8;

my $key = 'つがい';

if ( my $pid = fork ) { # ♂
    my %genes = map { $_ => 1 } ('a'..'e');
    sleep 1;
    male($key, { %genes });
    waitpid($pid, 0);
}
else { # ♀
    my %genes = map { $_ => 2 } ('a'..'e');
    print "wait....\n";
    my $pid = female($key, \%genes);

    if ($pid == 0) { # つがいの子……新たな遺伝子！
        print Dumper(\%genes);
    }
    else {
        waitpid($pid, 0);
    }
}
```

　こんな感じのスクリプトを実行すると、maleとfemaleに渡した遺伝子が混ざったプロセスが誕生するというわけ。

``` perl
$ perl sexual_reproduction.pl
$VAR1 = {
          'b' => 2,
          'a' => 2,
          'c' => 1,
          'd' => 1,
          'e' => 2
        };
```

## Acme::SGABRIEL::Utils

**0.01** ([SGABRIEL](https://metacpan.org/author/SGABRIEL))

> *習作モジュール*

　引数の合計を返す関数sum()を提供。　☞[習作モジュールとしてのAcme](../01-chapter1.md#習作としてのacmeモジュール)

## Acme::Shining

**0.01** ([BULKDD](https://metacpan.org/author/BULKDD))

> *勉強ばかりしてるとジャックは馬鹿になる*

　あなたの小説を出力するmy_novel()を提供する……

下記のような感じで微妙に違う文字列が無限に出力される。

``` perl
$ perl -MAcme::Shining -e'Acme::Shining::my_novel()'
All work and no play makes JaCk a dull boy
All worK and no play makes Jack a dull boy
All work and no play makes Jack a dull boY
All work And no play makes Jack a dull boy
All work and no play makeS Jack a dull boy
All work and no play makes JacK a dull boy
All work and no play mAkes Jack a dull boy
All work aNd no play makes Jack a dull boy
All work and no play makes Jack a dull boy
All work and no play makes Jack a dull boy
All wOrk and no play makes Jack a dull boy
All work and no pLay makes Jack a dull boy
All work and no play makes Jack a Dull boy
All work and no Play makes Jack a dull boy
All work and no play makes Jack a dull boy
All work and no play makes Jack a dulL boy
All work and no play makes Jack a dull Boy
All work and no play makes Jack a dulL boy
All work and no play makes JacK a dull boy
……
```

　ドキュメントのAUTHORの項目をみるとジャック・トランスとあるように、ネタ元はスティーヴン・キングのホラー小説「シャイニング」である。

## Acme::Shukugawa::Atom

**0.00004** ([DMAKI](https://metacpan.org/author/DMAKI))

> *夙川アトム風に変換*

　与えられた日本語を夙川アトム[^7]風に変換する。

``` perl
use Acme::Shukugawa::Atom;
use utf8;
Acme::Shukugawa::Atom->translate('銀座で午前0時に寿司行こう');
# ザギンでテッペンにシースーコウイー
```

## Acme::Signum

**0.01** ([RLZWART](https://metacpan.org/author/RLZWART))

> *番号でシグナルハンドラ*

　Perlでシグナルハンドラを扱うのに%SIGがあるが、数値でも扱えるように@SIGを提供する。

``` perl
# ドキュメントより
use Acme::Signum;
$SIG[3] = sub{ print "this works\n" };
kill(3,$$);
```

## Acme::Siteswap

**0.03** ([LUKEC](https://metacpan.org/author/LUKEC))

> *サイトスワップの妥当性をチェック*

　↓とのこと。

> サイトスワップ（Site swap）とは、トスジャグリングのパターンを表す数列。 1980年代に定式化され、以来最も一般的なトスジャグリングの記述法となったサイトスワップノーテーションに則って記述されたものである。その記述法を直感的に説明するならば、ボール・クラブ等を投げる高さ（厳密には投げてからキャッチするまでの時間間隔）を数値に置き換えた数列であると言える。それ以外の情報を持たないため、シンプルで扱いやすい反面特殊な投げ方をするパターンを定義することはできない。数列である為、数学的な処理でジャグリング可能性の判定や新しいパターンを作り出すこと等が可能。
>
> （Wikipedia「サイトスワップ」[^8]より）

## Acme::SList::Scheduler

**0.04** ([KEICHNER](https://metacpan.org/author/KEICHNER))

> *Slistのバッチファイルのスケジューリング*

　プログラムのSlist用バッチファイルのスケジューリングを行う。……が、Slistが何なのかわからない。単方向リストのことかとも思ったのだが、どうも違う。ドキュメントにも何も書いてない（関数の説明すら！）。☞[Acme::SList::Utilities](#acmeslistutilities)

## Acme::SList::Utilities

**0.04** ([KEICHNER](https://metacpan.org/author/KEICHNER))

> *Slistのユーティリティ*

　プログラムのSlist用ユーティリティ。……が、Slistが何なのかわからない。単方向リストのことかとも思ったのだが、どうも違う。ドキュメントには何も書いてないし（関数の説明すら！）。mkdir –p の代わりをするようなcrdirとかエポック秒から日付を返すsdateとか、何か色々関数があるのだけど、いまいち関連性がわからない。

☞[Acme::SList::Scheduler](#acmeslistscheduler)　☞[Acme::SList::XSLT](#acmeslistxslt)

## Acme::SList::XSLT

**0.04** ([KEICHNER](https://metacpan.org/author/KEICHNER))

> *XML::LibXSLTとWin32::MinXSLTとを透過的に変換*

　たぶん表題どうりなのだろう。しかしSlistが何なのかわからない。☞[Acme::SList::Utilities](#acmeslistutilities)

## Acme::Smirch

**0.91** ([JNAGRA](https://metacpan.org/author/JNAGRA))

> *コードを汚します*

　Acme::Bleachの逆みたいなもの。☞[Acme::Bleach](B.md#acmebleach)

``` perl
print “Hello World;
```

　　↓

``` perl
$==$';$;||$.|$|;$_='*$(^@(%_+&);@-);~~,.*+,./|);;;~~@-~~~~;;(),.;.,./@,./@,.;_~~@-;.);,.;_);~~,./@,.;;~~~~;#-(@-__&$#%^';$__='`'&'&';$___="````"|"$[`$["|'`%",';$~=("$___$__-$[``$__"|"$___"|("$___$__-$[.%"]).("'`"|"'$["|"'#"].'/.*?&([^&]*)&.*/$'.++$=.("/``"|"/$[`"|"/#'"].(";`/[\\`\\`$__]//`;"|";$[/[\\$[\\`$__]//`;"|";#/[\\\$\\.$__]//'"].'@:=("@-","/.","~~",";#",";;",";.",",.",");","()","*+","__","-(","/@",".%","/|",";_");@:{@:}=$%..$#:;'.('`'|"$["|'#']."/(..)(..)/".("```"|"``$["|'#("').'(($:{$'.$=.'}<<'.(++$=+$=).')|($:{$'.$=.'}))/'.("```;"|"``$[;"|"%'#;"].("````'$__"|"%$[``"|"%&!,"].${$[];`$~$__>&$=`;
```

## Acme::Snark

**0.04** ([AJGOUGH](https://metacpan.org/author/AJGOUGH))

> *スナーク狩り*

　3回以上同じ値を入れると、条件判定で必ず真になるtie変数。ルイスキャロルの作品より。

``` perl
tie $foo, Acme::Snark;
$foo = 0;
$foo = 0;
$foo = 0;
print "真実 if $foo;
```

## Acme::Sneeze

**0.02** ([MIYAGAWA](https://metacpan.org/author/MIYAGAWA))

> *くしゃみをすると……*

　くしゃみをしたときの作法をシミュレート。

``` perl
package My::Class;
use Acme::Sneeze;
package Other::Class;
my $object = My::Class->new;
$object->sneeze; # Other::Classでblessされる
```

　英語圏ではくしゃみをすると周りの人が”Bless you”と言う（イスラム圏でも同様らしい）。perlでbless \$you; すると現在のパッケージにblessされる。かくして、上記例のような動作となる。☞[Acme::Sneeze::JP](#acmesneezejp)

## Acme::Sneeze::JP

**0.01** ([MIYAGAWA](https://metacpan.org/author/MIYAGAWA))

> *日本でくしゃみをすると……*

　日本においてくしゃみをしたときの作法をシミュレート。☞[Acme::Sneeze](#acmesneeze)

``` perl
package MyClsas;
use Acme::Sneeze::JP;
{
  my $object = MyClsas->new;
  $object ->sneeze;
}# $objectは破壊されていない
```

　日本では誰かに噂されるとくしゃみが出るといわれている。つまり、くしゃみをしたオブジェクトは誰かに噂さ（参照）れている。かくして、リファレンスカウントが0にならず、いつまでたってもガベージコレクションの対象にならない。

## Acme::SOAP::Dodger

**0.002** ([STRYTOAST](https://metacpan.org/author/STRYTOAST))

> *SOAP嫌いの人のために*

　%INC内にSOAP[^9]関連のモジュールがあると、シンボルテーブルから削除してしまう。作者がなぜSOAPがダメなのかを議論していて思いついたようだ。soap-dodgerは不潔な人という意味。

## Acme::Songmu

**v0.1.0** ([SONGMU](https://metacpan.org/author/SONGMU))

> *Songmu*

　このモジュールの作者Songmu の誕生日、姓名をプロパティに持つインスタンスを返す。gmu メソッドにより標準出力に「ぐむー」と出力される。 Songmu は発音が「そんむー」なのだが、よく「そんぐむー」と呼ばれているのでこのメソッドは便利（何が？）。

``` perl
$ perl -MAcme::Songmu -E"Acme::Songmu->instance->gmu"
ぐむー
```

## Acme::Sort::Bogosort

**0.05** ([DAVIDO](https://metacpan.org/author/DAVIDO))

> *ボゴソート*

　ソートアルゴリズムの一つボゴソートの実装。ボゴソートは、リストをランダムにシャッフルし、それが正しくソートされていなければ再度シャッフルしなおすソート方法である（非安定ソート）。平均的な計算時間はO(n×n!)で、最悪の場合無限に時間がかかる。

``` perl
use Acme::Sort::Bogosort;

my @unsorted = qw/ 5 2 4 3 1 /;
my @sorted   = bogosort( @unsorted );

@sorted = bogosort(
    sub{ return $_[1] <=> $_[0]; },
    @unsorted
);
```

　第一引数に正しいソート順のリストリファレンスかソートできたかを確認するためのコードリファレンスを渡せる。デフォルトはsub { \$\_\[0\] cmp \$\_\[1\] } 相当。☞[Acme::Sort::Bozo](#acmesortbozo)

## Acme::Sort::Bozo

**0.05** ([DAVIDO](https://metacpan.org/author/DAVIDO))

> *ボゾソート*

　ソートアルゴリズムの一つであるボゾソートの実装。ボゾソートは、リストから要素を二つランダムにとりだし、入れ替え、正しくソートされるまでこれを繰り返すソート方法である（非安定ソート）。平均的な計算時間はO(n×n!)。

``` perl
use Acme::Sort::Bozo;

my @unsorted = qw/ 5 2 4 3 1 /;
my @sorted   = bozo( @unsorted );

@sorted = bozo(
    sub{ return $_[1] <=> $_[0]; },
    @unsorted
);
```

　第一引数に正しいソート順のリストリファレンスかソートできたかを確認するためのコードリファレンスを渡せる。デフォルトはsub { \$\_\[0\] cmp \$\_\[1\] } 相当。

☞[Acme::Sort::Bogosort](#acmesortbogosort)

## Acme::Sort::Sleep

**0.001** ([DEFCON](https://metacpan.org/author/DEFCON))

> *スリープソート*

　ソートアルゴリズムの一つであるスリープソート（バケットソートの一種）を提供する。スリープソートとは、与えられた数値の時間だけ非同期プロセス内でsleepし、終了した順に値を返すというもの。与えた数値の最大数だけ時間がかかる！

``` perl
use Acme::Sort::Sleep qw(sleepsort);
my @sorted = sleepsort(3, 5, 1, 8, 10, 7) );
# ... 約10秒後
# => 1,3,5,7,8,10
```

## Acme::Speed

**0.01** ([KITAK](https://metacpan.org/author/KITAK))

> *Speedといっても速さとかそっちではない*

　日本のボーカル＆ダンスグループSPEEDのメンバーの情報を得られる。

``` perl
my $speed = Acme::Speed->new;
my @members = $speed->members;
```

## Acme::Spider

**0.02** ([KASEI](https://metacpan.org/author/KASEI))

> *蜘蛛の糸*

　Damian Conwayは蜘蛛が嫌い。このモジュールをuseすると、彼のつくったモジュールをuseできなくなる[^10]。@INCに仕掛けをして実現。

## Acme::Spinner

**0.03** ([CFEDDE](https://metacpan.org/author/CFEDDE))

> *例の回転するやつ　→　\|\\/…*

　長い処理を行っているときに、コンソール画面に出てくる、クルクル回るアレを簡単に実現するモジュール。

``` perl
my $spinner = Acme::Spinner->new();
while( 1 ) {
    print STDERR $spinner ->next(), "\r";
    # ここに何か処理
}
```

　↓ちゃんとお見せできませんが、こんな感じで……

``` perl
|
\
-
/
```

## Acme::Spinodal::Utils

**0.01** ([SPINODAL](https://metacpan.org/author/SPINODAL))

> *習作モジュール*

　引数に渡した数値の合計を返す関数sum()を提供。意外と引数のチェックが細かい。☞[習作モジュールとしてのAcme](../01-chapter1.md#習作としてのacmeモジュール)

## Acme::Spork

**0.000008** ([DMUEY](https://metacpan.org/author/DMUEY))

> *先割れスプーン*

　スプーンの先がフォークみたいに割れてる食器。アレをspoon + forkでsporkという。このモジュールはforkを拡張するので、Sporkなのだそうだ。

## Acme::Stardate

**20081112.31792** ([CFEDDE](https://metacpan.org/author/CFEDDE))

> *宇宙暦を返す*

　現在の宇宙暦を返してくれる。宇宙暦は『スタートレック』シリーズなどで使われる暦。時分を少数で表す。

``` perl
use Acme::Stardate;
my $t = stardate(); # 現在時刻をyyyymmdd.fffffで返す
```

## Acme::Stegano

**0.02** ([ANARION](https://metacpan.org/author/ANARION))

> *ステガノグラフィ　ファイルの中に隠す*

　ファイルの中に文字を隠す。

``` perl
my $st = Acme::Stegano->new("hello.txt");
$st->insert("test");
```

## Acme::Steganography::Image::Png

**0.06** ([NWCLARK](https://metacpan.org/author/NWCLARK))

> *ステガノグラフィ　画像の中に隠す*

　画像の中にデータを隠す。4種類の実装があり、FlashingNeonSignGreyは灰色の画像になってしまう。それ以外は各ピクセルの色を微妙に変更することで実現する。クラス名の数字はそれぞれRGB値を何ビット変更するかを示している。

``` perl
use Acme::Steganography::Image::Png;
use Carp ();

*Acme::Steganography::Image::Png::RGB::croak
                                = sub { Carp::croak(@_) };

my $secret = 'Top Secret!';
my $i = 0;

for my $style (qw/FlashingNeonSignGrey
                  RGB::556 RGB::323 RGB::556FS/) {
  my $class = 'Acme::Steganography::Image::Png::' . $style;
  my $writer = $class->new();
  # $secretのデータがcamouflage.jpgに隠される
  $writer->data(\$secret);
  my @filenames = $writer->write_images("camouflage.jpg");
  # 生成されたファイル名が返る
  for ( @filenames ) {
    rename( $_ => ( $_ = $i++ . "-$_" ) ) && say $_;
  }
  # 画像がいるを読み込む
  say $class->read_files(@filenames); # => Top Secret!
}
```

## Acme::Sterling

**0.001** ([TEDKAT](https://metacpan.org/author/TEDKAT))

> *Dist::Zillaで遊ぶ*

　Dist::Zilla::Plugin::ModuleBuildで生成されたモジュール。というだけと思われる。特に何もしないモジュールである。

## Acme::String::Trim

**0.003** ([ABHIISNOT](https://metacpan.org/author/ABHIISNOT))

> *trim機能はおまけ*

　dist-zilla、githubとcpanを使った実験用モジュール。一応文字列の前後の空白を取り除く機能がついている。

## Acme::StringFormat

**0.04** ([GFUJI](https://metacpan.org/author/GFUJI))

> *%フォーマット*

　PythonやRuby、C++にみられる、%フォーマット演算子を導入する。Perl5.10以降対応。

``` perl
# ドキュメントより
say '[%s][%s]' % 'foo' % 'bar'; #  [foo][bar]
```

## Acme::Study::BLACKJ

**0.01** ([BLACKJ](https://metacpan.org/author/BLACKJ))

> *習作モジュール*

　何もしないfunction1, function2が用意されているだけである。

☞[習作モジュールとしてのAcme](../01-chapter1.md#習作としてのacmeモジュール)

## Acme::Study::OS::DateLocales

**0.03** ([SREZIC](https://metacpan.org/author/SREZIC))

> *CPANテスターの結果を利用して日付ロケールの調査*

　CPANテスターの結果を悪用（？）して、strftimeの%OBオプションが有効かどうかを調査する。ディストリ同梱のテストファイルで調査のための関数（weekday_and_month_names_dump）を呼び出す。テストがfailすれば使えないということになるのでCPANテスターのデータから色々わかるという寸法。☞[Acme::Study::Perl](#acmestudyperl)

　既に調査は終わり、現在のバージョンではドキュメント内にて結果が公表されている（テストファイルの方は常に成功するように変わっている）。

　POSIXベースのロケールは信用するべきでなく、DateTime::Locale使った方がよいとしている。

## Acme::Study::Perl

**0.000002** ([ANDK](https://metacpan.org/author/ANDK))

> *テストスートに使う*

　式とコメントを取り、結果やエラーをダンプするstudyperlを導入する。

　このモジュールをテストスートに組み入れることで、CPANテスターの結果から様々なプラットホームでのPerlの動作を調査できる。

``` perl
use Acme::Study::Perl qw(studyperl);

studyperl( 'some_feature()', "did_some_feature_on_perl");
# =>
{
    "#" => "did_some_feature_on_perl",
    "<" => "some_feature()",
    ">" => 結果,
    "\@" => （あれば）エラーメッセージ
}
```

## Acme::Study::SREZIC

**2.00** ([SREZIC](https://metacpan.org/author/SREZIC))

> *CPANテスターの結果を利用してクラッシュ報告*

　このモジュール自体はXML::LibXMLとGDをuseするだけのモジュールで本当に重要なのはテストの方。XML::LibXML、GDの順でuseするとクラッシュするか無限ループする場合があるらしいので、CPAN Testerの報告を利用して環境やバージョンを収集する目的のためのディストリビューションである。

☞[Acme::Study::Perl](#acmestudyperl)

　現バージョンでは元の使命を終えて、下記のようなコードがテストされている。

``` perl
my $f = 279.117156982422;
my $got = unpack('f>', pack ('f>', $f));
cmp_ok abs($f-$got), "<", 0.000001;
```

## Acme::Sub::Parms

**1.03** ([SNOWHARE](https://metacpan.org/author/SNOWHARE))

> *名前付きパラメータを簡単に*

　名前付きパラメータを導入する。ソースフィルタで実現。引数毎に必須、オプショナルなどの細かい設定が可能。

``` perl
sub hoge {
     BindParms : (
         my $foo : foo;
         my $bar : bar;
     )
     #...
}

hoge( foo => 1, bar => 2 );
```

## Acme::SuddenlyDeath

**0.09** ([PAPIX](https://metacpan.org/author/PAPIX))

> *突然の死！*

　「突然の○○」というASCIIアートを簡単につくれる。なお本来モジュール名は文法上SuddenDeathとなるはずだが、意図的にSuddenlyになっている[^11]。

``` perl
use Acme::SuddenlyDeath;
use utf8;
use Encode;
print encode_utf8( sudden_death( '突然ﾉｼ' ) ), "\n";
# ＿人人人人＿
# ＞ 突然ﾉｼ ＜
# ￣^Y^Y^Y^￣
```

## Acme::SuperCollider::Programming

**0.02** ([ADAMK](https://metacpan.org/author/ADAMK))

> *Super Collider[^12]のために*

　1を返すsupercollider_programming()を提供。ある人気ランキングでSuper Colliderが96位になったことに対して、より正確で本当の位置に回復させるためのモジュール。

## Acme::SvGROW

**0.03** ([DAVIDNICO](https://metacpan.org/author/DAVIDNICO))

> *文字列のメモリ確保*

　大きな文字列のために予めスカラー変数のメモリを確保するSvGROWを導入する。Perlの内部APIに同名・同機能のものがあるが、左辺値として扱えるようにするためのテクニック。

``` perl
use Acme::SvGROW;
SvGrow($BigString, 100000);
# 5.8以降なら下記も可能
SvGrow($BigString, 100000) = InitialValueOfBigString();
```

　メモリ確保にはData::PeekがインストールされていればData::PeekのDGrowを使う。インストールされていなければ

``` perl
$x = pack 'x' . $lengh; $x = '';
```

という方法になる。下記のような方法もありえるが、これは遅い[^13]。

``` perl
$x =  'x' x $lengh; $x = '';
```

## Acme::SWUECHO::Meta

**0.02** ([SWUECHO](https://metacpan.org/author/SWUECHO))

> *勉強用モジュール*

　SWUECHOがモジュールの勉強用に作成したAcmeモジュール。現在のパッケージで定義されているサブルーチン名を返すsubs_in_current_pkgや、与えたモジュールのパスを返すmodule_pathなどがある。

　なおドキュメントにはmethods_in_current_pkgとあるがsubs_in_current_pkgが正しい。

## Acme::Syntax::Examples

**0.001** ([RWSTAUNER](https://metacpan.org/author/RWSTAUNER))

> *パースやシンタックスハイライトのテスト用*

　パースしたりシンタックスハイライトしたりするためのPerlシンタックスのサンプル。インデックス化されないようになっている。☞[インデックス化されない](../01-chapter1.md#インデックス化されない)

## Acme::Syntax::Python

**0.01** ([PEDLAR](https://metacpan.org/author/PEDLAR))

> *Python風シンタックス*

　Python風の構文でPerlが書けるようにする。Filterで実装されている。

Class定義やLambdaなどもサポートされている。

``` perl
use Acme::Syntax::Python;
from Data::Dumper import 'Dumper';

def print_dump($thing):
    print Dumper $thing;

def hello:
    print "Hello\n";

hello();
print_dump("Acme");
```

## Acme::SysPath

**0.05** ([JKUTEJ](https://metacpan.org/author/JKUTEJ))

> *Sys::Pathのサンプル*

　Sys::Pathというモジュールのサンプルだそうな。

---

[← R](R.md) | [凡例・索引](../02-chapter2.md) | [T →](T.md)


[^1]: モジュールの作者のemailアドレスから判断してKoreaを韓国語と記した。

[^2]: http://www2u.biglobe.ne.jp/~hirakatu/03%20karabura%20510.htm等参照

[^3]: そいうえば筆者も似たようなものを自サイトで公開してた。（遠い目）

[^4]: http://www.talklikeapirate.com/

[^5]: http://www.sdum.uminho.pt/

[^6]: https://ja.wikipedia.org/wiki/%E6%B0%B8%E9%81%A0%E3%81%AE9%E6%9C%88

[^7]: 日本のお笑い芸人。

[^8]: http://ja.wikipedia.org/wiki/%E3%82%B5%E3%82%A4%E3%83%88%E3%82%B9%E3%83%AF%E3%83%83%E3%83%97 2009年7月18日現在。

[^9]: Simple Object Access Protocol

[^10]: しかしデータが結構古いので、正しくない可能性がある。

[^11]: ｢本来の"sudden death"とはちょっと違うニュアンス(?)のモジュールなので, あえて"sudden death"を避けて, "suddenly death"にした｣http://blog.papix.net/entry/2013/05/09/011531

[^12]: 音響合成用プログラミング。

[^13]: Data::Peekのドキュメントにベンチマークの結果がある。
