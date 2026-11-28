# ２章　Acme大全：N

[← M](M.md) | [凡例・索引](../02-chapter2.md) | [O →](O.md)

## Acme::NabeAtzz

**0.01** ([YAPPO](https://metacpan.org/author/YAPPO))

> *世界のナベアツ*

　日本のお笑い芸人ナベアツのように、opcodeの数値が3の倍数のときだけアホになる[^1]。

``` perl
use Acme::NabeAtzz;
print "Hello World.\n";
```

　　↓

``` perl
AHO: 0    # [null]
AHO: 177  # [enter]
AHO: 174  # [nextstate]
AHO: 3    # [pushmark]
Hello World.
```

## Acme::Nada

**0.01** ([JV](https://metacpan.org/author/JV))

> *Does nothing for everybody*

　人々の生活に影響を与えない非常に軽い（1byte）ソフトウェア。ドキュメント無し。ソースコードにpackage宣言なし。ただ1とだけ書かれている。そのためインデックス化されていない。NadaについてはREADMEにて下記参照とのこと。

> http://www.bernardbelanger.com/computing/NaDa/index.html

## Acme::NAHCNUJ::Utils

**0.01** ([NAHCNUJ](https://metacpan.org/author/NAHCNUJ))

> *習作モジュール*

　引数に渡した数値の合計を返す関数sum()を提供。"Intermediate Perl" の21章の課題から。　☞[習作モジュールとしてのAcme](../01-chapter1.md#習作としてのacmeモジュール)

## Acme::NameGen

**0.010100** ([MZIESCHA](https://metacpan.org/author/MZIESCHA))

> *名前生成*

　感情に関する名前を生成する。SINPOSYS通りに動作してないっぽい。

## Acme::NamespaceRoulette

**4.56** ([JMATES](https://metacpan.org/author/JMATES))

> *名前空間ルーレット*

　タイプミスなどで存在しない関数を呼び出してしまったとき、main空間に存在する他の関数を呼び出してくれる。AUTOLOAD（とSymbolのqualify）を利用。

``` perl
use Acme::NamespaceRoulette;
hello(); # foo, bar, bazのいずれかが呼ばれる
sub foo {
    print "foo\n";
}
sub bar {
    print "bar\n";
}
sub baz {
    print "baz\n";
}
```

　Changesが役に立たない！

## Acme::Net::OdiousPlan

**0.001** ([JESSE](https://metacpan.org/author/JESSE))

> *どこかでみたことある大風呂敷*

　newするとweb 2.0時代の新事業プランを返す。プランはodio.us[^2]から取得する[^3]。早速実行して大金持ちになってください。

## Acme::NewMath

**0.01** ([STEVIEO](https://metacpan.org/author/STEVIEO))

> *2+2=5*

　上の説明につきる。2+2を5にするモジュール[^4]。あくまで2+2のみ。ゆくゆくは、0による除算や、低温核融合、停止性問題、おんにゃの子にモテモテになる秘密などの解決にまで発展するとのこと。

　実はディレクトリ、ファイル名が小文字のため、2010年までインデックス化されていなかった（Windowsでしかテストが通らないであろう）。2011年以降はインデックス化された。

## Acme::No

**0.03** ([GEOFF](https://metacpan.org/author/GEOFF))

> *正しいNo*

　Perlではモジュールをuseする際、引数に数値を渡すと、そのモジュールのバージョンが指定の値未満のときcroakする。

``` perl
use CGI 3.5;    # VERSIONが3.5以上ないとuseできない
```

　また、Perlにはuseの反対の動作をするnoがある。そこで

``` perl
no CGI 3.5;    # VERSIONが3.5以上あるとuseできな……？
```

　直感的には、モジュールのバージョンが指定した値以上ならcroakするように思える。しかし実際は何も起こらない。なぜならnoは、useでimportされたシンボルを削除するためのものだから。

　これを直感通りの動作にするのがAcme::No。ソースフィルタ使用。

## Acme::Nogizaka46

**0.3** ([TWOGMON](https://metacpan.org/author/TWOGMON))

> *乃木坂46について*

　日本の女性アイドルグループ、乃木坂46のデータを得られる。

``` perl
use Acme::Nogizaka46;
my $nogizaka = Acme::Nogizaka46->new;
my @members  = $nogizaka->members;
```

　注意点だが、日本語情報が「文字」ではなく単なるbyte文字列のため、近代的なPerlプログラミングの作法に則る場合はdecodeする必要がある。

☞[Acme::MorningMusume](M.md#acmemorningmusume)　☞[UTF8フラグ](../01-chapter1.md#utf8フラグ)

　なお、ドキュメントではメンバークラスにemoticonというメソッドがあるが、実際には実装されていない。

## Acme::Nooo

**0.02** ([SEANO](https://metacpan.org/author/SEANO))

> *脱オブジェクト指向*

　OOプログラミングが嫌いな人向け。

``` perl
use MyClass;
my $obj = MyClass->new;
$obj->hello( ‘World’ );
```

　　↓

``` perl
use Acme::Nooo 'MyClass';
hello(‘World’);
```

## Acme::NoTalentAssClown

**0.01** ([NEBULOUS](https://metacpan.org/author/NEBULOUS))

> *ボルトン*

　ボルトン[^5]の歌詞を取ってくる。歌詞の取得にはLyrics::Fetcherを使っている。モジュール名のno-talent ass clownは、あるインタビューでの彼の言葉だと思う。

## Acme::Note

**0.8** ([FERREIRA](https://metacpan.org/author/FERREIRA))

> *警告してくれる*

　useするとプログラムの最初に“Don't be stupid.”と警告を表示してくれる。

``` perl
perl  -MAcme::Note  test.pl
```

　下記のようにするとさらに赤文字で警告してくれる。

``` perl
perl  -MAcme::Note=:color  test.pl
```

　カラーでお見せできないのが残念（執筆当時は紙媒体のみだった）。

## Acme::Nothing

**0.03** ([JJORE](https://metacpan.org/author/JJORE))

> *何もおきませんよ？*

　useしてもモジュールをインストールできなくする。具体的には@INCにサブルーチンを入れて、どんなモジュールをuseしてもインストールしたことにしてしまう。詳しい原理については☞[Acme::Anything](A.md#acmeanything)参照。

``` perl
use Acme::Nothing;
use CGI;                # ロードされない
use Acme::Taizen::2011; # 存在しなくても無問題

CGI->new; # これはエラーになる
```

　さらに念を入れて、Internals::SvREADONLYを使って@INCを修復できないようにしている。

``` perl
unshift @INC, "./lib"; # エラーになる
```

## Acme::Numbers

**1.2** ([SIMONW](https://metacpan.org/author/SIMONW))

> *数字*

　下記の例を参照。

``` perl
use Acme::Numbers;
print one;                     # 1
print two.hundred;             # 200
print one.million;             # 1000000
print three.point.one.four;    # 3.14
```

　Lingua::EN::Words2Numsを利用している。以前からある同等のモジュールに☞[Acme::NumericMethod](#acmenumericmethod)。

## Acme::NumericMethod

**0.05** ([BEDOSHI](https://metacpan.org/author/BEDOSHI))

> *数字*

　前項のAcme::Numbersとほぼ同じ。Lingua::EN::Words2Numsを利用している。こちらの方が古い。☞[Acme::Numbers](#acmenumbers)

## Acme::Nyaa

**0.000007** ([AKXLIX](https://metacpan.org/author/AKXLIX))

> *ニャーニャー*

　語尾にニャーをつける。多言語対応だが現在のところ日本語のみ対応している。

正規表現でがっつり書き換えているが、なんか「モーニング娘。」などは語尾がニャーにならないようにしてあったりする。

``` perl
use Acme::Nyaa;
my $neko = Acme::Nyaa->new( 'language' => 'ja' );
print $neko->cat('猫がかわいい。'); #
# => 猫がかわいいニャー。
```

nekoメソッドは神をネコに書き換える。

``` perl
print $neko->neko( \do{'神と和解せよ'} );
# => ネコと和解せよ
```

---

[← M](M.md) | [凡例・索引](../02-chapter2.md) | [O →](O.md)


[^1]: ナベアツの持ちネタ。「3の倍数と3が付く数字のときだけアホになります」。

[^2]: http://odio.us/plan/

[^3]: 適当な単語を組み合わせている。ソースも公開されている。

[^4]: Radioheadの2+2=5からか？

    　　http://www.amazon.co.jp/2-5-Radiohead/dp/B0000EWO82

    　次も参照。http://en.wikipedia.org/wiki/New_Math

[^5]: Michael Bolton。アメリカのハードロック歌手。
