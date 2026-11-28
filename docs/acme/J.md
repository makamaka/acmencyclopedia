# ２章　Acme大全：J

[← I](I.md) | [凡例・索引](../02-chapter2.md) | [K →](K.md)

## Acme::JAPH

**0.03** ([CWEST](https://metacpan.org/author/CWEST))

> *useすると"Just another Perl hacker,\n"と表示*

　表題の通り。なお、このモジュールのレビューは賛否両論で割れてる[^1]。

> JAPHは基本的に、USENET署名に収まるよう4行以下のコード（1行あたり80文字以内）で文字列「Just another Perl hacker」を生成するものです。USENET署名はPerlよりもはるかに古いものですが、JAPHは、USENET署名という長年にわたる伝統と Perlの優れた技術という奇妙な組み合わせを生み出しています。（中略）1990年代初頭にRandal Schwartz氏によって広められました（いくつかの情報筋の意見が一致しているところです）。
>
> （「洗練されたPerl: JAPHのすばらしさ」[^2]より）

## Acme::JavaTrace

**0.08** ([SAPER](https://metacpan.org/author/SAPER))

> *Javaみたいにスタックトレースを表示する*

　例外が発生した際にJavaのスタックとレースのような表示をしてくれるAcmeらしからぬ便利モジュール。

``` perl
# acme_javatrace.pl
use strict;
use Acme::JavaTrace;
use Acme::Taizen::JavaTraceSample;

Acme::Taizen::JavaTraceSample::call_acme(0);

##### Acme/Taizen/JavaTraceSample.pm
package Acme::Taizen::JavaTraceSample;
use strict;

sub call_acme {
    _call_acme($_[0]);
}

sub _call_acme {
    die "Oh, false." unless( $_[0] );
    return $_[0];
}
1;

Oh, false.
        at Acme::Taizen::JavaTraceSample::_call_acme(Acme/Taizen/JavaTraceSample.pm:11)
        at Acme::Taizen::JavaTraceSample::call_acme(Acme/Taizen/JavaTraceSample.pm:6)
        at main::(acme_javatrace.pl:5)
```

　\$SIG{'\_\_WARN\_\_'}と\$SIG{'\_\_DIE\_\_'}を上書きして実装されている。冨田氏によればこのモジュールからCarp::AlwaysというAcmeじゃないモジュールがつくられたということである[^3]。

## Acme::JMOLLY::Utils

**0.02** ([JMOLLY](https://metacpan.org/author/JMOLLY))

> *JMOLLYの習作モジュール*

　与えた値の総和を返すsum()を提供する。　☞[習作としてのAcmeモジュール](../01-chapter1.md#習作としてのacmeモジュール)

## Acme::JTM::Experiment

**1.182081** ([JMASLAK](https://metacpan.org/author/JMASLAK))

> *自作モジュールのバグを CPAN Testers を通じて集計*

　この作者の他のモジュールであるNet::Netmaskのバグの原因を CPAN Testers を通じて把握するためのもの。このモジュール自体は何もせず。

## Acme::Jungle::CrawlerExample

**0.01** ([HERNAN](https://metacpan.org/author/HERNAN))

> *Jungleを使ったクロウラーのサンプル*

　クロウラー開発フレームワーク用のCPANモジュールJungleのサンプルモジュールであるらしい。

## Acme::JWT

**0.04** ([CLAIRVY](https://metacpan.org/author/CLAIRVY))

> *JSON Web Tokenツール*

　JSON Web Token (JWT)[^4]用ツール。どのへんがAcmeなのかわからない……

---

[← I](I.md) | [凡例・索引](../02-chapter2.md) | [K →](K.md)


[^1]: http://cpanratings.perl.org/d/Acme-JAPH

[^2]: http://www.ibm.com/developerworks/jp/linux/library/l-japh/

[^3]: http://perl-users.jp/articles/advent-calendar/2010/acme/3

[^4]: http://self-issued.info/docs/draft-ietf-oauth-json-web-token.html
