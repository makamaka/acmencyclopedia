# ２章　Acme大全：X

[← W](W.md) | [凡例・索引](../02-chapter2.md) | [Y →](Y.md)

## Acme::XKCD::DebianRandom

**2.00** ([CAVAC](https://metacpan.org/author/CAVAC))

> *ランダムな値を返す*

　公正にサイコロを振ったランダムな値を返すgetRandomNumberを提供する。

その元となるコードはhttp://xkcd.com/221/[^1]にある下記コードである。

``` perl
int getRandomNumber ()
{
    return 4; // 公正にダイスを振って選ばれたので
              // ランダムなこと間違いなし
}
```

である。Acme::XKCD::DebianRandomのソースコードでは

``` perl
our $randomNumber = 4;
sub getRandomNumber {
	return $randomNumber;
}
```

となっており、\$Acme::XKCD::DebianRandom::randomNumberで公正にサイコロを振ったを値で上書きできる。意外とストレステストもしっかりついている。

## Acme::XSS

**0.03** ([TOKUHIROM](https://metacpan.org/author/TOKUHIROM))

> *XSS脆弱性のチェック*

　CPAN関連ツールやサイトのクロスサイトスクリプティング（XSS）脆弱性をテストする。

　以前はsearch.cpan.orgでこのモジュールのドキュメントを観てみると

<img src="../media/image8.jpeg" width="438" height="299" alt="xss" />

“all your codes are belongs to us” されていた[^2]（この不具合はその後修正された）。これはPODのbegin構文を利用している。

> =begin html
>
> \<script\>alert("all your codes are belongs to us");\</script\>
>
> =end html

## Acme::Xyzzy

**0.001** ([WOODRUFFW](https://metacpan.org/author/WOODRUFFW))

> *Nothing happens.*

　"Nothing happens."と出力するxyzzyを提供する。Xyzzyといえばエディタを思い出すが、最初期のアドベンチャーゲーム・コンピューターゲーム「Colossal Cave Adventure」における魔法の言葉である。ある種のOSやデータベースでは"Nothing happens."を返すxyzzy関数が存在していた。Windows付属のゲーム、マインスイーパーの古いバージョンではチートコマンドとして使用されていた。

---

[← W](W.md) | [凡例・索引](../02-chapter2.md) | [Y →](Y.md)


[^1]: 「『xkcd』（エックスケーシーディー）は、ランダル・マンローによるウェブコミックのウェブサイトである。2005年9月に開設。現在は週3回更新されている。多くのキャラクターが棒人間で書かれているのが特徴。」http://ja.wikipedia.org/wiki/Xkcdより

[^2]: http://ja.wikipedia.org/wiki/All_your_base_are_belong_to_us
