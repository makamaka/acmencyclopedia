# ２章　Acme大全：I

[← H](H.md) | [凡例・索引](../02-chapter2.md) | [J →](J.md)

## Acme::ICan::tBelieveItCanSort

**0.01** ([SANKO](https://metacpan.org/author/SANKO))

> *本当にソートできるの？*

　驚くほど単純なソートアルゴリズム Algorithm 1 のPerl実装。モジュールのコードをそのまま抜き出すと

``` perl
sub tBelieveItCanSort (@) {
    my @A = @_;
    for my $i ( 0 .. $#A ) {
        for my $j ( 0 .. $#A ) {
            if ( $A[$i] < $A[$j] ) {
                @A[ $i, $j ] = @A[ $j, $i ];
            }
        }
    }
    @A;
}
```

　このアルゴリズムの論文[^1]内で呈示されているものをほぼそのままの形で実装している。論文中に ICan’tBelieveItCanSort(A\[1..n\]) とあるのがこのAcmeモジュールの由来である。

## Acme::ICan::tSpell

**0.04** ([LNATION](https://metacpan.org/author/LNATION))

> *もしかして？*

　Googleのサジェストを使ってタイポを修正する？

``` perl
use Acme::ICan'tSpell;
my $speller = Acme::ICan'tSpell->new();
$speller->spell('thakn yuo');
# thank you;
```

パッケージ名が不思議な感じなのは::を'で代用するアレのため。☞[Acme](../01-chapter1.md#acme)::Don't

## Acme::IEnumerable

**0.6** ([BJOERN](https://metacpan.org/author/BJOERN))

> *IEnumerableチックに*

　.NETのIEnumerable（反復処理をサポートする列挙子）インターフェースっぽいことができるようになる。

``` perl
use Acme::IEnumerable;

my @sorted = Acme::IEnumerable
  ->from_list(qw/3 2 1/)
  ->where(sub { $_ < 3 })
  ->order_by(sub { $_ })
  ->to_perl;
```

## Acme::Ikamusume

**0.08** ([TOMITA](https://metacpan.org/author/TOMITA))

> *イカ娘でゲソ*

　与えられたテキストを「侵略！イカ娘」[^2]の主人公のしゃべり方に変換する。Text::MeCabを利用している。バージョン0.08でText::MeCabistというモジュールが使われるようになった。これは同じ作者によるモジュールで、Text::MeCabをencode/decode周りで使いやすくしたものである。Acme者のお供モジュール。

``` perl
# 動作させることができなかったため、実際には試していない。
use Acme::Ikamusume;
use utf8;
Acme::Ikamusume->geso('イカ娘です。侵略しませんか？');
# => イカ娘でゲソ。侵略しなイカ？
```

## Acme::Include::Data

**0.04** ([BKB](https://metacpan.org/author/BKB))

> *モジュールに簡単にデータを含める*

　CPANモジュールにデータを含めるための簡便な方法と称するものの実演。モジュールと同じディレクトリにthis-is-a-module-file.txtみたいな感じでモジュール名と同じファイルを同梱しておくと読み込んでくれる。

　http://www.lemoda.net/perl/data-in-distro/　参照。

## Acme::Incorporated

**1** ([CHROMATIC](https://metacpan.org/author/CHROMATIC))

> *株式会社Acmeの優良商品*

　コードの先頭でuseすることで、株式会社Acmeがあなたのためにモジュールをお届けする。

　@INCの先頭にAcme::Incorporatedのコードが追加される。これ以降、何かモジュールをuseすると株式会社Acmeがモジュールを探してきてくれる。

　ときどき空箱が届く（何もしないモジュール）、在庫切れになる（”現在在庫切れ”という出力をして%INCからモジュールパスを削除）、いざというとき壊れるモジュール（while, forの部分で余計な動作をする）をインストールしてくれる。これらの不良品率は30%に達するが、彼らはそれをユーザーの責任だとしている。

## Acme::Indent

**0.04** ([KEICHNER](https://metacpan.org/author/KEICHNER))

> *適切にインデントする*

　複数行の文字列を適切にインデントする、らしいが……　ドキュメントに説明がなく、試してみても動作がよくわからない。インデントするというよりインデントを取り除くようだ。

``` perl
use Acme::Indent qw(ai);

my $mini_prog = ai(q^
    my $foo = shift;
    print $foo, "\n";
^);

print $mini_prog;
#------ インデントなしで下記のような出力
my $foo = shift;
print $foo, "\n";
```

## Acme::Indigest::Crypt

**0.0011** ([ROKR](https://metacpan.org/author/ROKR))

> *パスワード用モジュール？*

　ドキュメントに何も書かれていないのでコードとテストファイルをざっと見て判断すると、パスフレーズとソルトを渡してダイジェストを作成するモジュールのようだ。クラスメソッドとしてdigest, parse_salt_string_rounds, digest_multiple（複数行に対してparse_salt_string_roundsとdigestを適用する）がある。時間がないのでここまで。そのうちドキュメントが充実するんじゃないでしょうかね。

## Acme::Innuendo

**0.03** ([CAVAC](https://metacpan.org/author/CAVAC))

> *当てこすり*

　シンボルテーブルを操作する関数を提供する。類似モジュールは他にもあるが、このモジュールはシンボルテーブル操作をPerlのプライベートな部分への介入ととらえ、「性器に触れるのと同じようにみなす人向け」な関数名で提供する。

　関数名からはパッとみに何をするのかさっぱりわからないようになっている。

``` perl
# 名前空間を返す
$module_namespace = special_place( $module_name );
# シンボルのグロブを返す
$ref = wink_wink( $namespace, $symbol );
# シンボルの変更
nudge_nudge( $namespace, $symbol, $ref );
# 名前空間をトラバースする
walk_the_dog( $namespace, $callback_subref );
```

## Acme::InputRecordSeparatorIsRegexp

**0.07** ([MOB](https://metacpan.org/author/MOB))

> *これでawkにも負けない？*

　Perlは入力レコード区切り記号を表す\$/ に正規表現が使えない。ドキュメント（perlvar）にもあるようにawkは正規表現で区切れるという点で優れている。

しかしこのモジュールを使ってファイルハンドルをtieすると読み込んだデータを正規表現で区切ることができる。

モジュール名が長いのでエイリアスAcme::IRSRegexpも使える。

``` perl
# openしたらtieする
open my $fh, '<', 'file';
tie *$fh, 'Acme::IRSRegexp', $fh, '\r\n|\n|\r';
while (<$fh>) {
    # $_の行末は"\r\n", "\n", "\r"のいずれかになる
}

# あるいはtieしてからopenでもよいのよ
tie *{$fh=Symbol::gensym}, 'Acme::IRSRegExp', qr/\r\n|[\r\n]/;
open $fh, '<', 'file';
$line = <$fh>;
```

## Acme::Intraweb

**1.01** ([KANE](https://metacpan.org/author/KANE))

> *Acme::Everythingと似てる*

　useしたモジュールが存在しなかった場合は、CPANPLUSを通じてインストールしてくれる。☞[Acme::Everything](E.md#acmeeverything)

``` perl
use Acme::Intraweb;
use Some::Module::Not::Yet::Installed;
```

## Acme::Iota

**0.01** ([CYGX](https://metacpan.org/author/CYGX))

> *iota識別子のPerl実装*

　Go言語の識別子iotaをPerlで実装。Goのiotaは定数宣言文const毎に初期化されるがこのiotaはパッケージ毎。

``` perl
use Acme::Iota;
use constant {
    A => iota,
    B => iota,
    C => iota,
};
say A; # => 0
say B; # => 1
say C; # => 2
```

## Acme::IRC::Art

**0.2** ([SCOLINET](https://metacpan.org/author/SCOLINET))

> *Net::IRCのためにasciiアートを作成。*

``` perl
use Acme::IRC::Art;
use NET::IRC;

# ...

my $art = Art->new(5,5);
$art->rectangle(0,0,4,4,2);
for ($art->result)  {
  $connection_irc->privmsg("#channel",$_);
  select(undef,undef,undef,0.5);
}
```

## Acme::IsItJSON

**0.02** ([BKB](https://metacpan.org/author/BKB))

> *JSON判定*

　与えられた値がJSON形式化どうかを判定するis_it_jsonを提供する。データがJSONと判断できる場合、戻り値は

> JSONにみえる
>
> JSONかもしれない
>
> JSONかどうかわからない
>
> JSONともいえる
>
> OK、明らかにJSONだ。たぶん。

のいずれかである（50%の確率で戻り値はJSONにencodeされる）。

JSONでないと思われる場合は上記のJSONの部分が”Perlデータ構造”になる。どのみち絶対確実な保証はない。

## Acme::Isnt

**0.01** ([APEIRON](https://metacpan.org/author/APEIRON))

> *ISAでない。*

　UNIVERSAL::isaの逆。Acme::Don'tからインスピレーションを得ているとあるが、ディストリビューション名もAcme::Isn’tになっていればよかったのに（このためインデックス化されていない）。☞[Acme](../01-chapter1.md#acme)::Don't

``` perl
use Acme::Isn't;
use JSON;
my $obj = JSON->new();
print "isn't." if $obj->isn't('YAML');
```

---

[← H](H.md) | [凡例・索引](../02-chapter2.md) | [J →](J.md)


[^1]: https://arxiv.org/pdf/2110.01111.pdf

[^2]: http://ja.wikipedia.org/wiki/%E4%BE%B5%E7%95%A5!%E3%82%A4%E3%82%AB%E5%A8%98
