# ２章　Acme大全：Y

[← X](X.md) | [凡例・索引](../02-chapter2.md) | [Z →](Z.md)

## Acme::YAPC::Asia::2012::LTthon::Hakushu

**0.03** ([GFUJI](https://metacpan.org/author/GFUJI))

> *LTソンで拍手！　ついでにYAPCで僕と握メ！*

　2012年のYAPC::Asiaにおいて、Hachoji.pm有志の主催でLTソン[^1]というイベントが行われた。これは期間中ぶっ通しでLTを続ける（LT + マラソン）というものであった。登壇者のLTが良かったタイミングでweb上から拍手ボタンを押すと会場に拍手が鳴り、その総計でベストトーカーを選ぶこととした。

　直ちにある人物によってコマンドラインから拍手ボタンを叩けるモジュールがCPANにアップされた。

``` perl
 $ perl -MAcme::YAPC::Asia::2012::LTthon::Hakushu -e"hakus()"
 # 会場に拍手が鳴り響く
```

## Acme::YAPC::Okinawa::Bus

**0.02** ([ANATOFUZ](https://metacpan.org/author/ANATOFUZ))

> *YAPC::Okinawa行きのバス*

　YAPC::Okinawa 2018 ONNASONの会場へ向かうバスの場所と時刻を返す関数を提供する。XSモジュール。

``` perl
$ perl -MAcme::YAPC::Okinawa::Bus -E"say Acme::YAPC::Okinawa::Bus::time"
朝7時45分
$ perl -MAcme::YAPC::Okinawa::Bus -E"say Acme::YAPC::Okinawa::Bus::place"
県庁前
```

## Acme::YBFOD

**0.11** ([INGY](https://metacpan.org/author/INGY))

> *Acme::Buffyをrequireしている最初のモジュール*

　このモジュールの重要な点はAcme::Buffyをrequireする最初のモジュールであることと、恐らくロンドンのパブのワイヤレスネットワークからCPANにアップされたモジュールであること、だそうな。モジュール本体のパッケージ名はYourBrainForOnceDudeであるためインデックス化されていない。useすると

``` perl
use YourBrainForOnceDude;

I was beginning to wonder if you'd ever use YourBrainForOnceDude.
AllYourBrainForOnceDudeAreBelongToUs
Are you using YourBrainForOnceDude?
Just because you used YourBrainForOnceDude doesn't mean you can write Perl.
If you're not even willing to use YourBrainForOnceDude, please switch to Python.
So you're finally using YourBrainForOnceDude.
ALL YOUR BRAIN ARE BELONG TO ACME
Wow. You've just used YourBrainForOnceDude. How did it feel?
Thank you for using YourBrainForOnceDude.
...
```

など25種類のメッセージの中からどれかが表示される。なお、ソース内でAcme::Buffy::unslayを呼び出しているが、現バージョンのAcme::Buffyでは_unslayとなっているため、動作させるには修正の必要がある。☞[Acme::Buffy](B.md#acmebuffy)

## Acme::Yoda

**0.02** ([GREP](https://metacpan.org/author/GREP))

> *ヨーダ風に変換*

　与えたテキストをヨーダ[^2]風に変換する。

## Acme::Your

**0.01** ([RCLAMP](https://metacpan.org/author/RCLAMP))

> *your宣言を可能にする*

　my, ourに続き、新たな変数宣言yourを導入。yourで変数を宣言するとuseで指定したパッケージ名内にその変数が生成される。ソースフィルタで実現。

``` perl
use Acme::Your "Foo";
your $foo = "bar"; # = Foo::foo
```

---

[← X](X.md) | [凡例・索引](../02-chapter2.md) | [Z →](Z.md)


[^1]: http://ltthon-yapc2012.hachiojipm.org/

[^2]: 『スターウォーズ』シリーズの登場人物。また、「ヨーダ語概論」参照。http://www.yoda-speak.org/yodish.html（リンク切れ）http://eigodestarwars.web.fc2.com/yodish.html（邦訳）
