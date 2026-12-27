# WPFのひな形（ResourceDictionary）
値の正はSKILL.mdの表。書式だけ確かめてあり、実際には動かしていない。

キーはトークン名と同じ。数値はDIPなのでpxと同じ数字を使う。色は#AARRGGBB（透明度が先頭）。色は暗い・明るいで2ファイルに分け、同じキーをDynamicResourceで参照する。ただしテンプレートやスタイルの中のStoryboardではDynamicResourceが使えないので、動きの値はStaticResourceで参照する。下は暗いテーマとcompact密度の例。

```xml
<ResourceDictionary xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
                    xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
                    xmlns:sys="clr-namespace:System;assembly=mscorlib">
  <!-- 色（暗い）。明るいテーマは別のファイルに、同じキーで明るい値を書く -->
  <SolidColorBrush x:Key="color.bg" Color="#FF121214"/>
  <SolidColorBrush x:Key="color.surface" Color="#FF1F1F22"/>
  <SolidColorBrush x:Key="color.surfaceSecondary" Color="#FF2E2E31"/>
  <SolidColorBrush x:Key="color.surfaceTertiary" Color="#FF3A3A3C"/>
  <SolidColorBrush x:Key="color.float" Color="#FF2E2E31"/>
  <SolidColorBrush x:Key="color.control" Color="#FF2E2E31"/>
  <SolidColorBrush x:Key="color.text" Color="#FFFFFFFF"/>
  <SolidColorBrush x:Key="color.borderStrong" Color="#FF8E8E93"/>
  <SolidColorBrush x:Key="color.accent" Color="#FF0091FF"/>
  <SolidColorBrush x:Key="color.focus" Color="#FF0091FF"/>
  <SolidColorBrush x:Key="color.link" Color="#FF5CB8FF"/>
  <SolidColorBrush x:Key="color.accentFill" Color="#FF2F6BD8"/>
  <SolidColorBrush x:Key="color.errorFill" Color="#FFC8323F"/>
  <SolidColorBrush x:Key="color.success" Color="#FF4AD968"/>
  <SolidColorBrush x:Key="color.warning" Color="#FFFFA056"/>
  <SolidColorBrush x:Key="color.error" Color="#FFFF6B6F"/>
  <SolidColorBrush x:Key="color.onAccent" Color="#FFFFFFFF"/>
  <SolidColorBrush x:Key="color.chart2" Color="#FF8757CC"/>
  <SolidColorBrush x:Key="color.chart3" Color="#FFC02F8B"/>
  <SolidColorBrush x:Key="color.chartMuted" Color="#FF8E8E93"/>
  <SolidColorBrush x:Key="color.accentTint" Color="#FF193349"/>
  <SolidColorBrush x:Key="color.successTint" Color="#FF27402F"/>
  <SolidColorBrush x:Key="color.warningTint" Color="#FF47362B"/>
  <SolidColorBrush x:Key="color.errorTint" Color="#FF412A2E"/>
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

- 省いたspace、type、radius、widthと明るいテーマの色も、表とCSSの値から同じ書き方で足す（明るいborderは#4A3C3C43）。
- 端末の明暗に従う：HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\PersonalizeのAppsUseLightTheme（0が暗い）を読み、WM_SETTINGCHANGE（"ImmersiveColorSet"）で色の辞書を差し替える。
- 浮かぶ面のResourcesでは、color.controlをcolor.surfaceTertiaryの値で上書きする。暗いテーマは影の代わりにcolor.borderの輪郭1を付ける。
- 状態は、テンプレートの面と文字の間に重ね用のBorderを1枚置き、IsMouseOverとIsPressedでBackgroundをstate.*に替える。元の面の色は変えない。
- DataGridはRowHeightとColumnHeaderHeightにsize.rowを使う。数字の列はTextAlignment="Right"とTypography.NumeralAlignment="Tabular"。
- フォーカス枠はFocusVisualStyleで、Margin -4、太さ2、color.focus。キャンセルにIsCancelを付け、取り消せない操作では実行ボタンにIsDefaultを付けない。
- SystemParameters.HighContrastがtrueなら、色のキーをSystemColorsの値に差し替えた3つ目の辞書を使う。
- 行の高さはLineStackingStrategy="BlockLineHeight"と組で使う。背景ぼかしは標準の仕組みがないので不透明なcolor.surfaceにする。
- SystemParameters.ClientAreaAnimationがfalseなら動きを減らす設定と見なす。
- ツリーはTreeView（ItemsPanelにVirtualizingStackPanel）、折りたたみはExpander、段階と履歴はItemsControlのDataTemplateで作る。ツールチップはToolTipService.InitialShowDelay="250"、ShowsToolTipOnKeyboardFocus="True"、MaxWidth 240。
- 印刷はPrintDialogとDocumentPaginator（FixedDocumentかFlowDocument）を使う。用紙と部数はPrintDialogに任せ、列見出しの繰り返しとページ番号はDocumentPaginatorで描く。
- グラフの部品は、既定の色の並びと影を消し、color.accent、chart2、chart3、chartMutedを順に割り当てる。明るいテーマのchart2とchart3は表の値を使う。
- 同時編集はrowversionの列で比べる。Excelからの貼り付けは、DataGridのCtrl+VでClipboardのタブ区切りの文字を読み、列の順に入れる。
