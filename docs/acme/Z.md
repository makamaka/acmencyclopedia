# ２章　Acme大全：Z

[← Y](Y.md) | [凡例・索引](../02-chapter2.md) | [others →](others.md)

## Acme::Zalgo

**0.002** ([SPROINGIE](https://metacpan.org/author/SPROINGIE))

> *奴が来る！*

　なんていうか、怖いやつだ。ホラー映画とかゲームで出てくるようなオドロオドロしい文字を簡単につくれる。

Zalgoについてはhttp://creepypasta.wikia.com/wiki/Zalgoやこの単語で画像検索するのが手っ取り早い。

``` perl
use Acme::Zalgo;
binmode STDOUT, ':utf8';
print zalgo("Hello World\n");
```

また、Zalgoが近くにいる場合に発する叫び、"He Comes"「奴が来る」を使えばさらに簡単に出力できる。

``` perl
    print HE COMES "Hello World\n";
```

<img src="../media/image9.png" width="168" height="53" />

　PODのDESCRIPTIONも↑この調子で書かれて読みづらいことこの上ない。

## Acme::ZeroWidth

**0.01** ([VTI](https://metacpan.org/author/VTI))

> *ゼロ幅*

　与えられた文字列をゼロ幅スペース(U+200B)、ゼロ幅非接合子(U+200C)、ゼロ幅接合子(U+200D)に変換する to_zero_width とその逆の from_zero_width を提供する。

## Acme::ZydecoTesting::App1

**0.003** ([TOBYINK](https://metacpan.org/author/TOBYINK))

> *Zydeco用テスト*

　同じ作者が作ったZydecoというオブジェクト指向プログラミングを支援するモジュールのためのテストパッケージ。

---

[← Y](Y.md) | [凡例・索引](../02-chapter2.md) | [others →](others.md)
