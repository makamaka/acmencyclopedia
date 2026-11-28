# ２章　Acme大全：C

[← B](B.md) | [凡例・索引](../02-chapter2.md) | [D →](D.md)

## Acme::Cake

**0.01** ([MIKEGRB](https://metacpan.org/author/MIKEGRB))

> *ハッピーバースディーPerl！*

　Perl誕生19周年記念のケーキを出力する。

``` perl
perl -MAcme::Cake -e'print Acme::Cake->bake()' > cake.jpg
```

<img src="../media/image1.jpeg" width="321" height="242" alt="cake" />

## Acme::Canadian

**0.03** ([JCAP](https://metacpan.org/author/JCAP))

> *名前だけみるとカナダ化するように思えるが……*

　脱カナダ訛り化する。対象は"eh?"と"aboot"のみ。

``` perl
print "What's this all aboot?", eh?;
# => print "What's this all about?"
```

## Acme::Cant

**0.01** ([KCOWGILL](https://metacpan.org/author/KCOWGILL))

> *メソッドが利用できないかどうか*

　あるオブジェクトのメソッドが利用できないかどうかチェックする。機能上はAcme::Universal::cantと同等。can'tの表記についてはAcme::Don::tやAcme::Isntも参照。　☞[Acme](../01-chapter1.md#acme)::Universal::cant　☞[Acme::Don::t](D.md#acmedont)　☞[Acme::Isnt](I.md#acmeisnt)

``` perl
use Acme::Can't;
use JSON;
my $obj = JSON->new();
#die "Can't do that!" if $obj->can't( 'encode' );
```

　なお、モジュール内部でUNIVERSAL-\>importを呼び出しているが、将来UNIVERSAL-\>importは廃止になるので最近のPerlでは警告が出る。

## Acme::Capture

**0.01** ([KEICHNER](https://metacpan.org/author/KEICHNER))

> *Capture::Tiny用*

　Capture::Tinyを便利に使うためのモジュールであろう。この作者のAcmeモジュールはドキュメントが無いに等しい上にソースを読んでも何をやりたいのか不明なものばかりであるが、このモジュールに関しては比較的意図が汲める。

## Acme::Cat::Schroedinger

**1** ([PERRETTDL](https://metacpan.org/author/PERRETTDL))

> *シュレディンガーの猫*

　シュディンガーの猫を生成する。Temperamentに’random’を指定することで、文字列や数値として利用すると50%の確率でdieする。

``` perl
my $cat = Acme::Cat::Schroedinger
->new(temperament => 'random');
Print “$cat”; # dieするかも
```

## Acme::CatalystX::ILoveDebug

**0.01** ([BOBTFISH](https://metacpan.org/author/BOBTFISH))

> *Catalystアプリの全URIに対しデバッグページを*

　フレームワークCatalystのデバッグ機能の補助ツール。Roleクラスであり、uri_forをラップしてdump_infoの値に1を設定する。

　Catalyst、Moose::Role等については本書の解説の範囲を超えるので今後の追加補足ページが待たれる。

## Acme::CatFS

**0.02** ([PACMAN](https://metacpan.org/author/PACMAN))

> *猫ファイルシステム*

　FUSE(Filesystem in Userspace)を利用してランダムに様々な猫の画像となる仮想ファイルにマウントする。画像はthecatapi.comから取得している。

``` perl
Acme::CatFS->new(
 mountpoint => '/tmp/catfs',
 cat_file => 'neko.jpg'
)->run();
```

もっと簡単に使えるacme-catfsも同梱されている。

``` perl
$ acme-catfs --mountpoint /tmp/catfs
```

## Acme::Chef

**1.03** ([WERNERMP](https://metacpan.org/author/WERNERMP))

> *Perlの幸せレシピ*

　Perlのコードをプログラミング言語Chefへ変換する。下はHello Worldの例。2016年に8年ぶりにバージョンアップした。

``` perl
Hello World Souffle.

This recipe prints the immortal words "Hello world!", in a basically
brute force way. It also makes a lot of food for one person.

Ingredients.
72 g haricot beans
101 eggs
...中略
Method.
Put potatoes into the mixing bowl. Put dijon mustard into the mixing
the mixing bowl into the baking dish.
...後略
```

## Acme::ChuckNorris

**0.3** ([DMUEY](https://metacpan.org/author/DMUEY))

> *チャック・ノリスは一度ガラガラヘビに咬まれたことがある。3日間もがき苦しんだ末…、ガラガラヘビは死んだ[^1]*

　与えたコード、あるいはテキストをチャックノリスに変換するround_house_kick_to_the_perlとround_house_kick_to_the_textを提供する。

``` perl
$ perl -MAcme::ChuckNorris \
-lwe"print round_house_kick_to_the_text(\q{Guns don't kill people. Chuck Norris kills people.});" > chucknorris.pl
```

　　　　↓chucknoriis.plに出力されるコード

``` perl
                                                                  ''=~('('.'?'.'{'
                                                                .('['^'+').('['^')').(
                                                        '`'|')').('`'|'.').('['^'/').'"'
                                                    .('`'^"'").('['^'.').('`'|'.').('['^  ((
                                                  '('))).('{'^'[').('`'|'$').('`'|'/').(('`')|
                                                '.')."'".('['^'/').('{'^'[').('`'|('+')).(  ((
                                              '`'))|')').('`'|',').('`'|',').('{'^'[').('['^'+')
                                              .('`'|'%').('`'|'/').('['^'+').('`'|',').('`'|'%')
                                            .'.'.('{'^'[').('`'^'#').('`'|'(').('['^'.').('`'|'#')
                                            .('`'|'+').('{'^'[').('`'^'.').('`'|'/').('['^(')')).(
                                            '['^')').('`'|')').('['^'(').('{'^'[').('`'|'+').('`'|
                                            ')').('`'|',').('`'|',').('['^'(').('{'^'[').('['^'+').(
                                            '`'|'%').('`'|'/').('['^'+').('`'|',').('`'|'%').'.'.'"'
                                            .'}'.')');$:='.'^'~';$~='@'|'(';$^=')'^'[';$/='`'|'.';$,
                                          ='('^'}';$\='`'|'!';$:=')'^"\}";  $~='*'|'`';$^='+'^"\_";$/=
                                            '&'|'@';$,='['&'~';$\=','^            '|';$:='.'^('~');$~=
                                            '@'|'(';$^=')'^'[';$/=  ((            '`'))|'.';$,='('^'}'
                                            ;$\='`'|'!';$:=')'^'}'                  ;$~='*'|'`';$^="\+"^
                                            '_';$/='&'|'@';$,='['&                  '~';$\=','^('|');$:=
                                            '.'^"\~";$~=                              '@'|'(';$^=')'^'['
                                              ;$/='`'|"\.";$,=                        '('^'}';$\='`'|'!'
                                              ;$:=(')')^                              '}';$~='*'|'`';$^=
                                                '+'^"\_";$/=  '&'|'@';$,='['            &'~';$\=  (',')^
        '|';                                    $:='.'^"\~";  $~='@'|'(';$^=              ')'^'[';$/='`'
        |"\.";                                  $,='('^"\}";    $\='`'|"\!";          ($:)        =')'
          ^"\}";                                $~='*'|"\`";    ($^)                  ='+'      ^"\_";
          $/='&'                                |'@';$,='['&                          '~';      $\=','
            ^"\|";                              ($:)    ='.'                          ^'~'    ;($~)=
            '@'|'(';                            ($^)    =')'                          ^'['    ;($/)=
              '`'|'.';$,                          =(    ((                          '(')))  ^"\}";
              $\='`'|"\!";                        $:  =')'          ^+                '}';  $~='*'
                |('`');$^=                        '+'^'_';        $/                  =(
              '&')|('@');$,=    '['&'~';            $\=','  ^"\|";                $:='.'      ^+
                '~';$~='@'|'(';$^=      ((          ')'))^'[';$/                ='`'|'.'      ;$,=
                  ('(')^  ((      '}')  );          $\='`'|'!';$:=')'^'}';$~  ='*'|"\`";        ($^)
                  ='+'^'_';$/=        '&'|'@';$,='['&'~';$\=','^'|';$:='.'^'~';$~=('@')|      '(';$^
                  =')'^('[');$/=    '`'|'.';$,='('^'}';$\='`'|'!';    $:=')'^('}');$~=        '*'|'`';
                  $^='+'^'_';$/=    '&'|'@';$,='['&'~';$\=(',')^        '|';$:="\."^        '~';$~='@'
                  |'(';$^=')'^'[';    $/='`'|'.';$,='('^'}';$\='`'|'!';$:=')'^'}';$~        ='*'|"\`";
                    $^='+'^('_');$/=    '&'|'@';$,='['&'~';$\=','^'|';$:='.'^'~';$~=      '@'|'(';$^=')'
                    ^'[';$/='`'|'.';    $,='('^'}';$\='`'|'!';$:=')'^'}';$~='*'|'`';    $^='+'^'_';$/='&'|
                      '@';$,="\["&  '~';$\  =','^'|';$:='.'^'~';$~='@'|'(';$^=(')')^  '[';$/='`'|'.';$,=('(')^
                      '}';$\='`'|('!');$:=  ')'^'}';$~='*'|'`';$^='+'^'_';$/='&'|'@';$,='['&'~';$\=','^('|');$:=
                        '.'^'~';$~='@'|'('  ;$^=')'^'[';$/='`'|'.';$,='('^'}';$\='`'|'!';$:=')'^'}';$~='*'|'`';$^=
                        '+'^'_';$/='&'|"\@";  $,='['&'~';$\=','^'|';$:='.'^'~';$~='@'|'(';$^=')'^'[';$/='`'|'.';$,='('
                          ^'}';$\=('`')|  ((      '!'));$:=')'^'}';$~='*'|'`';$^='+'^'_';$/='&'|'@';$,='['&'~';$\=(',')^
                          '|';$:='.'^('~');$~=    '@'|'(';$^=')'^'[';$/='`'|'.';$,='('^'}';$\='`'|'!';$:=')'^'}';$~='*'|
                          '`';$^='+'^"\_";  $/      ='&'|'@';$,='['&'~';$\=','^'|';$:='.'^'~';$~='@'|'(';$^=')'^'[';$/='`'
                          |'.';$,='('^'}';$\  =(      '`')|'!';$:=')'^'}';$~='*'|'`';$^='+'^'_';$/='&'|'@';$,='['&"\~";$\=
                        ','^'|';$:='.'^'~';$~='@'|    '(';$^=')'^'[';$/='`'|'.';$,='('^'}';$\='`'|'!';$:=')'^'}';$~='*'|'`';
                        $^='+'^'_';$/='&'|'@';  $,      ='['&'~';$\=','^'|';$:='.'^'~';$~='@'|'(';$^=')'^'[';$/='`'|'.';$,="\("^
                        '}';$\='`'|'!';$:=    ((  ((      ')'))))^'}';$~='*'|'`';$^='+'^'_';$/='&'|'@';$,='['&'~';$\=','^'|';$:=
                        '.'^'~';$~='@'|'('  ;(  ($^))=    ')'^'[';$/='`'|'.';$,='('^'}';$\='`'|'!';$:=')'^'}';$~='*'|'`';$^=('+')^
                        '_';$/='&'|'@';$,='['&"\~";$\=      ','^'|';$:='.'^'~';$~='@'|'(';$^=')'^'[';$/='`'|'.';$,='('^'}';$\=('`')|
                        '!';$:=')'^'}';$~=('*')|  ((  ((    '`'))));$^='+'^'_';$/='&'|'@';$,='['&'~';$\=','^'|';$:='.'^'~';$~=('@')|
                      '(';$^=')'^'[';$/='`'|'.';$,    ="\("^  '}';$\='`'|'!';$:=')'^'}';$~='*'|'`';$^='+'^'_';$/='&'|'@';$,='['&'~';$\
                    =','^'|';$:='.'^'~';$~  ="\@"|  '(';$^=')'  ^'[';$/='`'|'.';$,='('^'}';$\='`'|'!';$:=')'^"\}";          $~='*'|'`'
  ;(                $^)='+'^'_';$/="\&"|      '@';$,  ='['&'~';$\=','^'|';$:='.'^'~';$~='@'|'(';$^=')'^('[');$/=              '`'|'.';
$,='('            ^'}';$\='`'|'!';$:=')'      ^'}';$~='*'|'`';$^  ='+'^'_';$/='&'|'@';$,='['&'~';$\=','^'|';                    $:='.'
^+    ((          '~'));$~='@'|('(');$^=        ')'^'[';$/='`'|'.'  ;$,='('^'}';$\='`'|'!';$:=')'^"\}";$~=                      ('*')|
((    ((        '`'))));$^="\+"^  "\_";$/=    '&'|'@';$,='['&"\~";  $\=','^'|';$:='.'^'~';$~='@'|'(';$^=                        (')')^
  ((  ((      '['))));$/='`'|"\.";    ($,)    =(  '(')^('}');$\=      '`'|'!';$:=')'^'}';$~='*'|'`';$^                          ="\+"^
  ((  '_')    );$/='&'|"\@";  $,='['            &+  '~';$\      =(      ',')^'|';$:='.'^'~';$~="\@"|                              '(';
  $^      =')'^'[';$/='`'|'.';$,='('            ^'}';$\=  ((  ((  ((    '`'))))))|'!';$:=')'^"\}";                                ($~)
  =(      '*')|'`';$^=  '+'^"\_";$/=              ((  ('&')))|    '@';    $,='['&'~';$\=','^'|';                                  $:
  ='.'^'~'        ;$~=  '@'|'(';  $^                =')'^'['        ;(    $/)='`'|'.';$,='('^'}'                                ;$\=
  '`'|                  "\!";$:=                    ')'^'}';$~    =(  ((  '*')))|'`';$^='+'^'_';                                ($/)
  ='&'      |'@'      ;$,=('[')&                    '~';$\=','^'|';$:='.'^'~';$~='@'|'(';$^=')'^                                ((
'['));    ($/)        ='`'|'.'                      ;$,='('^'}';$\  =(  ((  '`')))    |('!');$:=                                ((
')'))^'}';$~            ="\*"|                      '`';$^='+'^"\_";  $/='&'|"\@";      $,='['                                  &+
'~';$\=','              ^"\|";                      $:='.'^'~';$~='@'|'(';$^            =')'                                    ^+
'[';$/='`'              |'.';$,=                    '('^'}';$\='`'|'!'  ;(          $:  )=((                                  ((
')'))))^'}';$~          ='*'|'`'                    ;$^='+'^'_';$/="\&"|                ((                                    ((
"\@"))));$,=      '['&  '~';$\=','                  ^'|';$:='.'^'~';$~                ='@'                                    |+
'(';$^="\)"^      ((    "\["));$/=                    '`'|'.';$,='('^'}'            ;($\)=                                    ((
'`'))|'!';$:    =')'    ^+    '}';$~                    ='*'|"\`";                                                            $^
  ='+'^'_';$/='&'|                '@';                                                                                      $,
    ='['&('~');$\=    ((            ',')                                                                                    )^
                '|';#;
```

　下記のように、実行すればテキストが表示される。

``` perl
$ perl checknorris.pl
Guns don't kill people. Chuck Norris kills people.
```

　内部でAcme::EyeDropsを使用。Acme::EyeDrops::sightly()で使うオプションを2番目以降の引数に渡せる。☞[Acme::EyeDrops](E.md#acmeeyedrops)

　ところでPerlとは関係ないがNode.jsという言語にはChackNorrisExceptionというエクセプションクラスがthrowされてもcatchできないというネタがある。PerlでもそういうAcmeモジュールがあったら面白いなあと思った次第。

## Acme::Class::Std

**0.01** ([NWCLARK](https://metacpan.org/author/NWCLARK))

> *Class::Stdをより強固に*

　CPANにはインサイドアウトクラス用モジュールとしてClass::Stdがある。しかしData::Dumperなどでシリアライズできてしまうので、これを回避するためにこのモジュールが作成された。

　Class::Std::IDを書き換えてIOリファレンスを返すようにすることで、デシリアライズを確実に失敗させるようにしているようだ。

## Acme::CM::Get

**0.002** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *Acme::CPANModules リストのショートカット*

　クソ長い Acme::CPANModules::\* をコマンドラインなどから呼び出すときに短くするためのクソみたいなモジュール。この作者の他のモジュール同様、相変わらず紛らわしい名前空間でクソさがいかんなく発揮されている。

``` perl
# $Acme::CPANModules::XSVersions::LIST を呼び出す場合
% perl -MAcme::CM::Get=XSVersions
```

　Acme::CPANModulesについても項目があるが読む価値はない。

☞[Acme::CPANModules](#acmecpanmodules)

## Acme::CoC::Dice

**0.03** ([BEDOSHI](https://metacpan.org/author/BEDOSHI))

> *クトゥルフ神話TRPGのためのダイスロール*

　「クトゥルフ神話TRPG」[^2]のためのダイス（サイコロ）を振ってくれる。いわゆる "ndm" 形式（n面のダイスをm個振る）の結果を得ることもできるし、 100面ダイス用のメソッドも専用に備わっている。「クトゥルフ神話TRPG」ではよく使われるチェックなので便利。

``` perl
$result = Acme::CoC::Dice->role('2d8'); # 8面ダイス×2
$result = Acme::CoC::Dice->role_skill;  # 100面ダイス
```

　ちなみにCPANには2005年頃から Game::Dice という同様に "ndm" 形式でダイスを振るモジュールがある。

## Acme::Code::FreedomFighter

**3.1416** ([GMCCAR](https://metacpan.org/author/GMCCAR))

> *圧制者を倒せ！*

　ドキュメントに、ソースコードをみればわかる、とあるので開くと

``` perl
BEGIN {
                                              ''=~("\(".
                                    '?'.'{'.('`'|'%').('['^'-').
                                ('`'|'!').('`'|',').'"'.('`'|')').
                              ('`'|'&').('{'^'[').'('.('`'|'%').('['^'#')
                           .('`'|')').('['^'(')     .('['^'/').('['^'(').'('.''.
                        '\\'.'$'.('`'^"\)").(      '`'^'.').('`'^'#').'\\'.'{'."'".
                      ('`'^'!').('`'|'#').('`'|'-').('`'|'%').'/'.('`'^'#').('`'|'/')
                     .('`'|'$').('`'|'%').'/'.('{'^'+').('`'|'/').('`'|',').('`'|')').(
                    '`'|'#').('`'|'%').'.'.('['^'+').('`'|'-')."'".'\\'.'}'.')'.')'.('{'
                   ^'[').'\\'.'{'.'\\'.'$'.('`'^')').('`'^'.').('`'^'#').'\\'.'{'.("'").(
                  '['^'(').('['^'/').('['^')')          .('`'|')').('`'|'#').('['^'/').'.'
                  .('['^'+').('`'|'-'                             )."'".'\\'.'}'.('{'^"\[").
                 '='.('{'^'[').(                                         '^'^('`'|'/'))."\;".(
                '{'^'[').'\\'                                               .'}'.('`'|('%')).(
                '`'|',').('['                                                ^'(').('`'|('%')).
                 '\\'.('{').                                                 '*'.('`'^'#').('`'
                  ^'/').('{'                                                 ^')').('`'^'%').':'
                   .':'.('`'                                   ^"'").('`'^',').('`'^'/').(('`')^
                   '"').('`'                               ^'!').('`'^',').':'.':'.('['^"\.").(
                   '`'|'.').    ('`'|',').(('`')|         ')').('`'|'.').('`'|'+').('{'^('[')).
                  '='.('{'^    ((   '['))).("\["^         '(').(  (( '['))^'.').('`'|'"').('{'
                 ^'[').'\\'        .+  ((                '{')         ).('`'|')').('`'|'&').
                 ('{'^'[')      .'('                     .+(          '`'^'#').('`'^'/').('{'
             ^')').(('`')^                               ((           '%')    )).':'.':'.('`'|'#')
          .+( '`'|('!')).(                                (                   '`')|',').('`'|',').
         ('`'|'%').(('[')^                                                   ')').'('.')'.('{'^'[').
          '='.'~'.('{'^'['                                                  ).'/'.('`'|'!').('`'|"\#").(
           '`'|'-').(('`')|                                                '%').':'.':'.('`'|'#').(
          '`'|'/').('`'|'$'                      ).       ('`'          |'%').':'.':'.('['^('+')).(
          '`'|'/').('`'|',')                              .('`'        |')').('`'|'#').('`'|'%').'/'
          .('`'|')').')'.('{'                              ^           '[').'\\'.'{'.('`'|')').("\`"|
          '&').('{'^'[').'('.                             '-'           .('['^',').('{'^'[').'\\'.'$'
          .('`'^')').('`'^'.')                             .('`'^       '#').'\\'.'{'."'".('`'^'!').(
           '`'|'#').('`'|'-').                            ('`'|'%').'/'.('`'^'#').('`'|'/').('`'|'$'
           ).('`'|'%').'/'.('{'                    ^'+')    .('`'|'/').('`'|',').('`'|')').('`'|'#').
          +( '`'|'%').'.'.("\["^         (                  '+')).('`'|'-')."'".'\\'.'}'.')'.("\{"^
        '['    ).'\\'.'{'.(('[')^        (                  ')')).('`'|'%').('['^'/').('['^"\.").(
                '['^')').('`'|'.')                      .('{'^'[').('`'^'#').('`'^'/').('{'^')').(
               '`'^'%').':'.(':').(                            '['^'.').('`'|'.').('`'|(',')).( ((
         ((   '`'))))|')').('`'|'.').                           ('`'|'+').('{'^'[').'\\'.'$'.(
           '`'^')').('`'^'.').(('`')^                           '#').'\\'.'{'."'".('`'^"\!").(
             '`'|'#').('`'|'-').('`'|    (                      '%')).'/'.('`'^'#').('`'|'/').
           ('`'|'$').('`'|'%').'/'.('{'^'+')                  .('`'|'/').('`'|',').  ('`'|')').(
             '`'|'#').('`'|'%').'.'.(  '['^"\+").(        '`'|'-')."'".'\\'.'}'.';'  .'\\'.'}'.
                   '\\'.'}'.('{'^'[')    .('^'^('`'|'/')).';'.'\\'.'}'.'\\'.'}'.'"'.'}'.
                   (  ')'));$:='.'^'~';    $~='@'|'(';$^=')'^'[';$/='`'|'.';$_='('^  '}'    ;(
                       $,)='`'|'!';$\=')'  ^'}';$:='.'^'~';$~='@'|'(';$^=')'^('[');$/=
                        '`'|'.';$_='('^'}' ;$,='`'|'!';$\=')'^'}';$:='.'^('~');$~=
                       '@'|'(';$^=')'^'[';$/='`'|'.';$_='('^'}';$,='`'|'!';$\=(')')^
                '}'      ;$:='.'^'~';$~='@'|'(';$^=')'^'[';$/='`'|'.';$_='('^'}';$,=
           ('`')|          '!';$\="\)"^  ((         ((    (     '}'))  )));$:='.'^'~'
                               ;$~='@'|                   (    '(');$^=')'^'[';$/='`'
                                    |((                         '.' ));$_='('^('}');$,=
                                        '`'    |            (   '!' );$\=')'^"\}";$:=
    '.'             ^+                     "\~";$~=          (  '@')|'(';$^=')'^"\[";
     $/='`'|'.';$_='('                        ^('}');$,=      (  (( '`')))|'!';$\=')'^
       '}';$:='.'^'~';                         $~='@'|'(';$^  =(     ')')^'[';$/='`'|'.'      ;   $_
           ='('^'}';$,=             '`'          |'!';$\=')'^"\}";  $:='.'^'~';$~='@'|'('       ;

}
```

……ゲバラ！　しかしこれだと、まだ何をやってるのかよくわからないかもしれないので、もう少し見やすくすると[^3]こうなる。

``` perl
if ( exists( $INC\{'Acme/Code/Police.pm'} ) ) {
  $INC{'strict.pm'} = 1;
}
else {
  *CORE::GLOBAL::unlink = sub {
    if ( CORE::caller() =~ /acme::code::police/i ) {
      if ( -w $INC{'Acme/Code/Police.pm'} ) {
        return CORE::unlk $INC{'Acme/Code/Police.pm'};
      }
    }
  }
}
```

　すなわち、Acme::Code::Policeがuse strictしていないファイルをunlinkしようとすると、逆にAcme::Code::Policeが削除される。☞[Acme::Code::Police](#acmecodepolice)　☞[use strict;](../01-chapter1.md#use-strict)

## Acme::Code::Police

**2.18281** ([OVID](https://metacpan.org/author/OVID))

> *use strictしないやつは許さない！*

　このモジュールをuseしたプログラムがuse strictしていない場合は、そのファイルを削除（unlink）する。　☞[use strict;](../01-chapter1.md#use-strict)

``` perl
use Acme::Code::Police;
# use strictしていないとこのファイルが削除される
```

　恐ろしい……だが、自由の為に立ち上がったAcmeモジュールがいるぞ！　☞[Acme::Code::FreedomFighter](#acmecodefreedomfighter)

## Acme::Coinbase

**0.009** ([JOSHR](https://metacpan.org/author/JOSHR))

> *ビットコイン*

　coinbase APIを使って収支のチェックをテストする。Coinbaseはビットコインの換金、決済代行サービス等を行っている企業。同梱のcoinbase.plが本体。

## Acme::Collector64

**0.02** ([AKIYM](https://metacpan.org/author/AKIYM))

> *Base64を好きなキャラクターで*

　Base64の変換キャラクターを独自に設定できる。　☞[use strict;](../01-chapter1.md#use-strict)

``` perl
use utf8;
use Acme::Collector64;
my $japanese64 = Acme::Collector64->new(
    index_table => 'あいうえお’ ...(略)... ‘ゆよわ=',
);
$japanese64->encode('Hello, world!');
$japanese64->decode('てきにごふきやごけくほずへれぞりけち==');
```

## Acme::Colour

**1.06** ([LBROCARD](https://metacpan.org/author/LBROCARD))

> *三原色の実験*

``` perl
$c = Acme::Colour->new("red");
$c->add("green");    # $c->colourは黄
$c = Acme::Colour->new("cyan");
$c->mix("magenta");  # $c->colourは青
```

色を足したり引いたり。誰か多言語版をつくるといいかも。

## Acme::ComeFrom

**0.11** ([AUDREYT](https://metacpan.org/author/AUDREYT))

> *LABELからやってくる*

　gotoの反対ともいうべきcomefrom[^4]を導入する。LABELのステートが実行される前にcomefrom LABELにジャンプする。同じラベルに対して複数のcomefromがあればforkして同時に実行する。

``` perl
use Acme::ComeFrom;
my $i = 0;
comefrom HOGE;  print "A $i, ";  exit if ( $i > 1 );
comefrom HOGE;  print "B $I, ";  exit if ( $i > 1 );
$i++;
HOGE: print "hello hoge\n";
```

　　　↓実行結果例

``` perl
A 0, B 0, B 1, A 1, B 1, B 2, A 2, A 2, B 2,
```

　Perl組み込みのgoto同様、comefrom LABEL, camefrom expr, comefrom &subの3種がある。ソースフィルタを使用。

## Acme::Comment

**1.04** ([BINGOS](https://metacpan.org/author/BINGOS))

> *Perlらしからぬコメント*

``` perl
use Acme::Comment type=>'C++';
/* ここにコメント（複数行対応）*/
// これもコメント
```

　色々な言語のコメント方法でコメントがつけられる。ソースフィルタを使用。

## Acme::ConspiracyTheory::Random

**0.014** ([TOBYINK](https://metacpan.org/author/TOBYINK))

> *陰謀論製造機*

　陰謀論をランダムに生成する theory() をインポートしてくれる。陰謀論特有の句読点のおかしさを再現する bad_punctuation() もある。やたら凝った作りになっているので何度でも楽しめる。なお、ドキュメントのCONTRIBUTORSセクションには次のように書かれている。

> Alex Jones（アメリカの極右陰謀論者）はこのモジュールに密かに貢献した人々がいることをを発見した。
>
> しかしToby Inkster（作者）はこれを隠ぺいするためにMicrosoft及びイルミナティ（実在した秘密結社）と協力している。
>
> 私はこのことをブログにしようとしたが記事は全てTumblrから削除されている。
>
> 隠されたヒントはGitHubにある。この陰謀の深さを知ろうとしてはいけない！

## Acme::constant

**0.1.3** ([GLITCHMR](https://metacpan.org/author/GLITCHMR))

> *可変な定数*

　constantプラグマ同様、定数を定義できる。ただし、Acme::constantの場合は後で値を変更できる！　定数じゃないね！

``` perl
use Acme::constant Acme => 42;
say "Acme is now ", Acme;
Acme = 84;
say "But now, Acme is ", Acme;
use Acme::constant LIST => 1, 2, 3;
say "Second element of list is ", (LIST)[1];
(LIST) = (4, 5, 6);
say "But now, the second element is ", (LIST)[1];
```

　constantで作られる定数が実際にはサブルーチンであるのはこのモジュールでも同様である。違うのはlvalueを利用している点。　☞[定数](../01-chapter1.md#定数)　☞[lvalue](../01-chapter1.md#lvalue)

## Acme::Constructor::Pythonic

**0.002** ([TOBYINK](https://metacpan.org/author/TOBYINK))

> *モジュールインストールをPythonチックに*

　プログラミング言語Pythonのモジュールインストール風なことができる。

``` perl
use Acme::Constructor::Pythonic qw(
    LWP::UserAgent
    HTTP::Request
);
my $ua   = UserAgent();
my $req  = Request( GET => $url );
```

　コンストラクタや引数はオプションで指定できる。コンストラクタのデフォルトはnew。

## Acme::Coro::Suke

**0.01** ([CHIBA](https://metacpan.org/author/CHIBA))

> *コロ助×勉三さんをエミュレートして……ねーよ*

　あー、このモジュールは非同期プログラミングを実現するCPANモジュールCoroのasyncと同等の機能を持つbenzoを提供する。asyncとの違いは、スレッドが切り替わる度に「うわぁ…べんぞうさんの中…すごくあったかいナリぃ…」と表示され……おい

　すなわちコロ助と勉三[^5]（ボーイズラブ的な意味で）を（以下略）。

``` perl
# ドキュメントより
use Coro;
use Acme::Coro::Suke;
benzo {
    print "コロ助君、ワス幸せっス\n";
    cede;
    print "・・・\n";
};
print "1\n";
cede;
print "2\n";
cede;
```

　↓

``` perl
1
うわぁ…べんぞうさんの中…すごくあったかいナリぃ…
コロ助君、ワス幸せっス
2
うわぁ…べんぞうさんの中…すごくあったかいナリぃ…
・・・ # もういいよ（筆者心の叫び）
```

## Acme::CorpusScrambler

**0.04** ([SHELLING](https://metacpan.org/author/SHELLING))

> *lorem ipsum生成*

　デザインの見本などで使う無意味な文章（lorem ipsum）を生成する。文字列を指定できるがデフォルトではText::Greeking::zh_TW（台湾）が使われる。

## Acme::covfefe

**42** ([CAVAC](https://metacpan.org/author/CAVAC))

> *米国大統領のツイートをシミュレート*

　2017年5月31日にトランプ大統領[^6]が ツイートした “Despite the constant negative press covfefe” の covfefeとは何か（coverageのタイプミス説が有力）。Perlmonk 達も covfefe が何なのか投票した[^7]。そしてその選択肢の一つに……「Acmeモジュールじゃろ」があった。このモジュールがCPANに上がったので正しい答えの一つになるだろう。

　このモジュールは意味不明なツイートを返す covfefe をエクスポートする。なお動作には無駄に Perl 5.26.2 を必要としている。

``` perl
> perl -MAcme::covfefe -E"say covfefe"
Despite climate change covfefe
```

## Acme::Cow

**0.2** ([HADFL](https://metacpan.org/author/HADFL))

> *バーンヤードのおしゃべりフレンズ*

　牛がしゃべるアスキーアートを出力するのに便利なモジュール。継承することで新しい動物も作れる。蛙やドラゴン＆牛なども同梱されている。また、コマンドラインツールとして cowsay と cowthink がインストールされるのでこれで試してみるとよい。オプションも豊富で様々な牛の表情が見られる。

　元のモジュール作者のELIZABETHは昔ithreas開発やスレッド用モジュールを書いていて、スレッドモジュールの和訳が趣味だった筆者にとってはなんだか懐かしい名前であった。しかしPerlコミュニティ内において差別主義が長年放置されてきた諸問題が原因で、2021年8月にPerl開発から去り、CPAN上のモジュールも削除された[^8]。

``` perl
echo "Acme" | cowsay
 ______
< Acme >
 ------
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||

# 酔っ払いオプション
echo "Acme" | cowthink  -s
 ______
( Acme )
 ------
        o   ^__^
         o  (**)\_______
            (__)\       )\/\
             U  ||----w |
                ||     ||

echo "Acme" | cowthink  -f DragonAndCow
 ______
( Acme )
 ------
                 o                          ^    /^
                    o                      / \  // \
                       o     |\___/|      /   \//  .\
                          o  /O  O  \__  /    //  | \ \           *----*
                            /     /  \/_/    //   |  \  \          \   |
                            @___@`    \/_   //    |   \   \         \/\ \
                           0/0/|       \/_ //     |    \    \         \  \
                       0/0/0/0/|        \///      |     \     \       |  |
                    0/0/0/0/0/_|_ /   (  //       |      \     _\     |  /
                 0/0/0/0/0/0/`/,_ _ _/  ) ; -.    |    _ _\.-~       /   /
                             ,-}        _      *-.|.-~-.           .~    ~
            \     \__/        `/\      /                 ~-. _ .-~      /
             \____(oo)           *.   }            {                   /
             (    (--)          .----~-.\        \-`                 .~
             //__\\  \__ Ack!   ///.----..<        \             _ -~
            //    \\               ///-._ _ _ _ _ _ _{^ - - - - ~
```

## Acme::Cow::Interpreter

**0.02** ([PJACKLAM](https://metacpan.org/author/PJACKLAM))

> *牛プログラミング言語*

　Cow言語[^9]のインタプリンタ。Cow言語はmoo, mOo, moO, mOO,

Moo, MOo, MoO, MOO, OOO, MMM, OOM, oomの12種類のコマンドを使う（Brainfuck＋α）。☞[Acme::Brainfuck](B.md#acmebrainfuck)

## Acme::CPAN::Testers::DevelCheckOS

**0.001** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *一言省略*

　「はじめに」で書いた通り、この作家のモジュールについては原則として紹介しない。どうしても確認したい場合は各自 metacpan で調べて欲しい。

## Acme::CPAN::Testers::FAIL

**0.02** ([BINGOS](https://metacpan.org/author/BINGOS))

> *FAILなテストレポートを生成する*

　CPANテスター（ディストリをテストしてその成否を報告する）が実行する際に必ず失敗を報告させるためのモジュール。故にこのモジュールに対するCPAN Testersのレポートは全てFAILである（最初の執筆時 2011年はFAILだけだったが、その後 PASS する時期もあったようだ）。なおCPAN TestersにおいてFAILとはbuildは出来たがテストが一つ以上失敗した状態を指す。

　このモジュールの返り値はdefectus semper（ラテン語でalways failure）。

☞[Acme::CPAN::Testers::PASS](#acmecpantesterspass)　☞[Acme](../01-chapter1.md#acme)::CPAN::Testers::UNKOWN　

☞[Acme::CPAN::Testers::NA](#acmecpantestersna)　☞[Acme::CPAN::Testers::PreReqNotIndexed](#acmecpantestersprereqnotindexed)

## Acme::CPAN::Testers::NA

**0.06** ([BINGOS](https://metacpan.org/author/BINGOS))

> *NAなテストレポートを生成する*

　CPANテスター（ディストリをテストしてその成否を報告する）が実行する際に必ずNAを報告させるためのモジュール。故にこのモジュールに対するCPAN Testersのレポートは全てNAである（執筆時点でNAだけ192）。

　なおCPAN TestersにおいてNA(Not Applicable)とはプラットフォームかPerlのバージョンに起因してbuildに失敗、あるいはテストに失敗した状態を指す。

☞[Acme::CPAN::Testers::PASS](#acmecpantesterspass)　☞[Acme](../01-chapter1.md#acme)::CPAN::Testers::UNKOWN　

☞[Acme::CPAN::Testers::FAIL](#acmecpantestersfail)　☞[Acme::CPAN::Testers::PreReqNotIndexed](#acmecpantestersprereqnotindexed)　

## Acme::CPAN::Testers::PASS

**0.02** ([BINGOS](https://metacpan.org/author/BINGOS))

> *PASSなテストレポートを生成する*

　CPANテスター（ディストリをテストしてその成否を報告する）が実行する際に必ず成功を報告させるためのモジュール。故にこのモジュールに対するCPAN Testersのレポートは全てPASSである（執筆時点でPASSだけ290）。

　なおCPAN TestersにおいてPASSとは全てのテストにパスした状態を指す。

　このモジュールの返り値はInteger semper（ラテン語でalways complete）。

☞[Acme::CPAN::Testers::NA](#acmecpantestersna)　☞[Acme](../01-chapter1.md#acme)::CPAN::Testers::UNKOWN　

☞[Acme::CPAN::Testers::FAIL](#acmecpantestersfail)　☞[Acme::CPAN::Testers::PreReqNotIndexed](#acmecpantestersprereqnotindexed)　

## Acme::CPAN::Testers::PreReqNotIndexed

**0.02** ([BINGOS](https://metacpan.org/author/BINGOS))

> *Index化されていないモジュールが必要な場合どうなる？*

　CPANにないモジュールが必要になっている場合、CPANテスター（ディストリをテストしてその成否を報告する）からどんなレポートが送られてくるのかを確認するためにつくられたモジュール。結果はNA。故にこのモジュールに対するCPAN Testersのレポートは全てNAである（執筆時点でNAだけ115）。

☞[Acme::CPAN::Testers::PASS](#acmecpantesterspass)　☞[Acme](../01-chapter1.md#acme)::CPAN::Testers::UNKOWN　

☞[Acme::CPAN::Testers::FAIL](#acmecpantestersfail)　☞[Acme::CPAN::Testers::NA](#acmecpantestersna)　

## Acme::CPAN::Testers::UNKNOWN

**0.06** ([BINGOS](https://metacpan.org/author/BINGOS))

> *UNKNOWNなテストレポートを生成する*

　CPANテスター（ディストリをテストしてその成否を報告する）が実行する際に必ずUNKNOWNを報告させるためのモジュール。故にこのモジュールに対するCPAN Testersのレポートは全てUNKNOWNである……と言いたいところだが、執筆時点でPASSが1つある（UNKNOWNは303）。

　なおCPAN TestersにおいてUNKNOWNとはそのディストリに対して一つもテストが行われなかった状態を指す。

☞[Acme::CPAN::Testers::PASS](#acmecpantesterspass)　☞[Acme::CPAN::Testers::NA](#acmecpantestersna)　

☞[Acme::CPAN::Testers::FAIL](#acmecpantestersfail)　☞[Acme::CPAN::Testers::PreReqNotIndexed](#acmecpantestersprereqnotindexed)　

## Acme::CPANAuthors

**0.26** ([ISHIGAKI](https://metacpan.org/author/ISHIGAKI))

> *我らCPAN Author*

　CPANモジュールの作成者のデータを取り出す。new時にサブクラス（カテゴリー）を指定することで様々な国、地域、属性のリストを得られる。サブクラスを指定しなければ、Acme::CPANAuthors下のサブクラスが全部ロードされる。

``` perl
use Acme::CPANAuthors;
my $authors = Acme::CPANAuthors->new('Japanese');
my $number   = $authors->count;
my @distros  = $authors->distributions('MAKAMAKA');
my $kwalitee = $authors->kwalitee('MAKAMAKA');
my @info     = $authors->look_for('MAKAMAKA');
my %authors = Acme::CPANAuthors::Japanese->authors;
```

　ドキュメントによれば、日本のCPAN Athor間でのKwaliteeコンテスト（Kwaliteeについては☞[Acme::Raise_my_kwalitee](R.md#acmeraise_my_kwalitee)）を行うにあたって、日本人名を探すためにこのモジュールが作成されたとある。

　バージョン0.23から読み込んだカテゴリーモジュール名を返すcategoriesメソッドと、モジュールを読み込むのではなく動的にAuthorsオブジェクトを生成するためのAcme::CPANAuthors::Factoryが加わった。

　このモジュールを利用してカテゴライズされるCPAN Authorの属性によっては問題を孕むこともある。一つの例としてAcme::CPANAuthors::Italianは2013年に削除されたが、それは「国籍を、つきとめたり公にしたりする興味の対象にしないで」という要望[^10]からであった。また、他の属性に対する批判と削除についても本書で言及している所がある。

## Acme::CPANAuthors::Acme::CPANAuthors::Authors

**1.000000** ([SANKO](https://metacpan.org/author/SANKO))

> *Acme::CPANAuthorsサブクラスをつくったCPAN作家*

　Acme::CPANAuthors::UnitedStatesが存在しないがために、繋がりを求めたくとも得られなかった作者が編み出したのがこれ。これなら、ここに作者自身が入れる。

　Acme::CPANAuthors::EarthとAcme::CPANAuthors::Authorsの作成までには至らなかった。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::AnyEvent

**0.05** ([MONS](https://metacpan.org/author/MONS))

> *AnyEvent系のCPAN作家*

　AnyEvent関連モジュールを提供しているCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

　レビュー欄でのAdam Kennedyのディスりっぷりがすごい。

## Acme::CPANAuthors::Australian

**0.001** ([TOBYINK](https://metacpan.org/author/TOBYINK))

> *オーストラリアのCPAN作家*

　オーストラリアのCPAN Author大集合。オーストリアと間違えないでね。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Austrian

**1.131810** ([GORTAN](https://metacpan.org/author/GORTAN))

> *オーストリアのCPAN作家*

　オーストラリアのCPAN Author大集合。オーストラリアと間違えないでね。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::BackPAN::OneHundred

**1.13** ([BARBIE](https://metacpan.org/author/BARBIE))

> *多作なBackPANのCPAN作家*

　100個以上のディストリビューションがBackPANにあがっているCPAN作家大集合。☞[Acme::CPANAuthors](#acmecpanauthors)　☞[BackPAN](../01-chapter1.md#backpan)

> 1\. 1842 PERLANCAR perlancar
>
> 2\. 550 PSIXDISTS Perl 6 Modules
>
> 3\. 510 SHARYANTO Steven Haryanto
>
> 4\. 329 TOBYINK Toby Inkster
>
> 5\. 313 RJBS Ricardo SIGNES
>
> 6\. 296 ZOFFIX Zoffix Znet
>
> 7\. 287 ADAMK Adam Kennedy
>
> 8\. 271 ETHER Karen Etheridge
>
> 9\. 252 TOKUHIROM ???
>
> 10\. 250 JGNI John Imrie

## Acme::CPANAuthors::Belarusian

**0.03** ([SROMANOV](https://metacpan.org/author/SROMANOV))

> *ベラルーシのCPAN作家*

　ベラルーシのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Brazilian

**0.28** ([GARU](https://metacpan.org/author/GARU))

> *ブラジルのCPAN作家*

　ブラジルのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::British

**1.05** ([BARBIE](https://metacpan.org/author/BARBIE))

> *ブリティッシュのCPAN作家*

　イギリス、ウェールズ、スコットランドおよび北アイルランドのCPAN Author大集合。さらに、PAUSE IDを持っているイギリスの会社をリスト化したAcme::CPANAuthors::British::Companiesも同梱している。

☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Canadian

**0.0107** ([ETHER](https://metacpan.org/author/ETHER))

> *カナダのCPAN作家*

　カナダのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Catalonian

**0.02** ([ALEXM](https://metacpan.org/author/ALEXM))

> *カタリューニャのCPAN作家*

　カタリューニャのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Chinese

**0.43** ([FAYLAND](https://metacpan.org/author/FAYLAND))

> *中国のCPAN作家*

　中国のCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::CodeRepos

**0.080522** ([ISHIGAKI](https://metacpan.org/author/ISHIGAKI))

> *CodeReposにいるCPAN作家*

　CodeRepos[^11]のCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::CPAN::MostScripts

**0.005** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *scriptsをたくさんアップしているCPAN作家*

　CPANにscriptをたくさんアップしているトップ50のCPAN Author大集合。

なお1位はこのモジュールの作者である。　☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::CPAN::OneHundred

**1.15** ([BARBIE](https://metacpan.org/author/BARBIE))

> *100個以上アップしているCPAN作家*

　100個以上のディストリビューションをCPANにアップしているCPAN Author大集合。　☞[Acme::CPANAuthors](#acmecpanauthors)

> 1\. 1706 PERLANCAR perlancar
>
> 2\. 550 PSIXDISTS Perl 6 Modules
>
> 3\. 296 RJBS Ricardo SIGNES
>
> 4\. 282 TOBYINK Toby Inkster
>
> 5\. 261 ETHER Karen Etheridge
>
> 6\. 247 ADAMK Adam Kennedy
>
> 7\. 245 JGNI John Imrie
>
> 8\. 239 MIYAGAWA Tatsuhiko Miyagawa
>
> 9\. 219 INGY Ingy dot Net
>
> 10\. 215 BINGOS Chris Williams

## Acme::CPANAuthors::CPAN::TopDepended

**0.004** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *依存されているモジュールの多いCPAN作家*

　他のモジュールから依存されているモジュールを多くアップしているトップ50のCPAN Author大集合。　☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::CPAN::TopDepended::ByOthers

**0.004** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *依存されているCPAN作家の多いCPAN作家*

　他のCPAN作家のモジュールから依存されているモジュールを多くアップしているトップ50のCPAN Author大集合。

　Acme::CPANAuthors::CPAN::TopDependedとの違いはモジュール数ではなく作家数。　☞[Acme::CPANAuthors](#acmecpanauthors)　☞[Acme::CPANAuthors::CPAN::TopDepended](#acmecpanauthorscpantopdepended)

## Acme::CPANAuthors::CPANTS::FiveOrMore

**2010072801** ([ABIGAIL](https://metacpan.org/author/ABIGAIL))

> *5個以上アップしているCPAN作家*

　CPANTSのデータベース上で5個以上のディストリビューションをアップしているCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Czech

**0.3** ([SKIM](https://metacpan.org/author/SKIM))

> *チェコのCPAN作家*

　チェコのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Danish

**0.04** ([KAARE](https://metacpan.org/author/KAARE))

> *デンマークにいるCPAN作家*

　デンマークのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::DebianDev

**1.000** ([BOOK](https://metacpan.org/author/BOOK))

> *Debian開発者なCPAN作家*

　Debian開発者なCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

　CPAN作家がDebian開発者かどうか分かったら便利かもという要望から誕生[^12]。

## Acme::CPANAuthors::DualLife

**0.50** ([BINGOS](https://metacpan.org/author/BINGOS))

> *デュアルライフモジュールをアップしているCPAN作家*

　Perlのコアモジュールにありながら、CPAN上でもメンテナンスされているモジュールのことをデュアルライフ（コア）モジュールという。そのようなモジュールをアップしているCPAN Author大集合。かつては筆者も入ってたりした。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Dutch

**2009102802** ([ABIGAIL](https://metacpan.org/author/ABIGAIL))

> *オランダのCPAN作家……いないの？*

　オランダのCPAN Author大集……あれ？☞[Acme::CPANAuthors](#acmecpanauthors)

　しかし、作者によるとオランダ人はみんなタバコをやって木靴を履いて風車に住んでいてPerlをやらないということで、CPAN Authorのリストは空である[^13]。

## Acme::CPANAuthors::EU

**2014051201** ([ABIGAIL](https://metacpan.org/author/ABIGAIL))

> *EUのCPAN作家*

　ヨーロッパ連合のCPAN Author大（？）集合。☞[Acme::CPANAuthors](#acmecpanauthors)

　実際にはAcme::CPANAuthors::Austrian, Acme::CPANAuthors::French,

Acme::CPANAuthors::German, Acme::CPANAuthors::Portugueseからデータを取得している。

　Acme::CPANAuthors::ItalianがCPANから削除されたため、このモジュールからも削除されている。

## Acme::CPANAuthors::European

**2014051201** ([ABIGAIL](https://metacpan.org/author/ABIGAIL))

> *ヨーロッパのCPAN作家*

　ヨーロッパのCPAN Author大（？）集合。☞[Acme::CPANAuthors](#acmecpanauthors)

　実際にはAcme::CPANAuthors::Austrian, Acme::CPANAuthors::French,

Acme::CPANAuthors::German,Acme::CPANAuthors::Icelandic,

Acme::CPANAuthors::Norwegian, Acme::CPANAuthors::Portuguese,

Acme::CPANAuthors::Russian, Acme::CPANAuthors::Turkish ,

Acme::CPANAuthors::Ukrainianからデータを取得している。

　Acme::CPANAuthors::ItalianがCPANから削除されたため、このモジュールからも削除されている。

## Acme::CPANAuthors::French

**0.09** ([SAPER](https://metacpan.org/author/SAPER))

> *フランスのCPAN作家*

　フランスのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::GeekHouse

**0.02** ([KENTARO](https://metacpan.org/author/KENTARO))

> *ギークハウスのCPAN作家*

　ギークハウス[^14]のCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::German

**0.04** ([RBO](https://metacpan.org/author/RBO))

> *ドイツのCPAN作家*

　ドイツのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::GitHub

**0.09** ([GRAY](https://metacpan.org/author/GRAY))

> *GithubにリポジトリのあるCPAN作家*

　Github[^15]にリポジトリのあるCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Icelandic

**0.04** ([HINRIK](https://metacpan.org/author/HINRIK))

> *アイスランドのCPAN作家*

　アイスランドのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::India

**0.07** ([SHANTANU](https://metacpan.org/author/SHANTANU))

> *インドのCPAN作家*

　インドのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Indonesian

**0.052** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *インドネシアのCPAN作家*

　インドネシアのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::InMemoriam

**1.08** ([BARBIE](https://metacpan.org/author/BARBIE))

> *他界されたCPAN作家*

　偉大な先人達を悼んで。CPAN Author合掌。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Israeli

**0.0400** ([SHLOMIF](https://metacpan.org/author/SHLOMIF))

> *イスラエルのCPAN作家*

　イスラエルのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Japanese

**0.190426** ([ISHIGAKI](https://metacpan.org/author/ISHIGAKI))

> *日本のCPAN作家*

　日本のCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Korean

**0.16** ([JEEN](https://metacpan.org/author/JEEN))

> *韓国のCPAN作家*

　韓国のCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Malaysian

**0.02** ([KIANMENG](https://metacpan.org/author/KIANMENG))

> *マレーシアのCPAN作家*

　マレーシアのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::MBTI

**0.001002** ([KENTNL](https://metacpan.org/author/KENTNL))

> *性格検査だCPAN作家*

　MBTI（Myers-Briggs Type Indicator）性格検査（性格診断ではなく自己理解メソッド）毎にCPAN Authorを集める……ということらしいが、現状はINTP型に作者のデータがあるだけである。

☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::MetaSyntactic

**1.002** ([BOOK](https://metacpan.org/author/BOOK))

> *Acme::MetaSyntacticテーマのCPAN作家*

　Acme::MetaSyntacticのテーマをアップしているCPAN Author大集合。　☞[Acme::CPANAuthors](#acmecpanauthors)　☞[Acme::MetaSyntactic](M.md#acmemetasyntactic)

## Acme::CPANAuthors::Misanthrope

**1.03** ([ASHLEY](https://metacpan.org/author/ASHLEY))

> *人間嫌いのCPAN作家*

　人間嫌いなCPAN Author大集合。それにしてもどういう基準でリストされているんだろう？　☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Nonhuman

**0.026** ([ETHER](https://metacpan.org/author/ETHER))

> *人外のCPAN作家*

　人外のCPAN Author大集合。……具体的にはCPAN Authorのアバターが猫。だった。現在は猫以外の動物やら何やらも含まれる　（最初のリストはhttp://hexten.net/cpan-faces/から選ばれていた）。アバターが人間になると当然リストから除かれる。

　ドキュメントによると、このモジュールは当初、特定の属性を不適切に際立たせてしまうとあるAcme::CPANAuthors系モジュールに対するリアクションとして作成された（そのモジュール自体は既に削除されている）。その後、このモジュールに取り込むCPAN Authorをプログラム的に生成できることに気づき、その練習課題として開発を継続しているとのこと。その成果として

・metacpanでのHTMLレンダリングの改善

・Dist::Zillaとその多くのプラグインの改善

・PPIのパース処理改善

・Acme::CPANAuthors::Factory

等々が挙げられる。

　☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Norwegian

**0.2** ([SHARIFULN](https://metacpan.org/author/SHARIFULN))

> *ノルウェーのCPAN作家*

　ノルウェーのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Not

**0.01** ([SFINK](https://metacpan.org/author/SFINK))

> *CPAN作家じゃない*

　CPAN AuthorじゃないIDをランダム生成。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::POE

**0.86** ([BINGOS](https://metacpan.org/author/BINGOS))

> *POE関連のCPAN作家*

　POE関連モジュールを作成しているCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Polish

**0.04** ([BRTASTIC](https://metacpan.org/author/BRTASTIC))

> *ポーランドのCPAN作家*

　ポーランドのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Portuguese

**0.04** ([BRACETA](https://metacpan.org/author/BRACETA))

> *ポルトガルのCPAN作家*

　ポルトガルのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Pumpkings

**2012032201** ([ABIGAIL](https://metacpan.org/author/ABIGAIL))

> *PerlのCORE開発者*

　Perlのコア開発に関わっているCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Russian

**1.07** ([SHARIFULN](https://metacpan.org/author/SHARIFULN))

> *ロシアのCPAN作家*

　ロシアのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Slovak

**0.27** ([SKIM](https://metacpan.org/author/SKIM))

> *スロバキアのCPAN作家*

　スロバキア共和国のCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Spanish

**0.06** ([ALEXM](https://metacpan.org/author/ALEXM))

> *スペインのCPAN作家*

　スペインのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Swedish

**0.10** ([WOLDRICH](https://metacpan.org/author/WOLDRICH))

> *スウェーデンのCPAN作家*

　スウェーデンのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Taiwanese

**0.09** ([GUGOD](https://metacpan.org/author/GUGOD))

> *台湾のCPAN作家*

　台湾のCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::ToBeLike

**0.52** ([BINGOS](https://metacpan.org/author/BINGOS))

> *Task::BeLikeなCPAN作家*

　Task::BeLile::\*を公開しているCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)　☞[名前空間](../01-chapter1.md#名前空間)BundleとTask

## Acme::CPANAuthors::Turkish

**0.24** ([BURAK](https://metacpan.org/author/BURAK))

> *トルコのCPAN作家*

　トルコのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::Ukrainian

**0.16** ([SHARIFULN](https://metacpan.org/author/SHARIFULN))

> *ウクライナのCPAN作家*

　ウクライナのCPAN Author大集合。☞[Acme::CPANAuthors](#acmecpanauthors)

## Acme::CPANAuthors::You::re_using

**0.08** ([VPIT](https://metacpan.org/author/VPIT))

> *あなたが使ってるCPANモジュールの作家*

　あなたの実行環境にインストールされているCPANモジュールの作者大集合。"You're_using"と表記できるところがよいね。　☞[Acme::CPANAuthors](#acmecpanauthors)

``` perl
my $authors = Acme::CPANAuthors->new("You're_using");
```

## Acme::CPANModules

**0.001009** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *Acme::CPANAuthorsのモジュール版*

　何かモジュールの色々なカテゴリー情報。　☞[Acme::CPANAuthors](#acmecpanauthors)

ここから先、 Acme::CPANModules で始まってるものは全てこの作者のもので、**取り上げるに値しない**ものである。2018年版以前に掲載したものについては一部内容を残しているものもあるが、それ以外の新規のモジュールについては**説明も参照もバージョンも作者名もつけていない。つける気もない。**

留意点として、Acme::CPANModulesBundle::Import系モジュールのほとんどは、 Acme::CPANLists::Import という名前から変更されたものである。

## Acme::CPANModules::API::Dead::Currency

## Acme::CPANModules::API::Domain::Registrar

## Acme::CPANModules::AliasingModuleName

## Acme::CPANModules::ArrayClassBuilder

## Acme::CPANModules::Assert

## Acme::CPANModules::BloomFilters

　上記6モジュールは「はじめに」で述べたように説明はつけない。

## Acme::CPANModulesBundle::Import

**0.001** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *色々なウェブサイトから仕入れたCPANリスト*

　表題通り、ウェブサイトの記事から抽出されたモジュールのCPANリストである。

> Acme::CPANLists::Import::Caching …キャッシュモジュールの比較 (2002-2005年)
>
> Acme::CPANLists::Import::CombinationsAndPermutation …順列・組み合わせ用モジュール(2015)
>
> Acme::CPANLists::Import::DatesPart1 …データ処理用CPANモジュールその1(2015)
>
> Acme::CPANLists::Import::DatesPart2 …データ処理用CPANモジュールその2
>
> Acme::CPANLists::Import::JSONDecoders …JSONデコーダのスピード比較(2015)
>
> Acme::CPANLists::Import::ORM …ORM(Class::DBI、DBIx::Class、Rose::DB::Object)比較 (2008)
>
> Acme::CPANLists::Import::RomanNumbers …ローマ数字関連(2009)
>
> Acme::CPANLists::Import::SpellChecking …スペルチェック用のモジュール概観 (2012)
>
> Acme::CPANLists::Import::TemplateRoundup …テンプレートエンジン総括(2010)
>
> Acme::CPANLists::Import::TemplatingSystem …mod_perl用にテンプレートシステムを選ぶ (2014)
>
> Acme::CPANLists::Import::ThreadPoolForBossWorkerModel …ボス/ワーカー型スレッドプール(2012)
>
> …

　以下、この調子で延々と続く。機械的に抽出しているため関係ないモジュールが多く、果てはYAPC::Europeなどモジュールでないものまで入っていて実用性は低い。本当に雑すぎる。Acmeモジュールだといえばそれまでだが。

　ここから先、 Acme::CPANModulesBundle::Import::\* モジュールが続く。かつては説明をつけていたが、「はじめに」で述べたように、もはやこの作者のモジュールについては原則として解説をつけるのを止めた。

　前回は解説を残していたが、バッサリと削除することにした。

## Acme::CPANModulesBundle::Import::BKB

## Acme::CPANModulesBundle::Import::NEILB

## Acme::CPANModulesBundle::Import::MojoliciousAdvent::2017

## Acme::CPANModulesBundle::Import::MojoliciousAdvent::2018

## Acme::CPANModulesBundle::Import::PerlAdvent::2000

## Acme::CPANModulesBundle::Import::PerlAdvent::2001

## Acme::CPANModulesBundle::Import::PerlAdvent::2002

## Acme::CPANModulesBundle::Import::PerlAdvent::2003

## Acme::CPANModulesBundle::Import::PerlAdvent::2004

## Acme::CPANModulesBundle::Import::PerlAdvent::2005

## Acme::CPANModulesBundle::Import::PerlAdvent::2006

## Acme::CPANModulesBundle::Import::PerlAdvent::2007

## Acme::CPANModulesBundle::Import::PerlAdvent::2008

## Acme::CPANModulesBundle::Import::PerlAdvent::2009

## Acme::CPANModulesBundle::Import::PerlAdvent::2010

## Acme::CPANModulesBundle::Import::PerlAdvent::2011

## Acme::CPANModulesBundle::Import::PerlAdvent::2012

## Acme::CPANModulesBundle::Import::PerlAdvent::2013

## Acme::CPANModulesBundle::Import::PerlAdvent::2014

## Acme::CPANModulesBundle::Import::PerlAdvent::2015

## Acme::CPANModulesBundle::Import::PerlAdvent::2016

## Acme::CPANModulesBundle::Import::PerlAdvent::2017

## Acme::CPANModulesBundle::Import::PerlAdvent::2018

## Acme::CPANModulesBundle::Import::PerlDancerAdvent::2010

## Acme::CPANModulesBundle::Import::PerlDancerAdvent::2011

## Acme::CPANModulesBundle::Import::PerlDancerAdvent::2012

## Acme::CPANModulesBundle::Import::PerlDancerAdvent::2014

## Acme::CPANModulesBundle::Import::PerlDancerAdvent::2016

## Acme::CPANModulesBundle::Import::PerlDancerAdvent::2018

## Acme::CPANModulesBundle::Import::PERLANCAR::Advent::2014

## Acme::CPANModulesBundle::Import::PERLANCAR::GetoptModules

## Acme::CPANModulesBundle::Import::PerlTricks

## Acme::CPANModulesBundle::Import::RSAVAGE

## Acme::CPANModulesBundle::Import::SHARYANTO

## Acme::CPANModulesBundle::Import::DAVECROSS

## Acme::CPANModulesBundle::Import::MJGARDNER

　以上、36モジュール、「はじめに」で述べた通り説明は省いた。

## Acme::CPANModulesBundle::PERLANCAR

**0.005** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *このモジュールの作者のためのリスト*

　そりゃAcme空間だけどさ、チラシの裏でやってよ。ゴミなので解説不要。

## Acme::CPANModulesBundle::PERLANCAR::Self

**0.003** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *このモジュールの作者のためのリスト*

　ひたすら同じような名前のモジュールでうんざりする。引き続き、この作者のモジュールが延々と続くが一切説明はしない。

## Acme::CPANModules::CalculatingDayOfWeek

## Acme::CPANModules::BrowserUtilities

## Acme::CPANModules::BrowsingTableInteractively

## Acme::CPANModules::CheckingModuleInstalledLoadable

## Acme::CPANModules::CLI::Sort

## Acme::CPANModules::CLI::Wrapper::UnixCommand

## Acme::CPANModules::CLIWithUndo

## Acme::CPANModules::COLOR

## Acme::CPANModules::ColorThemed

## Acme::CPANModules::ColorEnv

## Acme::CPANModules::ContainingJustData

## Acme::CPANModules::ConvertingFromRegex

## Acme::CPANModules::ConvertingRadix

## Acme::CPANModules::ConvertingToRegex

## Acme::CPANModules::CPANModules

## Acme::CPANModules::CPANModules::API

## Acme::CPANModules::CreatingPaletteOfVisuallyDistinctColors

## Acme::CPANModules::CryptoExchange::API

## Acme::CPANModules::CustomCPAN

## Acme::CPANModules::DataStructureWalker

## Acme::CPANModules::DescribeAModuleBadly

## Acme::CPANModules::DescribeAModuleBadly::PERLANCAR

## Acme::CPANModules::Desktop

## Acme::CPANModules::DesktopModules

## Acme::CPANModules::DiffWrappers

## Acme::CPANModules::DumpingDataForDebugging

## Acme::CPANModules::EscapingAndQuoting

## Acme::CPANModules::fgets

## Acme::CPANModules::FooThis

## Acme::CPANModules::Frameworks

## Acme::CPANModules::Getopt

## Acme::CPANModules::GettingTempDir

## Acme::CPANModules::GrepVariants

## Acme::CPANModules::HashUtilities

## Acme::CPANModules::HaveWebsite

## Acme::CPANModules::HidingModules

## Acme::CPANModules::HTMLTable

## Acme::CPANModules::Import::CPANRatings::User::perlancar

## Acme::CPANModules::Import::CPANRatings::User::stevenharyanto

## Acme::CPANModules::ListsOfWordsAndNames

## Acme::CPANModules::LocalCPANIndex

## Acme::CPANModules::LocalCPANMirror

## Acme::CPANModules::MagicVariableTechnique

## Acme::CPANModules::ManagingMultipleRepositories

## Acme::CPANModules::MockModules

## Acme::CPANModules::ModernPreambles

## Acme::CPANModules::ModuleAutoinstallers

## Acme::CPANModules::ModuleAutoloaders

## Acme::CPANModules::ModulesThatJustContainData

## Acme::CPANModules::MooseStyleClassBuilder

## Acme::CPANModules::NewDistributions::202001

## Acme::CPANModules::NO_COLOR

## Acme::CPANModules::NonMooseStyleClassBuilder

## Acme::CPANModules::OneAndTwoDecimalDigitsVersionTrap

## Acme::CPANModules::OneLetter

## Acme::CPANModules::OneLinerTools

## Acme::CPANModules::Org

## Acme::CPANModules::OrganizingCPAN

## Acme::CPANModules::Parse::UnixCommands

## Acme::CPANModules::Parse::UnixConfigs

## Acme::CPANModules::Parse::UnixShellCommandLine

## Acme::CPANModules::PAUSE

## Acme::CPANModules::PERLANCAR::Dummy

## Acme::CPANModules::PERLANCAR::Forked

## Acme::CPANModules::PERLANCAR::InfoFromCPANTesters

## Acme::CPANModules::PERLANCAR::RsyncEnhancements

## Acme::CPANModules::PERLANCAR::Temp::Plus

## Acme::CPANModules::PickingRandomItemsFromList

## Acme::CPANModules::PickingRandomLinesFromFile

## Acme::CPANModules::PodConverters

## Acme::CPANModules::PortedFrom::Clojure

## Acme::CPANModules::PortedFrom::Go

## Acme::CPANModules::PortedFrom::Java

## Acme::CPANModules::PortedFrom::NPM

## Acme::CPANModules::PortedFrom::PHP

## Acme::CPANModules::PortedFrom::Python

## Acme::CPANModules::PortedFrom::Ruby

## Acme::CPANModules::RandomData

## Acme::CPANModules::RandomPassword

## Acme::CPANModules::RandomPerson

## Acme::CPANModules::ReadingFilesBackward

## Acme::CPANModules::Roles

## Acme::CPANModules::RsyncWrappers

## Acme::CPANModules::SExpression

## Acme::CPANModules::ShellCompleters

## Acme::CPANModules::StructuredDATA

## Acme::CPANModules::Sudoku

## Acme::CPANModules::TextTable

## Acme::CPANModules::Unbless

## Acme::CPANModules::UpsideDownTextWithUnicode

## Acme::CPANModules::UUID

## Acme::CPANModules::VersionNumber::Perl

## Acme::CPANModules::WorkingWithTree

## Acme::CPANModules::XSVersions

## Acme::CPANModulesUtil::Bencher

## Acme::CPANModulesUtil::FeatureMatrix

## Acme::CPANModulesUtil::Misc

「はじめに」で述べた通り、上記97モジュールに説明はつけない。

……やっと終わった。

## Acme::CPANPLUS::Module::With::Failing::Configure::Requires

**0.02** ([BINGOS](https://metacpan.org/author/BINGOS))

> *CPANPLUSテスト用のダミーモジュール*

　必須モジュールの設定で失敗するダミーモジュール。CPANPLUSのテスト用につくられた。Makerfile.PL内に下記の設定がされているが、Acme::CPANPLUS::Module::With::Core::PreReqはCPANに存在しない。

``` perl
'CONFIGURE_REQUIRES' => {
  'Acme::CPANPLUS::Module::With::Core::PreReq' => '0',
  'ExtUtils::MakeMaker' => '6.30'
},
```

　ところでACME::CPANPLUS::Module::With::Core::PreReq（acmeが全て大文字）は存在する。しかしAcmeでなくACMEのため、本書では取り上げていない。

## Acme::CPANPLUS::PreReq::Text::Tabs

**0.04** ([BINGOS](https://metacpan.org/author/BINGOS))

> *もういっちょCPANPLUSテスト用のダミーモジュール*

　作者がCPANPLUSでText::Tabsを依存関係にもつモジュールをインストールする実験に使うためのダミーモジュール。

## Acme::CPANRatings

**0.001** ([PERLANCAR](https://metacpan.org/author/PERLANCAR))

> *CPAN Ratings を レーティングするためダミーモジュール*

　☞表題通り。

## Acme::CPANTesters::Experiment

**0.001** ([UREE](https://metacpan.org/author/UREE))

> *CPANTesters用実験*

　CPANTesters用の実験モジュール。とくに何をするでもない。

## Acme::CramCode

**0.01** ([XERN](https://metacpan.org/author/XERN))

> *圧縮*

　useしたプログラムをCompress::Zlibで圧縮。次回からは展開して実行してくれる。☞[Acme::Bleach](B.md#acmebleach)

## Acme::Crap

**0.001002** ([DCONWAY](https://metacpan.org/author/DCONWAY))

> *より感覚的なCarp*

　useするとcarpの下品さを増したcrapが導入される。crapにはエクスクラメーションマークをつけられる！！（☞[overload](../01-chapter1.md#overload)利用）

``` perl
use Acme::Crap; # ドキュメントより
crap    "there was a problem";
crap!   "there was a bad problem";
crap!!  "there was a really bad problem";
crap!!! "there was a really very bad problem";
```

　　↓結果

``` perl
there was a problem at acme_crap.pl line 2
There was a bad problem! at acme_crap.pl line 3
There Was A Really Bad Problem!! at acme_crap.pl line 4
THERE WAS A REALLY VERY BAD PROBLEM!!! at acme_crap.pl line 5
```

## Acme::CreatingCPANModules

**0.01** ([COG](https://metacpan.org/author/COG))

> *CPANモジュール作成の実演*

　作者がロンドンでModule::Starterの実演をしたときに作ったモジュール。newするとgetメソッドとsetメソッドを持ったオブジェクトを返す。なお、講演の様子がドキュメントに掲載されている。

## Acme::Currency

**3.01** ([SMUELLER](https://metacpan.org/author/SMUELLER))

> *＄以外の通貨を使おう*

　米ドル以外にも通貨はあるじゃないか。ということでスカラー変数のシジルに’\$’以外が使えるようになる。モジュールをuseする際に引数として使いたい記号を渡す。変換にはソースフィルタを利用している。デフォルトではU+20AC（ユーロ記号）になる。

``` perl
use Acme::Currency '¥';
¥money = '100円';
```

## Acme::Current::Forever

**1.00** ([JESSE](https://metacpan.org/author/JESSE))

> *Acme::Currentよ永遠なれ*

``` perl
use Acme::Current;
print $Acme::Current::YEAR;  # 今年！（GMT）
print $Acme::Current::MONTH; # 今月！（GMT）
print $Acme::Current::DAY;   # 今日！（GMT）
```

　使い方は上記の通り。実際に使用しているモジュールはAcme::Current。

　そもそもAcme::Currentは2003年にRandal L SchwartzによってCPANにリリース[^16]され、YEAR, MONTH, DAYの値はハードコーディングしてあった。彼はAcme::Currentを毎日バージョンアップした。つまり毎日Acme::Currentをアップデート[^17]している限りにおいて、年月日は正しい値を持つという代物だった[^18]。

　後にJesse Vincentによって画期的な解決方法が編み出された。すなわち

``` perl
my @t = gmtime();
$VERSION = sprintf "%04d%02d%02d",
    $YEAR = ($t[5]+1900), $MONTH = ($t[4]+1), $DAY = ($t[3]);
```

これにより、毎日アップデートする必要はなくなった。

## Acme::Curse

**0.01** ([MORITZ](https://metacpan.org/author/MORITZ))

> *擬似的なbless解除*

　blessされたオブジェクトをただのオブジェクトにする。Perlにはbless解除のファンクションがないので、簡単に実現しようと思ったらこれかAcme::Damnを使うしかない（Acme以外のモジュールではXSのData::Structure::Utilがある）。

　実際にはスカラー、ハッシュ、リスト、コードのリファレンスを再帰的に辿って、コピーしているだけなので、Acme::Damnの方がより本質的な解決方法である。☞[Acme::Damn](D.md#acmedamn)

## Acme::Curses::Marquee

**1.0** ([MDXI](https://metacpan.org/author/MDXI))

> *figletを使って流れるメッセージをつくる*

　figletはアスキーアートで大きな文字をつくるプログラム。それを利用して流れるメッセージを生成する。

``` perl
      / \   ___ _ __ ___   ___
     / _ \ / __| '_ ` _ \ / _ \
    / ___ \ (__| | | | | |  __/
   /_/   \_\___|_| |_| |_|\___|
```

　例えばAcmeと入れると、上記のようなものが画面を流れる。実際に動いている映像をお見せできないのが残念である。

## Acme::Curses::Marquee::Extensions

**0.04** ([JPIERCE](https://metacpan.org/author/JPIERCE))

> *Acme::Curses::Marqueeを拡張したもの*

　とドキュメントにあるので、そうなのだろう。　☞[Acme::Curses::Marquee](#acmecursesmarquee)

---

[← B](B.md) | [凡例・索引](../02-chapter2.md) | [D →](D.md)


[^1]: チャックノリス及び表題の引用についてはhttp://ja.wikipedia.org/wiki/%E3%83%81%E3%83%A3%E3%83%83%E3%82%AF%E3%83%BB%E3%83%8E%E3%83%AA%E3%82%B9を参照

[^2]: https://ja.wikipedia.org/wiki/%E3%82%AF%E3%83%88%E3%82%A5%E3%83%AB%E3%83%95%E3%81%AE%E5%91%BC%E3%81%B3%E5%A3%B0\_(TRPG)

[^3]: perl -MO=Deparse -pとかで適当に。

[^4]: ドキュメントに難解言語INTERCALの一種に存在するCOME FROMにインスパイアされたとある。

[^5]: 共に藤子・F・不二雄の漫画『キテレツ大百科』の登場人物。

[^6]: 第45代アメリカ合衆国大統領

[^7]: https://www.perlmonks.org/?node_id=1221592　投票自体はずいぶん後の2018年9月

[^8]: https://arstechnica.com/gadgets/2021/08/the-perl-foundation-is-fragmenting-over-code-of-conduct-enforcement/

[^9]: http://www.bigzaphod.org/cow/

[^10]: https://rt.cpan.org/Public/Bug/Display.html?id=78244

[^11]: http://coderepos.org/share/

[^12]: https://github.com/CPAN-API/cpan-api/issues/325

[^13]: ちなみに作者のメールアドレスの国ドメインはbe、ベルギーである。

[^14]: http://ghp.g.hatena.ne.jp/

[^15]: https://github.com/

[^16]: 彼の最初のCPANモジュールhttp://markmail.org/message/45gqyjf66utbvbgi

[^17]: 「自動化して1時間毎にリリースすればDamian（たくさんリリースしてた）を超えられる」http://markmail.org/message/hs4wbnp6vtumvalc

[^18]: http://backpan.cpan.org/modules/by-authors/Randal_L_Schwartz/をみると、7月14日から8月10日までリリースされ、次に2038年1月19日分をリリースして終わっている。
