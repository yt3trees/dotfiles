---
name: "unified-design-spec"
description: "画面・ページ・コンポーネント（Web、WPF、iOSなど）を作る、直す、レビューするときに使う。業務アプリやERPの入力フォーム、一覧表、承認画面、ダッシュボードと、ボタン、通知、エラー文、確認ダイアログの文言を決めるときにも使う。Apple HIGの見た目を土台に、Material 3、Fluent 2、Carbon、Atlassian、Ant Designの優れた規則を領域ごとに割り当てた統一デザイン仕様。余白、文字、色、操作の状態、密度、部品の使い分け、CSSとWPFのひな形、チェックリスト。"
---

# 統一デザイン仕様（見た目はApple HIG、業務の操作は領域ごとの基準）

6つのデザインシステムを比べ、領域ごとに最も具体的なものを基準に選んだ仕様。値の比較は「統一デザイン仕様（Apple HIG主軸）」https://claude.ai/artifact/3WhY6wNzaAd7fnEXKdG5Yz 、部品の見本は https://claude.ai/artifact/3ggmMpfZVASKGdmMNLkqad にある。食い違うときはこのスキルを正とする。単位はpt・px・dpを同じ数として扱い、Webでは文字だけremにする（1rem=16）。

## 判断の順番
1. アクセシビリティ（WCAG 2.2 AAとHIGの厳しい方）
2. ユーザビリティ（読みやすさ、押しやすさ、迷わない並び）
3. 下の表で決めた、その領域の基準
4. 表にない領域はApple HIGの原則
5. 見た目の好み

| 領域 | 基準 | 理由 |
|---|---|---|
| 色、文字の段、素材、警告、選択部品 | Apple HIG | 見た目の土台。数と置き方まで具体的 |
| 幅とペイン、操作の状態の濃さ | Material 3 | HIGにはWebの幅と状態の数値がない |
| 待ち時間、Windowsのキーと配色 | Fluent 2、Windows | 秒数の境目があり、WPFの利用者の慣れに合う |
| フォーム、表、無効と読み取り専用、削除の段階、グラフの軸 | Carbon | 業務画面の規則が最も細かい |
| 通知の時間、状態の色の意味、文言 | Atlassian | 出し分けと文の型が決まっている |
| 数字と日付、明細の編集、詳細の開き方 | Ant Design | 項目数で選べる |

1つの部品に2つのシステムの規則を混ぜない。値はこのスキルのトークンだけを使い、他のシステムの色や角丸を持ち込まない。

## スペーシング（1本のスケールだけ）
| トークン | 値 | 使いどころ |
|---|---|---|
| space.0 | 0 | 余白なし |
| space.050 | 4 | アイコンと文字、欄と補足文 |
| space.100 | 8 | 関係の強い要素、押せる部品どうしの最小間隔、ラベルと欄 |
| space.150 | 12 | 枠のある部品のまわり |
| space.200 | 16 | compactのマージン、カードどうし、compactのカード内側 |
| space.250 | 20 | リストの字下げ |
| space.300 | 24 | 枠のない部品のまわり、medium以上のカード内側、フォームの項目どうし |
| space.400 | 32 | 広い画面のマージン、compactのセクションどうし |
| space.500 | 40 | medium以上のセクションどうし、フォームのグループどうし |
| space.600 | 48 | 大きな区切り |
| space.800 | 64 | ページの区切り |

- 余白・間隔・パディング・gapはこの値だけ。2・6・10は使わない。vwやclampで連続的に変えず、ブレークポイントで1段ずつ切り替える。
- 部品の中は4〜24、部品どうしとレイアウトは24以上。同じ種類の部品には同じ組み合わせを使う。
- 行の高さ、線、角丸、部品の高さは別トークンで持ち、余白に流用しない。

## 幅、ペイン、ナビゲーション
| 名前 | 幅 | カラム | マージン | ガター | ペイン |
|---|---|---|---|---|---|
| compact | 0〜599 | 4 | 16 | 16 | 1 |
| medium | 600〜839 | 8 | 24 | 24 | 1 |
| expanded | 840〜1199 | 12 | 32 | 24 | 2（読み物は1） |
| large | 1200〜1599 | 12 | 32 | 24 | 2 |
| extra-large | 1600〜 | 12 | 32 | 24 | 2〜3 |

- width.readable 672（本文の最大幅、日本語約45字）、width.content 720、width.max 1296。表と一覧はwidth.maxを超えて広げてよい。
- width.nav 256、width.pane 360（固定側。1200以上は412も可）、width.panel 400。ダイアログはwidth.dialog 400（確認）・600（標準）・800（表を含む）。
- 端末の種類ではなく使える幅で決める。機能は幅で変えず、見せる量だけ変える。切り替えは600・840・1200・1600だけ。安全領域を守る。
- 一覧と詳細の2ペイン：一覧の選択を強調し続け、未選択なら詳細側に空の状態を出す。1ペインになったら戻るボタンを出し、一覧の位置と選択を保つ。変えたペイン幅は覚えておく。
- 主な行き先が5つを超えたら左のナビにする。階層は2段まで。expanded以上は常に見せる。それより狭い幅では、5つまでなら下のタブバー、超えるなら畳んだメニューにする。
- タブは6個まで、名詞1〜2語。見比べる情報をタブで分けない。同じ内容の絞り込みや表示の切り替えはセグメントにする。パンくずは3階層以上のときだけ。

### スマホの形（compact）
- 下のタブバー：行き先は2〜5で、どの画面でも同じ並びで出す。操作のボタンは入れない。高さはsize.tabbar 64＋下の安全領域（viewport-fit=coverとenv(safe-area-inset-bottom)）、面はcolor.material。アイコン24と1語のラベル（caption2）を縦に置き、選択中はcolor.link、塗りのアイコン、太さ600。中身の下の余白と固定の保存ボタンは、その高さだけ上げる。
- 表：探して開くだけなら2行の一覧（1行目は名前と金額、2行目は日付と状態）、列を見比べるなら1列目を固定して横に送る。明細の編集は1件ずつ全画面で行う。
- 横のパネルと入力のあるダイアログは全画面にし、左上に戻るかキャンセル、右上に保存を置く。選ぶだけの操作は下からのシート（約半分の高さ、上の角丸radius.xl）、確認ダイアログは中央のまま。
- ボタンは、1つなら横幅いっぱい、2つなら同じ幅で横に並べる。入りきらなければ縦に積み、主を上にする。画面の中の削除は離して一番下に置く。

## タイポグラフィ
| トークン | 大きさ | 行の高さ | 太さ |
|---|---|---|---|
| type.largeTitle | 34 | 40 | 700 |
| type.title1 | 28 | 36 | 700 |
| type.title2 | 22 | 28 | 700 |
| type.title3 | 20 | 28 | 700 |
| type.headline | 17 | 24 | 600 |
| type.body | 17 | 28 | 400 |
| type.callout | 16 | 24 | 400 |
| type.subhead | 15 | 24 | 400 |
| type.data | 14 | 20 | 400 |
| type.footnote | 13 | 20 | 400 |
| type.caption1 | 12 | 16 | 400 |
| type.caption2 | 11 | 16 | 400 |

- この12個だけ。1画面で3〜5種類まで。太さは400・600・700だけで、強調は太さで付ける。
- type.dataは密度compactの表、入力欄、ボタン専用（列見出しは600）。標準の入力欄はtype.callout。他の5システムがそろって14を業務画面の標準にしているため足した。読み物には使わない。
- 本文はtype.body。ニュースのように情報が密な読み物はtype.subhead。3行以上の文章は行の高さを1段（4）広げてよい。
- 読ませる文章は12以上、11はラベルだけ。画面を詰めたいときは文字を小さくせず、行の高さと余白を詰める。
- 見出しは見出し要素で作り、レベルを飛ばさない。書体はOSの書体（font.text）だけ。数字を縦に比べる所は等幅の数字にする。

## 密度と部品の高さ
| トークン | 標準 | compact | 使いどころ |
|---|---|---|---|
| size.control | 44 | 32 | ボタン、入力欄、選択欄、チップ |
| size.target | 44 | 32 | 押せる範囲の最小 |
| size.row | 44 | 32 | 表の行、列見出し、表の上の操作列。3つを同じ高さにする |
| size.rowEdit | 56 | 40 | 入力欄を含む明細行 |
| radius.control | 999 | 8 | ボタン（入力欄は常に8） |
| size.tabbar | 64 | － | 下のタブバー（安全領域は別に足す） |
| 入力欄の文字 | callout | data | 16より小さいと、iPhoneのSafariが触れたときに画面を拡大する |
| 表とボタンの文字 | subhead | data | |

- 標準が既定。compactは、マウスとキーボードで大量に見比べる・入力する画面（伝票、一覧、設定）だけに使う。HIGもマウスで使うmacOSは標準28・最小20で、32はそれより大きい。
- 指で触る端末（pointer:coarse）では必ず標準に戻す。画面幅だけを理由に密度を変えない。切り替えを利用者に渡せるなら渡す。
- compactでもメニュー、通知、ダイアログ、ログインと公開ページは標準のまま。24の部品と12の文字で詰めない。
- 標準の画面の一部だけを詰めるときはsize.controlCompact 32を使い、押せる範囲は44まで広げる。
- size.icon 16（footnoteとdataの横）・20（本文の横、ボタンの中）・24（ナビ、アイコンだけのボタン）。size.dot 8。アイコンだけの部品には読み上げ用の名前とツールチップを付ける。

## 色・角丸・線
明るい・暗いは端末の設定に従う。切り替えを付けるなら「端末に合わせる・ライト・ダーク」の3つにする。暗いまま固定するのは、読み物など理由があるページだけ。

色はHIGのシステムカラーを役割のトークンで持つ。部品に色の値を直接書かず、テーマは値だけを入れ替える。既存の画面を直すときも、元の配色を残さずこの表に置き換える。

| トークン | 暗い | 明るい | 使いどころ |
|---|---|---|---|
| color.bg | #121214 | #f2f2f7 | ページの背景 |
| color.surface | #1f1f22 | #ffffff | カード、表 |
| color.surfaceSecondary | #2e2e31 | #f2f2f7 | カードの中の面 |
| color.surfaceTertiary | #3a3a3c | #e5e5ea | さらに内側の箱 |
| color.float | #2e2e31 | #ffffff | 浮かぶ面（ダイアログ、シート、メニュー、トースト） |
| color.control | #2e2e31 | #e5e5ea | 副ボタン、チップ、下書きのバッジ。暗いテーマのsurfaceSecondaryと浮かぶ面の上では#3a3a3c |
| color.text | #ffffff | #000000 | 本文、見出し |
| color.textSecondary | rgba(235,235,245,.6) | #5c5c5f | 補足 |
| color.border | rgba(84,84,88,.6) | rgba(60,60,67,.29) | 飾りの区切り線 |
| color.borderStrong | #8e8e93 | #6c6c70 | 入力欄など形を示す輪郭 |
| color.accent | #0091ff | #0088ff | 点、アイコン、グラフの主役 |
| color.focus | #0091ff | #1e6ef4 | フォーカス枠 |
| color.link | #5cb8ff | #1858c3 | リンクと強調の文字、進行中 |
| color.accentFill | #2f6bd8 | #2f6bd8 | 塗りのボタン（文字はcolor.onAccent #ffffff） |
| color.errorFill | #c8323f | #c8323f | 確認ダイアログの削除の最終ボタンだけ（文字は白） |
| color.success | #4ad968 | #006e28 | 完了 |
| color.warning | #ffa056 | #9e4200 | 注意、保留 |
| color.error | #ff6b6f | #ba1124 | エラー、却下 |
| color.*Tint | 各色18%＋surface（errorは15%） | 各色12%＋surface | 選択中、状態の薄い面 |

- 明るいテーマの文字用の4色は、HIGの高コントラスト色に黒を20%足した値。元の値は白の上でしか4.5:1に届かず、灰色の面やホバー中の行で読めなくなるため。補足の#5c5c5fも同じ理由で濃くした。
- 暗いテーマの背景に真っ黒を使わない（白い文字がにじんで見える人がいる）。
- 副ボタンとチップの面にcolor.surfaceSecondaryを使わない（明るいテーマの背景と同じ色）。
- 強調色は青の1つ。緑・橙・赤は状態だけに使う。分類の色が要るときはsystemTeal・Indigo・Purple・Pinkから選ぶ。どれも必ず文字を添える。
- 白い文字をcolor.accentの塗りに乗せない（3.23:1）。塗りはcolor.accentFill（4.98:1）。塗りの青と赤は彩度を下げてある。HIGの高コントラスト用の#1e6ef4と#e9152dは、暗い背景の塗りではキツく見えるので使わない。
- 暗いテーマでは、エラーの小さな文字を#3a3a3cの上と、ホバーする#2e2e31や選択中の面の上に置かない（メニューの「削除」はホバーの面をerrorTintにする）。#3a3a3cのチップの補足は、ホバー中だけcolor.textにする。薄い面（Tint）の上の文字はcolor.textかcolor.linkにする（削除ボタンだけはcolor.error）。
- 本文中のリンクは常に下線、リンクだけの行はホバーとフォーカスで下線。
- カードは枠線を付けず、面の色の差で分ける。区切り線は同じカードの中だけ。線でしか形が分からない部品はcolor.borderStrong。
- radius.sm 4、radius.md 8、radius.lg 12、radius.xl 20、radius.full 999。内側ほど小さくする（カード20、中の面12、箱と入力欄8）。
- stroke.1、stroke.2（フォーカス）、stroke.4（選択中の短い線）。

## 操作の状態（全部品に同じ規則）
| 状態 | 見せ方 |
|---|---|
| 表と一覧の行 | 面の上にcolor.textを、ホバーで8%、押下で16%重ねる |
| 副ボタン、文字だけのボタン、チップ、メニューの項目、選択中の行 | 同じくホバー5%、押下10%（8%では青い文字や補足が4.5:1を割る） |
| 塗りのボタンと削除ボタン | 両方のテーマで黒を、ホバーで8%、押下で16%重ねる（白を重ねると文字の比が下がる）。明るいテーマの削除ボタンは押下も8% |
| フォーカス | stroke.2のcolor.focusを輪郭から2離す。面の色は変えない |
| 選択中 | color.accentTintの面＋チェックか左端のstroke.4の線。色だけで示さない |
| 無効 | 輪郭なし、面はcolor.textの10%、文字とアイコンは38%。ホバーもフォーカスも受けない |
| 読み取り専用 | 背景を透明、輪郭をcolor.borderにし、文字は通常の色のまま。Tabで届き、コピーできる |
| 処理中 | ラベルを「保存中」に変えて回る表示を添え、ボタンの幅を保つ。二重に押せなくする |

- ホバーは、マウスのように重ねられる端末だけに付ける。押下はどの端末でも付ける。
- 重ねる色は1つの部品に1つだけ。選択中の行のホバーは、薄い面の上に重ねる。
- 無効は「条件がそろえば使える」とき、読み取り専用は「読めるが変えられない」とき（承認済み、締め後、他の人が編集中）、非表示は「見る権限がない」とき。業務の値を無効の薄い文字で見せない。

## ボタン
- 塗り（accentFill）は1画面に1つ。次が灰色の面（color.control＋color.link）、最も弱いのが文字だけ。大きさではなく見た目で差を付ける。塗りがない画面があってよい。青と赤の塗りを隣に並べない。
- 画面の中の削除ボタンは薄い赤の面（color.errorTint＋color.errorの文字）にし、主のボタンから離して左に置く。赤の塗りは確認ダイアログの最終ボタンだけ。
- 並びはどの画面でも、主を右端、キャンセルをその左に置く。右寄せ。WPFだけはWindowsの標準ダイアログに合わせ、実行を左、キャンセルを右端にする。1つのアプリの中で混ぜない。
- 横に並べるのは3つまで。4つ目からはメニューに入れ、常に端に置く。
- 承認と却下は両方とも灰色の面にして、画面が判断を誘導しない。
- 送信ボタンは入力が足りなくても無効にしない。押したら足りない欄を示す。無効にするのは送信中だけ。
- ラベルは動詞で、何が起きるかを書く（「伝票を保存」）。「OK」「はい」「送信」だけで済ませない。続きの入力が開くときは「…」を付ける。

### 削除と取り消せない操作
| 影響 | 例 | 対応 |
|---|---|---|
| 小：すぐ戻せる | 下書き、並べ替え | 確認せず実行し、「元に戻す」を出す |
| 中：戻せない、複数件 | 伝票の削除、確定 | 確認ダイアログ |
| 大：作り直しが重い、他にも消える | マスタ、会社データ | 確認ダイアログで対象の名前を入力させる |

- 確認文は、題名で対象を名指しして尋ね（「請求書1024を削除しますか？」）、本文で何が起きるかと戻せるかを書き、題名と同じ動詞のボタンを置く。題名は2行まで、ボタンは3つまで。
- 確認ダイアログでは、消す操作の最終ボタンだけcolor.errorFillにする（確定はaccentFill）。どちらもEnterの既定にせず、最初のフォーカスはキャンセルに置く。HIGは意図した削除を赤くしないが、業務データは戻せず、Enterの連打で消えるのを防ぐため離れる。
- 「削除」は消える、「外す」は一覧から抜けるだけで残る、「クリア」は欄を空に、「元に戻す」は直前の操作を取り消す。会計の確定は削除でなく取消伝票で戻す。

## 選ぶ部品の使い分け
| 場面 | 部品 |
|---|---|
| すぐ反映される入／切 | スイッチ |
| 保存で反映される入／切、複数選択 | チェックボックス（親は一部選択を「−」で示す） |
| 1つだけ選ぶ、2〜5個 | ラジオ（縦並び。危険な選択肢を初期値にしない） |
| 1つだけ選ぶ、6個以上 | 選択欄 |
| 候補が多く探す必要がある、自由入力もある | 検索付きの選択欄（コンボボックス） |
| 表示の切り替え、2〜5個 | セグメント |
| 覚えている日付／曜日を見て選ぶ日付 | 手入力の欄／カレンダー（手入力も残す） |
| 金額、大きく変わる数 | 数字の入力欄。増減ボタンだけにしない |

## フォーム
- 1列に縦に並べる。同じ行に置くのは、関係が強く短い2〜3項目だけ（郵便番号と都道府県、開始と終了）。
- 置き場所：4項目までは確認も兼ねるダイアログ、5項目以上は横のパネル、複雑・長い・段階があるものは専用ページ。2画面分を超えたら見出し付きのカードに分ける。
- ラベルは欄の外の上に常に出す。プレースホルダーに説明や必須情報を書かない。補足は欄の下に置く。
- 必須と任意は少ない方にだけ「（必須）」「（任意）」と書く。全部必須なら冒頭に一文で書く。
- 欄の幅は入る値の長さに合わせ、80・160・240・360・480から選ぶ。広い画面でも全幅に伸ばさない。
- 検証は欄を離れたときと送信したとき。入力の途中（日本語変換中も）では出さない。直ったらすぐ消す。
- エラーは補足文と入れ替えて同じ場所に出し、輪郭をcolor.errorにして、アイコンと文を添える。送信時は全部を一度に示し、最初のエラーの欄へフォーカスを移す。
- 警告は進めるが確認してほしいこと、エラーは直すまで進めないこと。警告では輪郭を変えない。
- 既にわかる値は聞かず、安全な初期値を入れる。単位や通貨は欄の中の端に固定で出す。
- 明細の編集は1件の項目数で選ぶ。5つまでは表の中で、6〜8は行を開いて、9つ以上は横のパネルで編集する。表の中の編集はEnterで確定、Escで取り消し、列幅を動かさない。
- 設定は7項目未満なら分けず、15までは見出しで、それより多ければタブで分ける。即時反映と保存を1画面に混ぜない。

## 表と一覧
- 3つ以上の項目を見比べるなら表、そうでなければ一覧にする。
- 文字は左、数字は右にそろえ、同じ列は小数の桁をそろえて等幅の数字にする。列見出しは中身と同じ側にそろえる。
- 単位は列見出しに書き（「金額（千円）」）、セルに繰り返さない。見出しは短い名詞で、2行まで折り返す。
- 日付、状態、操作、番号の列は折り返さない。長い文字は末尾を省略し、全文をツールチップと詳細で見せる。見出し、ラベル、エラー、金額は省略しない。
- セルの左右は標準16、compact 8。行の区切りは細い線か、横に広い表では1行おきの薄い面。行のホバーは常に付ける。
- 並べ替えできる列には印を薄く常に出し、今の列と向きをはっきり示す。1画面を超える表は列見出しを固定する。
- 行の操作が2つまでなら並べて出し、3つ以上はメニューに入れる。表の上の操作は5つまで、業務の操作→表示の切り替え→更新や設定の順。
- 行を選んだら件数と一括操作を表の上に出し、その間は行ごとの操作を止める。「すべて選択」がページ内か全件かを文字で示す。
- 絞り込み：1条件ならすぐ反映、複数条件や遅い検索は「検索」ボタンで。効いている条件と件数、全解除を常に見せる。検索結果は0件でも件数を出す。
- 1ページに収まるならページ送りを出さない。戻ったときは元の位置と条件に戻す。
- 詳細の開き方：1画面に収まるなら行の下に開く、超えるなら横のパネル、共有や集中作業なら別ページ、次々に見比べるなら2ペイン。

## 状態の表示
| 意味 | 色 | 伝票の例 |
|---|---|---|
| 未着手、下書き | 灰色（color.control） | 下書き |
| 進行中、確認中 | color.link | 承認待ち |
| 完了、承認 | color.success | 承認済み、入金済み |
| 保留、要確認 | color.warning | 差し戻し、期限間近 |
| 却下、失敗、停止 | color.error | 却下、送信失敗 |

- バッジは高さ24、radius.sm、薄い面（Tint）とcolor.borderの細い輪郭（選択中の行でも形が残る）に、状態ごとに形の違うアイコン（16）とcolor.textの文字。文字を色付きにせず、色・形・文字の3つで伝える。
- まとめて示すときは最も重い状態の色にする。対応の要らない状態は文字だけにし、1画面の色付きの状態は5〜6種類まで。

## 伝え方の使い分け
| 場面 | 部品 | 消え方 |
|---|---|---|
| 1つの欄の問題 | 欄の下のエラー | 直ったら消える |
| 画面や区画に関わる問題、送信の失敗 | 区画の一番上の帯 | 解決か閉じるまで残る |
| 目に見えない所で終わった成功 | トースト | 8秒で消えてよい |
| 取り消しなど操作付きの知らせ | トースト | 操作か閉じるまで残る |
| 今決めないと進めないこと | ダイアログ | 答えるまで |
| 製品全体の障害 | 画面最上部の帯を1つ | 解消まで |

- エラーと警告は時間で消さない。結果が画面で見えている操作に成功の知らせを出さない。
- トーストは右上に決め、新しいものを上に、同時に4つまで。ホバーとフォーカス中は時間を止め、同じ内容を元の場所でも確かめられるようにする。
- 帯はエラー、警告、完了、情報の順。1つの知らせに操作は1つ。
- ダイアログからダイアログを開かない。開いたら最初の操作へ、閉じたら元の部品へフォーカスを戻す。入力があれば外側のクリックで閉じず、破棄してよいか尋ねる。

## 待ち時間
| 長さ | 見せ方 |
|---|---|
| 1秒未満 | 何も出さない（ちらつくため）。押した部品だけ反応させる |
| 1〜3秒 | 回る表示。場所はその処理の範囲だけ |
| 3秒超 | 進み具合の棒か「120件中45件を取り込み中」。中止を付ける |
| 数分 | 画面を離れられるようにし、終わったら知らせる |

- 最初の読み込みで形がわかる所は、同じ寸法の骨組みを出す。ボタン、メニュー、ダイアログ、トーストには使わない。
- 再読み込みでは前の内容を残して薄くし、空白に戻さない。

## 空の状態
- 初めて使う：何が入る場所かと最初の操作を1つ。片付いた：完了したと伝えるだけ。検索0件：条件を残し、緩め方と全解除。読めない・権限がない：理由と再試行か頼む先。
- 1〜2文で書き、飾りの大きな絵は置かない。「データがありません」だけで終えない。

## 文言と数字
- 文は「です・ます」で短く、責めず、感嘆符を使わない。同じものは同じ名前で呼び、ボタンの言葉と開く画面の題名をそろえる。ラベル、題名、ボタンに句点を付けない。
- エラー文は「何が起きたか→理由→直し方」。原因がわからなければ作らず、番号は「詳細」に入れる。
  - 悪い例：入力値が無効です。　良い例：納期が受注日より前です。受注日（2026/12/27）以降を入力してください。
- 正しい値がわかるなら直すボタン（「数量を10にする」）、直す場所がわかるなら開くボタン（「品目マスタを表示」）を付ける。
- 数は3桁区切り。金額は「¥1,234」か列見出しに単位。負の数は「-1,234」か「▲1,234」のどちらかに画面全体でそろえる。値がないときは「-」、ゼロは「0」と分ける。
- 日付は表では2026/12/27、文では2026年12月27日、時刻は24時間で14:30、範囲は「〜」。並べ替えや出力は2026-12-27。
- 経過は「たった今→N分前→N時間前」、24時間を超えたら日付。実際の時刻をツールチップで出す。伝票の日付は常に実日付。
- 個人情報や口座は、伏せ字でも元の桁数を保ち、必要な桁だけ見せる。

## グラフ
- 比べるなら棒、推移なら線、値を読むなら表。棒と面は必ず0から始め、線は途中からでもよい。データのない期間をつながない。
- 題名に言いたいことを書く（「11月の粗利は前月比8%減」）。凡例より線や棒のそばに名前を書く。
- 主役の1系列をcolor.accent、ほかをcolor.chartMuted（#8e8e93、surfaceの上だけ）にする。3系列以上を見分けたいときは小さなグラフに分ける。HIGの色を3色並べると、色覚によって青緑と紫が見分けられない。
- 状態の色を系列に使わない。同じデータは画面をまたいで同じ色にする。

## AIが作った内容
- 作った範囲に「AI生成」のラベルを付け、押すと根拠と元データを見られるようにする。飾りやボタンには付けない。
- 登録、送信、削除など外に影響する操作は、実行前に内容を見せて承認か却下を選ばせる。
- 編集、やり直し、AIの値に戻す操作を結果のそばに置く。確からしさは「97%」より「要確認」のように行動で示す。
- 作業中は「請求書と発注書を照合中」のように今の作業を書き、止められるようにする。AIが使えないときの手入力の道を残す。

## 重なり、素材、動き
- 暗いテーマは影を使わず、上の面ほど明るくする。浮かぶもの（ダイアログ、シート、メニュー、トースト）だけにshadow.floatを付ける。明るいテーマは影（0 8px 24px rgba(0,0,0,.16)）、暗いテーマはcolor.borderの細い輪郭。
- 浮かぶ面の中の入力欄はcolor.surfaceのままにする。
- 重なり順はz.sticky 10、z.dropdown 20、z.modal 30、z.toast 40、z.tooltip 50。ダイアログの中のメニューはダイアログの内側で重ねる。幕はrgba(0,0,0,.4)。
- 背景ぼかし（color.material、20px、彩度180%）は固定ナビなど内容に重なる帯だけ。透明度を下げる設定では不透明なsurface。

| トークン | 値 | 使いどころ |
|---|---|---|
| motion.duration.fast | 100ms | ホバー、押下、色、フェード |
| motion.duration.moderate | 150ms | メニューの出入り、出る動き |
| motion.duration.slow | 250ms | パネル、モーダル |
| motion.duration.slower | 400ms | 画面の大部分 |
| motion.easing.standard | cubic-bezier(.2,0,0,1) | 画面の中の移動 |
| motion.easing.enter | cubic-bezier(0,0,0,1) | 入る |
| motion.easing.exit | cubic-bezier(.3,0,1,1) | 出る |

- この表だけを使う。linearは回り続ける表示だけ。出る動きは入る動き以下の長さ、移動は8〜16。弾む動きは使わない。
- 状態や位置の変化を伝えるときだけ動かす。途中で操作し直せるようにし、フォーカスは動きの始まりで移す。
- 動きを減らす設定では、移動・拡大・回転と自動の動きを止め、100msのフェードだけにする。

## アクセシビリティとキーボード
- 文字は4.5:1以上（太字約19以上か24以上は3:1）。部品の輪郭、フォーカス、状態アイコンは3:1以上。ホバー中と選択中、暗い・明るいの両方で満たす。
- 押せる部品はsize.target以上で8以上離す（隙間なく並ぶ表の行とメニューは除く）。
- 色だけで意味を伝えない。文字200%で切れ・重なりがない。横並びは縦に積み替える。画像と図に代わりの文字を付ける。
- 全部キーボードで操作できる。Tabは部品の間、矢印は表・タブ・ラジオ・メニューの中を動く。行を消したら次の行へフォーカスを移す。
- 業務画面の標準キー：F2 編集、F5 更新、F6 ペイン移動、Ctrl+N 新規、Ctrl+S 保存、Ctrl+F 検索、Ctrl+Z 元に戻す、Esc 取り消し。別の意味に使わず、ツールチップかメニューに書く。ブラウザが使うキー（F5、Ctrl+N など）はWebでは上書きしない。
- Windowsのコントラストテーマでは自前の色をやめ、OSの色を組のまま使う（Window／WindowText、Highlight／HighlightText、ButtonFace／ButtonText）。

## 作ったあとのチェックリスト
見た目
1. 余白・gapがすべてspaceの値か。vwやclampが残っていないか。
2. 文字がtypeの組み合わせで、1画面5種類以内、太さが400・600・700だけか。読ませる文章が12以上か。
3. 書体がOSの書体で、見出しのレベルが飛んでいないか。Webはremか。
4. 幅の切り替えが600・840・1200・1600だけで、本文が672以内か。
5. 色がすべて表のトークンで、元の画面の独自の色が残っていないか。強調色が青1つか。
6. 角丸、線、z-index、動きの長さとイージングがトークンの値か。内側ほど角丸が小さいか。
7. 端末の明暗の切り替えに従うか（固定するページは固定したままか）。明るいテーマで副ボタンがカードの外でも見え、暗いテーマで影を使っていないか。

操作
8. ホバー、押下、フォーカス、選択中、無効、読み取り専用の見え方が規則どおりか。
9. 文字4.5:1、輪郭とアイコン3:1を、ホバー中と選択中、両方のテーマで満たすか。
10. 押せる範囲が標準44、compact 32以上か。触る端末でcompactが44に戻り、入力欄の文字が16以上で、ホバーの色が残らないか。スマホで下の固定要素と安全領域が中身に重ならないか。
11. キーボードだけで終えられ、フォーカス枠が見えるか。ダイアログを閉じたあと元に戻るか。
12. 色だけで意味を伝えていないか。アイコンだけの部品に名前があるか。
13. 塗りのボタンが1つで、青と赤の塗りが並んでいないか。並びが規則どおりか。承認と却下が同じ強さか。

業務画面
14. 選択部品が個数と反映の時期に合っているか。
15. ラベルが欄の上に常にあり、検証が欄を離れたときと送信時か。送信ボタンが無言で無効になっていないか。
16. 数字が右そろえで桁がそろい、単位が見出しにあるか。空と0が区別できるか。
17. 状態の色が意味の表どおりで、文字とアイコンがあるか。
18. エラーと警告が時間で消えないか。知らせの部品が場面に合っているか。
19. 削除の確認が影響の大きさに合い、ボタンが題名と同じ動詞か。
20. 待ち時間、空の状態（4種）、エラーの画面が用意されているか。

文言と動き
21. エラー文に直し方があるか。「OK」「無効です」だけになっていないか。
22. 動きを減らす設定で移動・回転・自動の動きが止まり、文字200%で崩れないか。

レビューの報告では、満たさない項目を番号で挙げ、直した値（前→後）を添える。読み物のページでは14〜20のうち当てはまるものだけ見る。画面を実際に見られなかったときは、そう書く。

## CSS変数のひな形
トークン名のドットをハイフンに変え、大文字は残す（color.textSecondary → --color-textSecondary）。文字は大きさ（--fs-*）と行の高さ（--lh-*）に分ける。部品からは変数だけを参照する。

```css
/* 明暗は端末に従う。手動で変えるときは<html data-theme="light">か"dark"。暗いまま固定するページは、color-schemeをdarkだけにし、:root[data-theme=light]の指定を消す */
:root{color-scheme:light dark;
--color-bg:light-dark(#f2f2f7,#121214);--color-surface:light-dark(#ffffff,#1f1f22);--color-surfaceSecondary:light-dark(#f2f2f7,#2e2e31);--color-surfaceTertiary:light-dark(#e5e5ea,#3a3a3c);
--color-float:light-dark(#ffffff,#2e2e31);--color-control:light-dark(#e5e5ea,#2e2e31);
--color-material:light-dark(color-mix(in srgb,#ffffff 72%,transparent),color-mix(in srgb,#1f1f22 72%,transparent));
--color-border:light-dark(rgba(60,60,67,.29),rgba(84,84,88,.6));--color-borderStrong:light-dark(#6c6c70,#8e8e93);
--color-text:light-dark(#000000,#ffffff);--color-textSecondary:light-dark(#5c5c5f,rgba(235,235,245,.6));
--color-accent:light-dark(#0088ff,#0091ff);--color-focus:light-dark(#1e6ef4,#0091ff);--color-link:light-dark(#1858c3,#5cb8ff);--color-accentFill:#2f6bd8;--color-onAccent:#ffffff;--color-errorFill:#c8323f;
--color-success:light-dark(#006e28,#4ad968);--color-warning:light-dark(#9e4200,#ffa056);--color-error:light-dark(#ba1124,#ff6b6f);--color-chartMuted:#8e8e93;
--color-accentTint:light-dark(#e0f1ff,#19344a);--color-successTint:light-dark(#e0f1e6,#27402f);--color-warningTint:light-dark(#f8eae0,#47362b);--color-errorTint:light-dark(#fce3e6,#412a2e);
--state-hover:light-dark(rgba(0,0,0,.08),rgba(255,255,255,.08));--state-press:light-dark(rgba(0,0,0,.16),rgba(255,255,255,.16));--state-controlHover:light-dark(rgba(0,0,0,.05),rgba(255,255,255,.05));--state-controlPress:light-dark(rgba(0,0,0,.1),rgba(255,255,255,.1));
--state-fillHover:rgba(0,0,0,.08);--state-fillPress:rgba(0,0,0,.16);--state-deletePress:light-dark(rgba(0,0,0,.08),rgba(0,0,0,.16));--state-disabledFill:light-dark(rgba(0,0,0,.1),rgba(255,255,255,.1));--state-disabledText:light-dark(rgba(0,0,0,.38),rgba(255,255,255,.38));
--shadow-float:0 8px 24px light-dark(rgba(0,0,0,.16),transparent),0 0 0 1px light-dark(transparent,rgba(84,84,88,.6));
--space-0:0;--space-050:4px;--space-100:8px;--space-150:12px;--space-200:16px;--space-250:20px;--space-300:24px;--space-400:32px;--space-500:40px;--space-600:48px;--space-800:64px;
--font-text:-apple-system,BlinkMacSystemFont,"Hiragino Sans","Noto Sans JP","Yu Gothic UI",system-ui,sans-serif;
--fs-largeTitle:2.125rem;--lh-largeTitle:2.5rem;--fs-title1:1.75rem;--lh-title1:2.25rem;--fs-title2:1.375rem;--lh-title2:1.75rem;--fs-title3:1.25rem;--lh-title3:1.75rem;
--fs-headline:1.0625rem;--lh-headline:1.5rem;--fs-body:1.0625rem;--lh-body:1.75rem;--fs-callout:1rem;--lh-callout:1.5rem;--fs-subhead:.9375rem;--lh-subhead:1.5rem;--fs-data:.875rem;--lh-data:1.25rem;
--fs-footnote:.8125rem;--lh-footnote:1.25rem;--fs-caption1:.75rem;--lh-caption1:1rem;--fs-caption2:.6875rem;--lh-caption2:1rem;
--radius-sm:4px;--radius-md:8px;--radius-lg:12px;--radius-xl:20px;--radius-full:999px;
--stroke-1:1px;--stroke-2:2px;--stroke-4:4px;
--size-target:44px;--size-control:44px;--size-controlCompact:32px;--size-row:44px;--size-rowEdit:56px;--size-tabbar:64px;--radius-control:999px;--cell-pad:var(--space-200);
--fs-control:var(--fs-subhead);--lh-control:var(--lh-subhead);--fs-input:var(--fs-callout);--lh-input:var(--lh-callout);
--size-icon-sm:16px;--size-icon-md:20px;--size-icon-lg:24px;--size-dot:8px;
--width-readable:672px;--width-content:720px;--width-max:1296px;--width-nav:256px;--width-pane:360px;--width-panel:400px;--width-dialog-sm:400px;--width-dialog-md:600px;--width-dialog-lg:800px;
--z-sticky:10;--z-dropdown:20;--z-modal:30;--z-toast:40;--z-tooltip:50;
--motion-duration-fast:100ms;--motion-duration-moderate:150ms;--motion-duration-slow:250ms;--motion-duration-slower:400ms;
--motion-easing-standard:cubic-bezier(.2,0,0,1);--motion-easing-enter:cubic-bezier(0,0,0,1);--motion-easing-exit:cubic-bezier(.3,0,1,1);
--margin:var(--space-200);--card-pad:var(--space-200);--section-gap:var(--space-400)}
@media(min-width:600px){:root{--margin:var(--space-300);--card-pad:var(--space-300);--section-gap:var(--space-500)}}
@media(min-width:840px){:root{--margin:var(--space-400)}}
:root[data-theme=light]{color-scheme:light}:root[data-theme=dark]{color-scheme:dark}
html{-webkit-text-size-adjust:100%;-webkit-tap-highlight-color:transparent}
/* 密度：画面か区画にdata-density="compact"。触る端末では標準のまま。ダイアログと通知は標準にするので区画の外（body直下）に置く */
@media not all and (pointer:coarse){[data-density=compact]{--size-target:32px;--size-control:32px;--size-row:32px;--size-rowEdit:40px;--radius-control:8px;--cell-pad:var(--space-100);--fs-control:var(--fs-data);--lh-control:var(--lh-data);--fs-input:var(--fs-data);--lh-input:var(--lh-data)}}
/* 面：浮かぶものに.float、カードの中の面に.insetを付けると、中の副ボタンが一段明るくなる */
.float{background-color:var(--color-float);box-shadow:var(--shadow-float)}.inset{background-color:var(--color-surfaceSecondary)}.float,.inset{--color-control:var(--color-surfaceTertiary)}
.btn,.chip{background-color:var(--color-control)}.btn{color:var(--color-link)}.btn-text{background-color:transparent}
.btn-fill{background-color:var(--color-accentFill);color:var(--color-onAccent)}.btn-errorFill{background-color:var(--color-errorFill);color:var(--color-onAccent)}.btn-delete{background-color:var(--color-errorTint);color:var(--color-error)}
input,select,textarea{font-size:var(--fs-input);line-height:var(--lh-input)}
/* 状態：重ねる色だけを変える。部品の面はbackgroundでなくbackground-colorで書く。無効だけは部品の色に負けないよう:whereで包まない。処理中（aria-busy）は元の色のまま。iPhoneで押下を出すには<body ontouchstart=""> */
@media(hover:hover){
:where(.row-hover):hover{background-image:linear-gradient(var(--state-hover),var(--state-hover))}
:where(button,.btn,.chip,[role=option],[role=menuitem],.row-hover[aria-selected=true]):hover{background-image:linear-gradient(var(--state-controlHover),var(--state-controlHover))}
:where(.btn-fill,.btn-errorFill,.btn-delete):hover{background-image:linear-gradient(var(--state-fillHover),var(--state-fillHover))}}
:where(.row-hover):active{background-image:linear-gradient(var(--state-press),var(--state-press))}
:where(button,.btn,.chip,[role=option],[role=menuitem],.row-hover[aria-selected=true]):active{background-image:linear-gradient(var(--state-controlPress),var(--state-controlPress))}
:where(.btn-fill,.btn-errorFill):active{background-image:linear-gradient(var(--state-fillPress),var(--state-fillPress))}
:where(.btn-delete):active{background-image:linear-gradient(var(--state-deletePress),var(--state-deletePress))}
:is(button,input,select,textarea):disabled:not([aria-busy=true]){background:var(--state-disabledFill);border-color:transparent;color:var(--state-disabledText);cursor:not-allowed}
:where(input,textarea)[readonly]:not(:disabled){background:transparent;border-color:var(--color-border)}
:focus-visible{outline:var(--stroke-2) solid var(--color-focus);outline-offset:2px}
.num{text-align:right;font-variant-numeric:tabular-nums}
/* 横に送る表 */
.table-scroll{overflow-x:auto}:where(.table-scroll tr){background-color:var(--color-surface)}.table-scroll :is(th,td):first-child{position:sticky;left:0;background:inherit}
@media(prefers-reduced-motion:reduce){:root{--motion-duration-moderate:100ms;--motion-duration-slow:100ms;--motion-duration-slower:100ms}}
@media(forced-colors:active){:focus-visible{outline-color:Highlight}[aria-selected=true]{forced-color-adjust:none;background:Highlight;color:HighlightText}}
```

動きを減らす設定では、長さを縮めるだけでなく、部品側のtransformの動きと自動の動きも外す。light-dark()はSafari 17.5、Chrome 123、Firefox 120から。古いブラウザには@media(prefers-color-scheme:light)で書き分ける。

## WPF ResourceDictionaryのひな形
キーはトークン名と同じ。数値はDIPなのでpxと同じ数字を使う。色は#AARRGGBB（透明度が先頭）。色は暗い・明るいで2ファイルに分け、同じキーをDynamicResourceで参照する。ただしテンプレートやスタイルの中のStoryboardではDynamicResourceが使えないので、動きの値はStaticResourceで参照する。下は暗いテーマとcompact密度の例。

```xml
<ResourceDictionary xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
                    xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
                    xmlns:sys="clr-namespace:System;assembly=mscorlib">
  <!-- 色（暗い）。残りの色も全部、CSSの暗い値に#FFを付けて同じ書き方で足す -->
  <SolidColorBrush x:Key="color.bg" Color="#FF121214"/>
  <SolidColorBrush x:Key="color.border" Color="#99545458"/>
  <SolidColorBrush x:Key="color.textSecondary" Color="#99EBEBF5"/>
  <!-- 状態（明るいテーマは FFFFFF を 000000 に。fillHover と fillPress は共通、deletePress は #14000000） -->
  <SolidColorBrush x:Key="state.hover" Color="#14FFFFFF"/>
  <SolidColorBrush x:Key="state.press" Color="#29FFFFFF"/>
  <SolidColorBrush x:Key="state.controlHover" Color="#0DFFFFFF"/>
  <SolidColorBrush x:Key="state.controlPress" Color="#1AFFFFFF"/>
  <SolidColorBrush x:Key="state.disabledFill" Color="#1AFFFFFF"/>
  <SolidColorBrush x:Key="state.disabledText" Color="#61FFFFFF"/>
  <SolidColorBrush x:Key="state.fillHover" Color="#14000000"/>
  <SolidColorBrush x:Key="state.fillPress" Color="#29000000"/>
  <SolidColorBrush x:Key="state.deletePress" Color="#29000000"/>

  <Thickness x:Key="padding.card">16</Thickness>
  <Thickness x:Key="padding.control">16,0,16,0</Thickness>

  <FontFamily x:Key="font.text">Yu Gothic UI, Segoe UI</FontFamily>
  <sys:Double x:Key="type.data.size">14</sys:Double>
  <sys:Double x:Key="type.data.lineHeight">20</sys:Double>

  <!-- 密度compact（標準は 44 / 44 / 56 / 999 / 16,0） -->
  <sys:Double x:Key="size.control">32</sys:Double>
  <sys:Double x:Key="size.row">32</sys:Double>
  <sys:Double x:Key="size.rowEdit">40</sys:Double>
  <CornerRadius x:Key="radius.control">8</CornerRadius>
  <Thickness x:Key="padding.cell">8,0,8,0</Thickness>

  <CornerRadius x:Key="radius.md">8</CornerRadius>
  <CornerRadius x:Key="radius.lg">12</CornerRadius>
  <CornerRadius x:Key="radius.xl">20</CornerRadius>
  <sys:Double x:Key="stroke.1">1</sys:Double>

  <Duration x:Key="motion.duration.fast">0:0:0.1</Duration>
  <Duration x:Key="motion.duration.moderate">0:0:0.15</Duration>
  <Duration x:Key="motion.duration.slow">0:0:0.25</Duration>
  <Duration x:Key="motion.duration.slower">0:0:0.4</Duration>
  <KeySpline x:Key="motion.easing.standard">0.2,0 0,1</KeySpline>
  <KeySpline x:Key="motion.easing.enter">0,0 0,1</KeySpline>
  <KeySpline x:Key="motion.easing.exit">0.3,0 1,1</KeySpline>
</ResourceDictionary>
```

- 省いたspace、type、radiusと明るいテーマの色も、表とCSSの値から同じ書き方で足す（明るいborderは#4A3C3C43）。
- 端末の明暗に従う：HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\PersonalizeのAppsUseLightTheme（0が暗い）を読み、WM_SETTINGCHANGE（"ImmersiveColorSet"）で色の辞書を差し替える。
- 浮かぶ面のResourcesでは、color.controlをcolor.surfaceTertiaryの値で上書きする。暗いテーマは影の代わりにcolor.borderの輪郭1を付ける。
- 状態は、テンプレートの面と文字の間に重ね用のBorderを1枚置き、IsMouseOverとIsPressedでBackgroundをstate.*に替える。元の面の色は変えない。
- DataGridはRowHeightとColumnHeaderHeightにsize.rowを使う。数字の列はTextAlignment="Right"とTypography.NumeralAlignment="Tabular"。
- フォーカス枠はFocusVisualStyleで、Margin -4、太さ2、color.focus。キャンセルにIsCancelを付け、取り消せない操作では実行ボタンにIsDefaultを付けない。
- SystemParameters.HighContrastがtrueなら、色のキーをSystemColorsの値に差し替えた3つ目の辞書を使う。
- 行の高さはLineStackingStrategy="BlockLineHeight"と組で使う。背景ぼかしは標準の仕組みがないので不透明なcolor.surfaceにする。
- SystemParameters.ClientAreaAnimationがfalseなら動きを減らす設定と見なす。

## 値の出どころ
- 公式ページの値：状態の8%と無効の10%・38%、ペイン360・412（Material 3）、1秒・3秒とトースト4件（Fluent 2）、行と欄の32・40、検証の時期、削除の3段階（Carbon）、8秒、ダイアログ幅、バッジの輪郭（Atlassian）、明細と設定の項目数（Ant Design。明細の頁は開発中の表記あり）、macOSの28・20、ラジオ5個、タブ6個、主を上に積むこと、シートの高さ（HIG）。
- この仕様で決めた値：行の押下16%（Material 3は10%と波紋。波紋を使わないので一段濃くした）、ボタンのホバー5%、明るいテーマの文字の黒20%と補足#5c5c5f、塗りの青#2f6bd8と赤#c8323f、暗いテーマの背景と面（#121214・#1f1f22・#2e2e31。HIGは黒が土台だが、Material 3、Carbonなど4システムに合わせた）とエラーの文字#ff6b6f、下のタブバーの2〜5個と高さ64、スマホの表の3つの見せ方、行44・56、欄の幅の丸め、列見出しの固定、検索0件で条件を残すこと、日付と負の数の書き方。公式の値として引用しない。
- HIGは背景と文字の色、動きの長さを数値で公開していない。明るい背景と文字は公開の一覧（sarunw.com）、動きは他の4システムで重なる値から採った。入力欄の16はiPhoneのSafariの動きに合わせた値。