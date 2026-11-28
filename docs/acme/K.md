# ２章　Acme大全：K

[← J](J.md) | [凡例・索引](../02-chapter2.md) | [L →](L.md)

## Acme::KemonoFriends::Color

**0.01** ([YUKINEA](https://metacpan.org/author/YUKINEA))

> *けものフレンズ風*

　このモジュールをuseすると、『けものフレンズ』[^1]のタイトルっぽい色使いで引数を出力してくれる printk がインポートされる。

``` perl
> perl -MAcme::KemonoFriends::Color\
 -E'use utf8; printk "Acme大全2019をよろしくね！\n"'
Acme大全2019をよろしくね！
```

<img src="../media/image3.png" width="314" height="28" />本書がカラーでないのが残念だ！　……と言いたいところだが、2019年版から電子版のみ（のはず）なので、下にカラー画像を付けておこう。

## Acme::Kensiro

**0.16** ([TOKUHIROM](https://metacpan.org/author/TOKUHIROM))

> *世紀末救世主モジュール*

　10進数をケンシロウ進数に変換する。ケンシロウ進数とは2進数の1を「あ」、0を「た」に置き換えたものである[^2]。

``` perl
kensiro(0); # => た
kensiro(1); # => あ
kensiro(2); # => あた
kensiro(5); # => あたあ
kensiro(8); # => あたたた
kensiro(128); # => あたたたたたたた
```

　当初正しく動作するのは255（8bit）までであったが、2014年のバージョン0.15から32bitに対応した！

``` perl
$ perl -MAcme::Kensiro -E'say kensiro(10000000)'
あたたああたたたあたたあたああたあたたたたたたた
```

## Acme::Keyakizaka46

**v0.0.1** ([OKAWARI](https://metacpan.org/author/OKAWARI))

> *欅坂46、けやき坂46について*

　日本の女性アイドルグループ、欅坂46及びけやき坂46（2019年2月以降、日向坂46に改名したが、このモジュールは2018年作成のため考慮されていない）のデータを得られる。

``` perl
use Acme::Keyakizaka46;
my $keyakizaka = Acme::Keyakizaka46->new;
my @k_members  = $keyakizaka->team_members(‘kanji’);
my @h_members  = $keyakizaka->team_members(‘hiragana’);
my ($hirate) = $keyakizaka->select('center');
print $hirate->name_ja;
```

　注意点だが、日本語情報が「文字」ではなく単なるbyte文字列のため、近代的なPerlプログラミングの作法に則る場合はdecodeする必要がある。

☞[Acme::MorningMusume](M.md#acmemorningmusume)　☞[UTF8フラグ](../01-chapter1.md#utf8フラグ)

## Acme::KeyboardMarathon

**1.25** ([BENNIE](https://metacpan.org/author/BENNIE))

> *運指の距離*

　与えられたテキストを打つのに指がどれくらい移動するかを計算してくれる。超便利！！！！

``` perl
my $akm = new Acme::KeyboardMarathon;
my $distance_in_cm = $akm->distance($text);
```

ただ、下記のような制約がある。

> ・直線距離で計算。実際の指の移動ずれるが、そこはAcmeモジュールだから。
>
> ・QWERTY配列であることが前提。Dvorak配列は知らん。
>
> ・キーの間に隙間がない前提。スタイリッシュなMacキーボードを使ってると
>
> 考えている以上に多くの仕事をすることに。しかしokだ。
>
> ・標準的なホームポジションで使ってる前提。Mavis Beacon（タッチ
>
> タイピングの講師）が教えるように。
>
> ・キーを押すたびにホームポジションに戻ると仮定。
>
> ・タイプミスしない前提。
>
> ・コピペしない前提。特にGoogleから！
>
> ・Cpas Lockなどという言葉は聞いたことがありません。
>
> 大文字を打つときは常にShiftキーを押します！！！

## Acme::Kiyoshi::Array

**0.02** ([MASAKYST](https://metacpan.org/author/MASAKYST))

> *ズンドコキヨシ*

　pushの仕様を変更して、配列に「ズン」「ズン」「ズン」「ズン」「ドコ」の順に文字列が並んだら「キ・ヨ・シ！」という文字列を追加する。

``` perl
use Acme::Kiyoshi::Array;
use utf8;
use Encode;
my @zundoko;
push @zundoko, "ズン", "ズン", "ズン", "ズン";
push @zundoko, "ドコ";
print join(' ', map { encode_utf8 $_ } @zundoko);
# ズン ズン ズン ズン ドコ キ・ヨ・シ！
```

　2016年の春にある人がJavaの講義の課題で作成して話題になったものであり、他にも様々な言語実装がある[^3]。

## Acme::KMX::Test

**0.013** ([KMX](https://metacpan.org/author/KMX))

> *テストモジュール？*

　sub demo0 { warn "0" };が書かれているだけである。

同梱のファイルをみるにMakefile.PL関連の実験モジュールのようだ。

## Acme::KnowledgeWisdom

**0.01** ([JKUTEJ](https://metacpan.org/author/JKUTEJ))

> *知識と知恵を得られる……*

　知識と知恵を得るgetメソッドと、質問を尋ねるaskメソッドを呼べるオブジェクトを生成できる。オブジェクトは状態in_questions（デフォルトで真）とhas_already（デフォルトで偽）を持つ。

　getはin_questionsが真であるなら内部でaskを呼び出す。askはhas_alreadyが真でなければ内部で新たにAcme::KnowledgeWisdom-\>new-\>getする。

``` perl
use Acme::KnowledgeWisdom;
my $kw = Acme::KnowledgeWisdom->new();
print $kw->get; # 再帰しすぎ
```

　……かくして永遠にaskとgetを繰り返し……再帰しすぎてエラーとなる。しからば初期値でhas_already を真にしてaskすれば答えを得られる！

``` perl
$kw = Acme::KnowledgeWisdom->new(has_already => 1);
print $kw->ask;
```

　そして案の定、答えは42であった。☞[42](../01-chapter1.md#42)

---

[← J](J.md) | [凡例・索引](../02-chapter2.md) | [L →](L.md)


[^1]: 日本のアニメーション

[^2]: http://www.asahi-net.or.jp/~rc4t-ishr/kensiro.html　元ネタはアニメ『北斗の拳』

[^3]: https://qiita.com/shunsugai@github/items/971a15461de29563bf90
