# ２章　Acme大全：others

[← Z](Z.md) | [凡例・索引](../02-chapter2.md)

## Alt::Acme::Math::XS::CPP

**0.000005** ([INGY](https://metacpan.org/author/INGY))

> *もう一つのAcme::Math::XS（Inline::CPPで）*

　☞[Acme::Math::XS](M.md#acmemathxs) を参照

## Alt::Acme::Math::XS::DistZilla

**0.000005** ([INGY](https://metacpan.org/author/INGY))

> *もう一つのAcme::Math::XS（DistZillaで）*

　☞[インデックス化されない](../01-chapter1.md#インデックス化されない)　☞[Acme::Math::XS](M.md#acmemathxs) を参照

## Alt::Acme::Math::XS::EUMM

**0.000016** ([INGY](https://metacpan.org/author/INGY))

> *もう一つのAcme::Math::XS（Inline::Cで）*

　☞[Acme::Math::XS](M.md#acmemathxs) を参照

## Alt::Acme::Math::XS::ModuleBuild

**undef** ([INGY](https://metacpan.org/author/INGY))

> *もう一つのAcme::Math::XS（Module::Buildで）*

　☞[Acme::Math::XS](M.md#acmemathxs) を参照

## Alt::Acme::Math::XS::ModuleInstall

**0.000006** ([INGY](https://metacpan.org/author/INGY))

> *もう一つのAcme::Math::XS（Module::Installで）*

　☞[Acme::Math::XS](M.md#acmemathxs) を参照

## Alt::Acme::Math::XS::ZillaDist

**0.000005** ([INGY](https://metacpan.org/author/INGY))

> *もう一つのAcme::Math::XS（Zilla::Distで）*

　☞[Acme::Math::XS](M.md#acmemathxs) を参照

## Amce::CNA

**0.066** ([RJBS](https://metacpan.org/author/RJBS))

> *かなりてときうでも　ほいしメッソドをみけつてくるれよ*

　この章は”Acme”という名前をふむくモジーュルを網羅しいてる。それなにのなぜAcmeでなくAmceモジュールをとりげあていのるか。だっほてら、一瞬Acmeって読んでだでしょう？　だから、これはっれきしとたAcmeモジュール、名前もまごうかたなきAcme::CANモュジールと考えたしいだである[^1]。

``` perl
package Acme::Taizen;
use Amce::CNA;

sub hello_world { return 'Hello World!'; }
#---------
use 5.014;
use Acme::Taizen;
say Acme::Taizen->heoll_wolrd; # ちゃんとhello_worldする
```

　ちょっと順番を入れ替えてもちゃんとメソッドを見つけてれくる。あと、このモジュールのドキメュントやChangesもよく見ると……

## App::Acmeman

**3.08** ([SGRAY](https://metacpan.org/author/SGRAY))

> *Acmeモジュールではないので掲載するか迷った*

　最初に断っておくと、このモジュールはAcmeモジュールではない。Webサーバと認証局との間の相互作用を自動化するための ACME(Automatic Certificate Management Environment)プロトコル[^2]を扱うツール（manages ACME certificates）

である。

　本来、本書で取り上げるものではないのだが、ディストリビューション名にAcmeが含まれてるので掲載した！　色々すまない。

## App::AcmeCpanauthors

**0.003** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *Acme::CPANAuthorsのデータを取得*

　Acme::CPANAuthorsのデータを取得するためのacme-cpanauthorsが同梱されている。　☞[Acme::CPANAuthors](C.md#acmecpanauthors)

## App::AcmeCpanlists

**0.09** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *Acme::CPANListsのデータを取得*

　Acme::CPANListsのデータを取得するためのacme-cpanlistsが同梱されている。このディストリビューションを入れるのに123個も依存ディストリがインストールされた。勘弁してほしい……　☞[Acme](../01-chapter1.md#acme)::CPANLists

## App::CreateAcmeCPANModulesImportCPANRatingsModules

**0.001** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *Acme::CPANModules::Import::CPANRatings::User::\*の生成*

　Acme::CPANModules::Import::CPANRatings::User::\*の雛形を作る。

☞[Acme::CPANModules](C.md#acmecpanmodules)

## App::CreateAcmeCPANModulesImportModules

**0.001** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *Acme::CPANModules::Import::\*の生成*

　Acme::CPANModules::Import::\*の雛形を作る。

☞[Acme::CPANModules](C.md#acmecpanmodules)

## Bencher::Scenario::AcmePERLANCARTestPerformance

**0.05** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *Acme::PERLANCAR::Test::Performanceのベンチマーク*

　Acme::PERLANCAR::Test::Performanceのベンチマークをとる。

　☞[Acme](../01-chapter1.md#acme)::PERLANCAR::Test::Performance

## Calendar::Japanese::Acme::Syukujitsu

**0.01** ([MUTO](https://metacpan.org/author/MUTO))

> *syukujitsu.csv*

　日本の内閣府が提供している syukujitsu.csv

(http://www8.cao.go.jp/chosei/shukujitsu/syukujitsu.csv) から祝日のデータを取得するモジュール。 同等のモジュール Calendar::Japanese::Holiday（こちらはデータがハードコーディングされている）と同じような関数 get_syukujitsus と is_syukujitsu を提供する。

　なおsyukujitsu.csvが公開された当初、shuとsyuが入り混じったurlやあまりにひどいデータ形式（1行1データになっていない）が話題になったが、その後まともなフォーマットに修正されている。

## Catalyst::Plugin::Acme::LOLCAT

**0.03** ([ASHLEY](https://metacpan.org/author/ASHLEY))

> *Acme::LOLCATのCatalyst::Plugin*

　☞[Acme::LOLCAT](L.md#acmelolcat)。Catalyst::Plugin系は非推奨となっている。

## Complete::Acme::MetaSyntactic

**0.002** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *Acme::MetaSyntacticの情報収集*

　Acme::MetaSyntacticの情報を収集するcomplete_meta_categories,

complete_meta_themes, complete_meta_themes_and_categories を提供する。知りたいテーマや名前を入れると情報が返ってくる。　☞[Acme::MetaSyntactic](M.md#acmemetasyntactic)

## Dist::Zilla::Plugin::Acme::CPANModules

**0.003** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *Acme::CPANModulesのためのDist::Zillaプラグイン*

　Acme::CPANModules::\* ディストリビューションをビルドするときに使うDist::Zillaプラグイン。　☞[Acme::CPANModules](C.md#acmecpanmodules)　☞[Dist::Zilla](../01-chapter1.md#distzilla)

## Dist::Zilla::Plugin::Acme::CPANModules::Blacklist

**0.001** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *ブラックリストを指定するためのDist::Zillaプラグイン*

　Acme::CPANModulesを利用してモジュール名や作者名をブラックリストに指定できるDist::Zillaプラグイン。指定されたモジュールが依存関係モジュールに含まれているとインストールが失敗する。

## Dist::Zilla::Plugin::Acme::MetaSyntactic

**0.001** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *Acme::MetaSyntactic用Dist::Zillaプラグイン*

　Acme::MetaSyntactic用のモジュールをつくるためのDist::Zillaプラグイン。

　　☞[Acme::MetaSyntactic](M.md#acmemetasyntactic)　☞[Dist::Zilla](../01-chapter1.md#distzilla)

## Catalyst::Plugin::Acme::Scramble

**0.03** ([ASHLEY](https://metacpan.org/author/ASHLEY))

> *単語をぐちゃぐちゃにするCatalyst::Plugin*

　Catalyst::Plugin系は非推奨となっている。

## E::Mail::Acme

**1555** ([RJBS](https://metacpan.org/author/RJBS))

> *簡単email操作*

　簡単にemail操作ができるらしい。

``` perl
my $email = E'Mail::Acme;
$email->{From} = 'from@example.com';
$email->{To} = ;to@example.com
$email->{Subject} = 'Hello Email';
push @$email, 'マルチパートメッセージ';
$email->('sendmail');
```

## Plack::Middleware::Acme::AAHTTPHeader

**0.01** ([BAYASHI](https://metacpan.org/author/BAYASHI))

> *HTTPヘッダにascii artを加える*

　"X-" ヘッダを利用してascii art を返すPlack::Middlewareである。

``` perl
use Plack::Builder;
builder {
  enable 'Acme::AAHTTPHeader, key => 'foo', aa => '..(略)';
  return [200,['Content-Type' => 'text/plain'], ['OK']]
};
```

↓

``` perl
HTTP/1.0 200 OK
Date: Sat, 25 Dec 2022 00:00:00 GMT
Server: HTTP::Server::PSGI
x-foo001: ......
x-foo002: .....
```

key 省略時はデフォルトで happy に、そして aa を省略した時のデフォルトとして 花火のascii art が出力される。

## Plack::Middleware::Acme::PHPE9568F34::D428::11d2::A769::00AA001ACF42

**3.141000** ([FREW](https://metacpan.org/author/FREW))

> *PHPのすごい機能をPerlにも！　しかし本家は……*

※この紹介文の最後に大事なお知らせがあります（2015年）

　プログラミング言語PHPには驚くべき機能がある。それは、クエリに?=PHPE9568F34-D428-11d2-A769-00AA001ACF42をつけると、PHPのロゴが表示されるというものだ[^3]。イースターエッグというやつだ。

　この素晴らしいPHPの機能をPlack::Middlewareで簡単に実現できる。

``` perl
use Plack::Builder;

my $app = sub {
    return  [ 200,
        ['Content-Type' => 'text/plain'], ['OK']
    ];
};

builder {
    enable 'Acme::PHPE9568F34::D428::11d2::A769::00AA001ACF42';
    $app;
}
```

早速アクセスしてみよう。

http://locahost:5000/?=PHPE9568F34-D428-11d2-A769-00AA001ACF42

<img src="../media/image10.png" width="60" height="33" alt="php_logo" />

（PHP ロゴ: Colin Viebrock 作、[CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)。出典: [php.net](https://www.php.net/download-logos.php)）

他にも

http://locahost:5000/?=PHPE9568F35-D428-11d2-A769-00AA001ACF42

（「Powered By Zend Engine 2」のロゴが表示される）

http://locahost:5000/?=PHPE9568F36-D428-11d2-A769-00AA001ACF42

（手描き風の PHP ロゴが表示される）

　恐るべしPHP……　なお、このディストリはインデックス化されていない。

【ここで皆さんに悲しいお知らせ】

　　　　　PHP 5.5.0からこのイースターエッグは廃止されました。

## Plack::Middleware::Acme::YadaYada

**0.01** ([RHOELZ](https://metacpan.org/author/RHOELZ))

> *未実装ならステータスコード501を返す*

　yada yada演算子によってdieすると自動的にステータスコード501と"Not Implemented"というメッセージを返してくれるPlack::Middlewareである。

``` perl
use Plack::Builder;

my $app = sub {
    my ( $env ) = @_;
    if ( $env->{'REQUEST_METHOD'} eq 'GET' ) {
        return [ 200,
            ['Content-Type' => 'text/plain'], ['OK']
        ];
    }
    else {
        ...
    }
};
builder {
  enable 'Acme::YadaYada';
  $app;
};
```

　上記の例では、POSTメソッドでのアクセスが未実装（...演算子がある）ので、501を返す。

## Pod::From::Acme::CPANModules

**0.011** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *Acme::CPANModulesからPODのためのリストを抽出*

　☞[Acme::CPANModules](C.md#acmecpanmodules)☞[POD](../01-chapter1.md#pod)

## Pod::Weaver::Plugin::Acme::CPANModules

**0.012** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *Acme::CPANModules::\* をビルドするときに使うプラグイン*

　　☞[Acme](../01-chapter1.md#acme)::CPANLists　☞[Pod::From::Acme::CPANModules](#podfromacmecpanmodules)

## UNIVERSAL::Acme

**0.01** ([SEANO](https://metacpan.org/author/SEANO))

> *オブジェクトメソッドをUNIVERSAL::で呼び出す*

　\$object-\>\$method( @args )をUNIVERSAL::\$method( \$object, @args )の形式にできる。

``` perl
use strict;
use UNIVERSAL::Acme;
use JSON;

my $json = JSON->new;

print UNIVERSAL::encode( $json , [1,2,3] );
# $json->encode( [1,2,3] );
```

---

[← Z](Z.md) | [凡例・索引](../02-chapter2.md)


[^1]: とはいえ、この項目もアルファベット順通りに配置した。

[^2]: https://ja.wikipedia.org/wiki/Automated_Certificate_Management_Environment

[^3]: 例としてhttp://en.wikipedia.org/w/index.php?=PHPE9568F34-D428-11d2-A769-00AA001ACF42。他にもいくつか隠しロゴがある。詳しくはhttp://phpsadness.com/?page=sad/11を参照。
