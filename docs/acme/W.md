# ２章　Acme大全：W

[← V](V.md) | [凡例・索引](../02-chapter2.md) | [X →](X.md)

## Acme::W

**0.03** ([DAMEO](https://metacpan.org/author/DAMEO))

> *草を生やすwww*

　このモジュールをuseするとwソース内の組みw込み関数の代わりにw草（w）wを生やかすwwwしかしwコードは依然W同様に実行されるwWwWww

``` perl
use Acme::W;

my $www = 'www';

if ( $www eq 'www' ) {
    print "Hello World\n";
}
```

　↓

``` perl
use Acme::W;

WWW $www = 'www';

wWW ( $www www 'www' ) {
    WWwwWW "Hello World\n";
}
=pod
# This file rewrote by Acme::W version 0.03.
# The following codes are original codes.
use Acme::W;

my $www = 'www';

if ( $www eq 'www' ) {
    print "Hello World\n";
}
=cut
```

　どうも時々うまく変換されない場合がある。☞[ソースフィルタ](../01-chapter1.md#ソースフィルタ)を利用。

## Acme::Wabby

**0.13** ([POZNICK](https://metacpan.org/author/POZNICK))

> *テキストからランダムなセンテンスを生成*

　与えたテキストから、半ランダムなセンテンスを生成する。

## Acme::Want5000trillion

**0.03** ([ANATOFUZ](https://metacpan.org/author/ANATOFUZ))

> *5000兆円欲しい！*

　表題の通り。「5000兆円欲しい」[^1]という文字列が出力される。日本語以外にも、英語、タイ語、中国語、イタリア語に対応。さらにascii artにも対応していて最高！　ascii artは実物をお見せしたいのはやまやまだが、サイズが大きすぎてあきらめた。

``` perl
use Acme::Want5000trillion;
my $want = Acme::Want5000trillion->new;
say $want->say();     # 5000兆円欲しい!
say $want->say('en'); # I want 5000 trillion yen!
say $want->say('aa'); # ascii art
```

## Acme::Warn::LOLCAT

**0.02** ([AQUILINA](https://metacpan.org/author/AQUILINA))

> *Acme::LOLCATを使ったwarn*

　warnを上書きしてLOLCATに変換。Perl 5.14.2以降に対応。

☞[Acme::LOLCAT](L.md#acmelolcat)

## Acme::Waterkip

**0.001** ([WATERKIP](https://metacpan.org/author/WATERKIP))

> *作者専用Acmeモジュール*

　作者以外は使うべきではないと書かれている。何もしないモジュール。習作というわけでもなさそう。

## Acme::Web::PodDisplay

**0.91** ([BBYRD](https://metacpan.org/author/BBYRD))

> *Web上でPODがどう表示されるか*

　CPANに関連するwebサイトでPODがどのように表示されるかをテストするためのモジュール。これ自体は何もしないが、podに様々な書式が利用がされているのでMetaCPANでドキュメントを閲覧したときにどのように表示されているかが一目瞭然となる

## Acme::Web20::Validator

**0.01** ([NAOYA](https://metacpan.org/author/NAOYA))

> *サイトがWeb 2.0に相応しいかチェックする*

　そういう時代に作られたモジュールである[^2]。

``` perl
my $v = Acme::Web20::Validator->new;
$v->set_all_rules;
$v->validate('http://www.donzoko.net/');
print $v->validation_report;

.------------------------------------------+--------.
 | Rule                                     | Result |
 |=-----------------------------------------+-------=|
 | Served by lighttpd?                      | No     |
 | Attempts to be XHTML Strict?             | No     |
 | Has auto-discoverable Trackback URI?     | No     |
 | Using Cascading Style Sheet?             | Yes!   |
 | Refers to del.icio.us?                   | No     |
 | Appears to be built using Catalyst?      | No     |
 | Appears to be built using Ruby on Rails? | No     |
 | Has prototype.js?                        | No     |
 | Actually mentions Web 2.0?               | No     |
 | Burning the feed by FeedBurner?          | No     |
 | Syndicate with RSS or Atom feeds?        | Yes!   |
 '------------------------------------------+--------'
```

　Module::Pluggableを使ってルールを追加していける。

## Acme::What

**0.005** ([TOBYINK](https://metacpan.org/author/TOBYINK))

> *whatを導入*

　what構文を導入する。ユーザーが定義したサブルーチンWHATを呼び出す。whatの後ろに続く一行は一続きの文字列として渡される。

``` perl
use Acme::What;
sub WHAT { warn @_ }

what is happening?
```

　非常にどうでもいいことだが、このモジュールのドキュメントにはWHAT?　WHY?　HOW?　WHITHER?　WHO?　MAY I?　REALLY?のセクションがある。

## Acme::Win32::PEPM

**0.02** ([BULKDD](https://metacpan.org/author/BULKDD))

> *DLLとPMの統合*

　XSモジュール（Windowsの.dll）と.pmを一つの.pmにまとめるジョークモジュール。まとめられた.pmは一見すると普通のテキストファイルに見えるが、バイナリ（.dll）を含んでおり、このモジュールをuseすると自分自身をXSモジュールとしてロードする。

``` perl
# Makefile.PL内で
use ExtUtils::MakeMaker;
use Win32::PEPM::Build;
my %hash = (
    ...
    NAME             => 'Win32::PEPM::Test',
    PREREQ_PM => {
        'Win32::PEPM' => 0,
    },
    ...
);

Win32::PEPM::Build::WMHash(\%hash);
WriteMakefile(%hash);
```

↓出力ファイル（バイナリだけど大部分テキストして読める）

``` perl
package Win32::PEPM::Test;
... #
use Win32::PEPM;
Win32::PEPM::load(__FILE__, $VERSION);
```

## Acme::Working::Out::Dependencies::From::META::files::Will::Be::Wrong::At::Some::Point::Like::This::Module::For::Instance

**9.99** ([BINGOS](https://metacpan.org/author/BINGOS))

> *ヘビーで長すぎる*

　「例えばこのモジュールのようにある場合にはMETAファイルで依存モジュールを把握しようとすると間違いうる」という名のモジュールである。やりたいことがそのままディストリ名になったとはいえ、長すぎる。

　このモジュールはインストールの際にMETA.ymlやMETA.jsonで依存関係を把握する場合の問題点を指摘している。具体的には付属のMETA.jsonには依存関係を設定されておらず、Makefile.PLを実行すると、たくさんあるモジュールからランダムに10個を依存モジュールとして設定する仕掛け。

　このディストリはインデックス化されていない。名前が長すぎたためか？

---

[← V](V.md) | [凡例・索引](../02-chapter2.md) | [X →](X.md)


[^1]: https://www.pixiv.net/member_illust.php?mode=medium&illust_id=62495210

[^2]: 対抗して、Acme::CGI::Web2'Oというのをつくったサイトがあるが、それはまた別の話。http://www.donzoko.net/cgi-bin/tdiary/20051114.html#p01
