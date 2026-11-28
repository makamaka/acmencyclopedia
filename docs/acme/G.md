# ２章　Acme大全：G

[← F](F.md) | [凡例・索引](../02-chapter2.md) | [H →](H.md)

## Acme::Geo::Whitwell::Name

**0.04** ([MCMAHON](https://metacpan.org/author/MCMAHON))

> *緯度経度を名前に変換*

　Steadman Whitwellの"rational geographic nomenclature"のPerl実装。緯度経度を二つのパートからなる名前に変換する。

``` perl
# ドキュメントより
my @names = to_whitwell(37.37, -122.03);
# (Washington DC'の"rational"名を緯度経度に)
my ($lat_string, $lon_string) = from_whitwell("Feiro Nyvout");
```

## Acme::Github::Test

**0.03** ([MALLEN](https://metacpan.org/author/MALLEN))

> *githubのリポジトリ関連であろう*

　"Freep!"と表示したりデフォルトで42を含んだ文字を表示したりするメソッドを持ったオブジェクトを生成できる。

名前から察するに、作者のリポジトリ（github）に対する何らかの実験用であるのだろう。

## Acme::GILLIGAN::Utils

**0.02** ([CANTALUPO](https://metacpan.org/author/CANTALUPO))

> *習作系モジュール*

　与えられた引数の総和を返すsum関数を提供する。

## Acme::Globus

**0.001** ([JACOBY](https://metacpan.org/author/JACOBY))

> *Globus*

　研究者や研究機関の間で科学データを共有するGlobusツールキットのインターフェースを提供（https://docs.globus.org/cli/reference/）。真面目なモジュール！

## Acme::Given::Hash

**0.007** ([NOTBENH](https://metacpan.org/author/NOTBENH))

> *given-when文に渡すオブジェクトの生成*

　given-when文でgivenとタイプするのが面倒くさいだろうということでgvn関数を提供する。given-whenに対応するようにkey-valueを渡すと\~~をオーバーロードされたオブジェクトが返る。☞[switch](../01-chapter1.md#switch)　☞ \~~スマートマッチ演算子

``` perl
use Acme::Given::Hash;
my $ret = $given ~~ gvn {
                        $value1 => $scalar,
                        $value2 => sub{ ... },
                    } || $default ;
my $ret; # 以下と同等
given($given) {
  when ($value1) { $ret = $scalar }
  when ($value2) { $ret = sub{...}->() }
  default        { $ret = $default }
};
```

## Acme::Globule

**0.004** ([MOOLI](https://metacpan.org/author/MOOLI))

> *グロブ（glob()/\<\>）を拡張する*

　グロブ（\<\>←これ、あるいはglob）を拡張する。

``` perl
package Acme::Globule::Ping; # ドキュメントより
sub globule {
  my($self, $pattern) = @_;
  return [ "pong" ] if $pattern eq 'ping';
  return;
}
# 利用方法
package main;
use Acme::Globule qw( Ping );
print <ping>; # pong
```

　また、Acme::Globule::Rangeが同梱されている。

``` perl
use Acme::Globule qw( Range );
for (<10..1>) { print "$_... "; }
```

## Acme::Glue

**2021.08** ([LEEJO](https://metacpan.org/author/LEEJO))

> *Gule…*

　このモジュール自体は何もしない。このGlueというのは作者がヨーロッパやアメリカのPerlカンファレンスとワークショップで撮った一連の写真プロジェクトの名前らしい。写真にはちょっとしたスニペットコード（Perlでなくともよい）が写っている。このディストリビューションにはそれらのスニペットコードが同梱されている。

　Glueというタイトルは、糊付け言語たるPerlを指すと同時に、徐々に衰退しているPerlコミュニティのメタファーでもあると作者は述べている。

## Acme::Goatse

**0.02** ([IAMCAL](https://metacpan.org/author/IAMCAL))

> *オンデマンドGoatse.cx*

　これはAcmeモジュールの中でも最もお下劣なモジュールと言えよう。Goatse.cx[^1]という画像サイトのhello.jpg（裸の男性が尻を突き出して肛門を左右に広げ肛門の下には陰茎と陰嚢見えている画像）のアスキーアートを返すgoatse()を提供する。数値を渡すと拡大されたアスキーアートを返す（実際には空白によって広がってみえるだけ）。ソースコードは難読化されているため一見してもそのような文字列が含まれていることはわからない。

　実行結果については掲載しませんがお察しください。☞[Acme::AirRead](A.md#acmeairread)

## Acme::Godot

**0.001010** ([SJN](https://metacpan.org/author/SJN))

> *ゴドーを待ちながら*

　useすると、ゴドー[^2]が来るのを待つ。

``` perl
use Acme::Godot; # 来ない
```

　第一幕で1日待って（sleep）、インターバルで1年待って（sleep）、第二幕で1日待って（sleep）……以下、来るまで繰り返す。

## Acme::Goedelize

**0.02** ([TTOD](https://metacpan.org/author/TTOD))

> *テキストをゲーデル数に変換*

　与えた文字列をゲーデル数[^3]化する。英数字にしか対応していない。

``` perl
# ドキュメントより
my $goedelize = new Acme::Goedelize;
my $number = $goedelize->to_number('text');
my $text   = $goedelize->to_text($number);
```

## Acme::Gosub

**v0.1.9** ([SHLOMIF](https://metacpan.org/author/SHLOMIF))

> *gosubとgreturn*

　BASICのgosubとgreturnを導入するソースフィルター。

## Acme::Goto::Line

**0.01** ([ABERGMAN](https://metacpan.org/author/ABERGMAN))

> *14へ行け[^4]*

　gotoの引数に行数を指定できるようにする。XSモジュール。

``` perl
use Acme::Goto::Line;
print "無限ループ\n";
goto(2);
```

## Acme::Greek

**1.0** ([JROCKWAY](https://metacpan.org/author/JROCKWAY))

> *useするとコードをギリシア文字に置き換える。*

☞[Acme::Bleach](B.md#acmebleach)

## Acme::Greeting

**0.000003** ([GUGOD](https://metacpan.org/author/GUGOD))

> *挨拶*

　Hello hogehogeを実現する。Acme::Greeting::xxを用意すれば多言語に対応。☞[Acme::Hello](H.md#acmehello)

## Acme::Grep2D

**0.01** ([THECRAMPS](https://metacpan.org/author/THECRAMPS))

> *縦読み発見に使えるかな？*

　テキストに対して、縦横斜めにgrepする。上下左右どちらでもok。

``` perl
# t/下のファイルから
use Acme::Grep2D;
my $text = <<'EOF';

   foobaraboof
raboof
EOF

my $g2d = Acme::Grep2D->new(text => $text);
my @m = $g2d->Grep('foobar');
```

## Acme::GRYLLIDA::Utils

**0.01** ([GRYLLIDA](https://metacpan.org/author/GRYLLIDA))

> *GRYLLIDAの習作モジュール*

　与えた値の総和を返すsum()を提供する。

## Acme::Gtk2::Ex::Builder

**0.008** ([KEEDI](https://metacpan.org/author/KEEDI))

> *Gtk2インターフェース*

　GUIアプリを作成できるGtk2を、楽に利用するためのインターフェースモジュール。

``` perl
use Gtk2 -init;
use Acme::Gtk2::Ex::Builder;
my $app = build {
    widget Window => contain {
        info id           => 'window';
        set  title        => 'Test App';
        set  default_size => 200, 100;
        set  position     => 'center';
        on   delete_event => sub { Gtk2->main_quit; };
        widget Button => contain {
            set label  => 'Action';
            on clicked => sub { say 'Acme!' };
        };
    };
};
$app->find('window')->show_all;
Gtk2->main;
# ほぼドキュメントからコピー
```

　韓国のPerlアドベントカレンダー[^5]でGtk2::Ex::BuilderというGtk2用のDSLが例として提示された。このモジュールの作者は、いずれGtk2::Ex::Builderが記事の執筆者によってCPANにアップされるだろうが、それまでの間はこのモジュールが役に立つだろうとドキュメントで述べている。筆者としては役に立つのはちょっとAcme的にどうよ、という気持ちもあるが。

　なお、このモジュールが登場してから2ヶ月後、Gtk2::Ex::Builderも無事CPANにアップされた。

## Acme::GuessNumber

**0.05** ([IMACAT](https://metacpan.org/author/IMACAT))

> *果報は寝て待て*

　不安も消沈もなく、大当たりの日がくるまでコンピューターがあなたの代わりに数字宛てゲームを行う。急ぎの場合は定数HURRY_UPを渡す。

``` perl
guess_number(50);
# 急ぎの場合
guess_number(50, HURRY_UP);
```

---

[← F](F.md) | [凡例・索引](../02-chapter2.md) | [H →](H.md)


[^1]: 詳細にてついては http://ja.wikipedia.org/wiki/Goatse.cx

[^2]: サミュエル・ベケットの戯曲『ゴドーを待ちながら』で待たれる人物。来ない。

[^3]: http://ja.wikipedia.org/wiki/%E3%82%B2%E3%83%BC%E3%83%87%E3%83%AB%E6%95%B0

[^4]: J・H・ブレナンのゲームブックにおいてバッドエンディングを意味する。題に特に意味はない。しかしCPAN Testerを見るとPASSが一つもないので、その意味では適切であろう。

[^5]: http://advent.perl.kr/2010-12-24.html
