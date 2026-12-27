# CSSのひな形
値の正はSKILL.mdの表。変数を変えるときは、先に表を直す。

## 目次
- CSS変数のひな形（変数、密度、面、状態、横に送る表）
- 部品のCSS（タブバー、添付、ステップ、ツリー、履歴、メニュー、ツールチップ、折りたたみ、タグとチップ、件数、項目と値、数字のカード、グラフ、ダッシュボード、カード、印刷）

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
--color-success:light-dark(#006e28,#4ad968);--color-warning:light-dark(#9e4200,#ffa056);--color-error:light-dark(#ba1124,#ff6b6f);--color-chart2:light-dark(#6b2fa8,#8757cc);--color-chart3:light-dark(#b8327f,#c02f8b);--color-chartMuted:#8e8e93;
--chart-seq-1:light-dark(#7fb8f5,#1d5a9e);--chart-seq-2:light-dark(#4b9bee,#2374c9);--chart-seq-3:light-dark(#1f7fe0,#3d92ee);--chart-seq-4:light-dark(#1660b3,#74b4fb);--chart-seq-5:light-dark(#0f4483,#acd3ff);
--color-accentTint:light-dark(#e0f1ff,#193349);--color-successTint:light-dark(#e0f1e6,#27402f);--color-warningTint:light-dark(#f8eae0,#47362b);--color-errorTint:light-dark(#fce3e6,#412a2e);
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
--size-target:44px;--size-control:44px;--size-controlCompact:32px;--size-row:44px;--size-rowEdit:56px;--size-tabbar:64px;--size-header:56px;--size-avatar-sm:24px;--size-avatar-md:32px;--radius-control:999px;--cell-pad:var(--space-200);
--fs-control:var(--fs-subhead);--lh-control:var(--lh-subhead);--fs-input:var(--fs-callout);--lh-input:var(--lh-callout);
--size-icon-sm:16px;--size-icon-md:20px;--size-icon-lg:24px;--size-dot:8px;
--width-readable:672px;--width-content:720px;--width-max:1296px;--width-nav:256px;--width-pane:360px;--width-panel:400px;--width-menu-min:192px;--width-menu-max:320px;--width-tooltip:240px;--width-popover:320px;--width-dialog-sm:400px;--width-dialog-md:600px;--width-dialog-lg:800px;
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

## 部品のCSS
使うものだけを写す。上の変数が必要。HTMLの形はコメントに書いた。

```css
/* 下のタブバー：<nav class="tabbar"><a aria-current="page">… 。幅840以上では出さない */
.tabbar{position:fixed;inset:auto 0 0;z-index:var(--z-sticky);display:flex;padding-bottom:env(safe-area-inset-bottom,0px);background-color:var(--color-material);-webkit-backdrop-filter:blur(20px) saturate(180%);backdrop-filter:blur(20px) saturate(180%);border-top:var(--stroke-1) solid var(--color-border)}
.tabbar a{flex:1;display:grid;align-content:center;justify-items:center;gap:var(--space-050);min-height:var(--size-tabbar);font-size:var(--fs-caption2);line-height:var(--lh-caption2);color:var(--color-textSecondary);text-decoration:none}.tabbar [aria-current=page]{color:var(--color-link);font-weight:600}
@media(min-width:840px){.tabbar{display:none}}@media(max-width:839px){body:has(.tabbar){padding-bottom:calc(var(--size-tabbar) + env(safe-area-inset-bottom,0px) + var(--space-300))}}
/* 添付：<label class="drop">（中にinput type=file）、<ul class="files"><li>名前 大きさ ボタン。重ねている間は.over */
.drop{display:grid;place-content:center;justify-items:center;gap:var(--space-050);min-height:96px;padding:var(--space-200);border:var(--stroke-1) dashed var(--color-borderStrong);border-radius:var(--radius-lg);text-align:center;cursor:pointer}.drop:focus-within{outline:var(--stroke-2) solid var(--color-focus);outline-offset:2px}.drop.over{background-color:var(--color-accentTint);border:var(--stroke-2) solid var(--color-accent)}
.files{display:grid;gap:var(--space-100);margin:0;padding:0;list-style:none}.files li{display:grid;grid-template-columns:var(--size-icon-md) minmax(0,1fr) auto;align-items:center;gap:0 var(--space-100);min-height:var(--size-control);padding:var(--space-050) 0 var(--space-050) var(--space-150);border-radius:var(--radius-md);background-color:var(--color-surfaceSecondary)}
.mid{display:flex;min-width:0}.mid>:first-child{overflow:hidden;text-overflow:ellipsis;white-space:nowrap}.mid>:last-child{flex:none;white-space:pre}/* 途中の省略：<span class="mid"><span>見積書_青葉商事_</span><span>1027.pdf</span></span> */
.meter{height:var(--space-050);border-radius:var(--radius-full);background-color:var(--color-surfaceTertiary);overflow:hidden}.meter>i{display:block;height:100%;background-color:var(--color-accent)}
/* 段階：<ol class="steps"><li class="done|now|err"><i>印</i><span>名前</span>。縦は.v */
.steps{display:flex;margin:0;padding:0;list-style:none;font-size:var(--fs-footnote);line-height:var(--lh-footnote)}.steps li{flex:1;display:grid;grid-template-columns:auto 1fr;align-items:center;gap:var(--space-050) var(--space-100);color:var(--color-textSecondary)}.steps li>i{color:var(--color-borderStrong);display:grid}.steps li::after{content:"";height:var(--stroke-2);margin-right:var(--space-100);background-color:var(--color-border)}.steps li:last-child{flex:none}.steps li:last-child::after{display:none}.steps span{grid-row:2;grid-column:1/-1}
.steps .done{color:var(--color-text)}.steps .now{color:var(--color-text);font-weight:600}.steps :is(.done,.now)>i{color:var(--color-link)}.steps .done::after{background-color:var(--color-link)}.steps .err>i{color:var(--color-error)}
.steps.v{display:grid}.steps.v li{grid-template-rows:auto minmax(var(--space-200),1fr);align-items:start}.steps.v span{grid-row:1/3;grid-column:2;padding-bottom:var(--space-200)}.steps.v li:last-child{grid-template-rows:auto}.steps.v li:last-child span{padding-bottom:0}.steps.v li::after{grid-row:2;grid-column:1;justify-self:center;width:var(--stroke-2);height:100%;margin:0}
/* ツリー：<ul class="tree" role="tree"><li role="treeitem" aria-expanded aria-selected><div class="row-hover">。段は--d */
.tree,.tree ul{margin:0;padding:0;list-style:none}.tree li>div{display:flex;align-items:center;gap:var(--space-100);min-height:var(--size-row);padding-left:calc(var(--d,0)*var(--space-200) + var(--space-100));padding-right:var(--space-150)}.tree button{display:grid;place-items:center;flex:none;width:var(--space-300);align-self:stretch;border:0;background-color:transparent;color:var(--color-textSecondary)}.tree [aria-expanded=true]>div>button svg{transform:rotate(90deg)}.tree [aria-expanded=false]>ul{display:none}.tree [aria-selected=true]>div{background-color:var(--color-accentTint);box-shadow:inset var(--stroke-4) 0 0 var(--color-accent)}
/* 履歴：<ol class="log"><li><i>印</i><div>。コメントは<article class="cmt"><span class="av">青</span><div> */
.log{margin:0;padding:0;list-style:none}.log li{display:grid;grid-template-columns:var(--size-icon-md) minmax(0,1fr);gap:0 var(--space-150);position:relative;padding-bottom:var(--space-250)}.log li>i{display:grid;place-items:center;height:var(--lh-subhead)}.log li:not(:last-child)::before{content:"";position:absolute;left:calc(var(--size-icon-md)/2);top:var(--lh-subhead);bottom:0;border-left:var(--stroke-1) solid var(--color-border)}
.cmt{display:grid;grid-template-columns:var(--size-avatar-md) minmax(0,1fr);gap:var(--space-150)}.cmt .cmt{margin-top:var(--space-200)}.av{display:grid;place-items:center;width:var(--size-avatar-md);height:var(--size-avatar-md);border-radius:var(--radius-full);background-color:var(--color-accentTint);color:var(--color-text);font-size:var(--fs-footnote);font-weight:600}.av.org{border-radius:var(--radius-md)}
/* メニュー：<div class="menu float" role="menu">。ツールチップは<span class="tip float" role="tooltip"> */
.menu{min-width:var(--width-menu-min);max-width:var(--width-menu-max);padding:var(--space-050);border-radius:var(--radius-lg)}.menu [role=menuitem]{display:flex;align-items:center;gap:var(--space-150);width:100%;min-height:var(--size-control);padding:0 var(--space-150);border:0;border-radius:var(--radius-md);background-color:transparent;color:var(--color-text);font:inherit;text-align:left}.menu [role=menuitem] kbd{margin-left:auto;font:inherit;color:var(--color-textSecondary)}.menu [role=separator]{height:var(--stroke-1);margin:var(--space-050) 0;background-color:var(--color-border)}.menu .danger{color:var(--color-error)}@media(hover:hover){.menu .danger:hover{background-color:var(--color-errorTint);background-image:none}.menu [role=menuitem]:hover kbd{color:var(--color-text)}}
.tip{max-width:var(--width-tooltip);padding:var(--space-050) var(--space-100);border-radius:var(--radius-md);font-size:var(--fs-footnote);line-height:var(--lh-footnote);color:var(--color-text)}
/* 折りたたみ：<details class="fold"><summary>見出し<span>要約</span></summary> */
.fold{border-bottom:var(--stroke-1) solid var(--color-border)}.fold summary{display:flex;align-items:center;gap:var(--space-150);min-height:var(--size-control);font-weight:600;cursor:pointer;list-style:none}.fold summary::-webkit-details-marker{display:none}.fold summary span{font-weight:400;color:var(--color-textSecondary)}.fold summary::after{content:"";margin-left:auto;margin-right:var(--space-050);width:8px;height:8px;border:solid var(--color-textSecondary);border-width:0 2px 2px 0;transform:translateY(-2px) rotate(45deg)}.fold[open] summary::after{transform:translateY(2px) rotate(-135deg)}.fold[open]{padding-bottom:var(--space-200)}
/* タグ（見るだけ）と件数：<span class="tag">。チップ（押す、外す）：<button class="chip" aria-pressed>、<span class="chip">名前<button class="x" aria-label="…を外す">×</button></span> */
.tag,.chip{display:inline-flex;align-items:center;gap:var(--space-050);border:0;border-radius:var(--radius-full);background-color:var(--color-control);color:var(--color-text);font-size:var(--fs-footnote);line-height:var(--lh-footnote);white-space:nowrap}.tag{min-height:var(--space-300);padding:0 var(--space-100)}.chip{min-height:var(--size-control);padding:0 var(--space-150)}.chip[aria-pressed=true]{background-color:var(--color-accentTint);box-shadow:inset 0 0 0 var(--stroke-1) var(--color-accent)}.chip .x{position:relative;display:grid;place-items:center;width:var(--space-300);height:var(--space-300);padding:0;margin-right:calc(var(--space-050)*-1);border:0;border-radius:var(--radius-full);background-color:transparent;color:inherit}.chip .x::after{content:"";position:absolute;inset:50%;width:var(--size-target);height:var(--size-target);transform:translate(-50%,-50%)}
.count{display:inline-grid;place-items:center;min-width:20px;height:20px;padding:0 var(--space-050);border-radius:var(--radius-full);background-color:var(--color-errorFill);color:var(--color-onAccent);font-size:var(--fs-caption2);font-weight:600}
/* 項目と値：<dl class="desc"><div><dt><dd>（長い値は.full）。数字のカード：<div class="card stat"><span>項目名</span><b>1,234<small>万円</small></b><span>前月比</span> */
.desc{display:grid;gap:var(--space-200) var(--space-300);margin:0}@media(min-width:600px){.desc{grid-template-columns:repeat(2,minmax(0,1fr))}}@media(min-width:840px){.desc{grid-template-columns:repeat(3,minmax(0,1fr))}}.desc .full{grid-column:1/-1}.desc dt{font-size:var(--fs-footnote);line-height:var(--lh-footnote);color:var(--color-textSecondary)}.desc dd{margin:0;overflow-wrap:anywhere}
.stat{display:grid;gap:var(--space-050);font-size:var(--fs-footnote);line-height:var(--lh-footnote)}.stat b{font-size:var(--fs-title1);line-height:var(--lh-title1);font-variant-numeric:tabular-nums}.stat small{margin-left:var(--space-050);font-size:var(--fs-subhead);font-weight:600}
/* グラフ：<svg class="chart" role="img" aria-label="要約">。系列の色は.s1〜.s3、その他と前年は.sm。棒は<path class="bar">で値の側だけ角丸 */
.chart{display:block;width:100%;height:auto;overflow:visible}.chart:focus:not(:focus-visible){outline:none}.card>.chart{margin-top:auto}.chart text{fill:var(--color-textSecondary);font-size:var(--fs-caption1);font-family:inherit}.chart .val{fill:var(--color-text);font-weight:600}.chart .land{font-weight:600}
.s1{--c:var(--color-accent)}.s2{--c:var(--color-chart2)}.s3{--c:var(--color-chart3)}.sm{--c:var(--color-chartMuted)}
.chart .grid{stroke:var(--color-border)}.chart .zero{stroke:var(--color-borderStrong)}.chart .bar{fill:var(--c)}.chart .soft{fill:none;stroke:var(--c);stroke-width:1.5;stroke-dasharray:4 3}.chart .line{fill:none;stroke:var(--c);stroke-width:2;stroke-linejoin:round;stroke-linecap:round}.chart .fore{stroke-dasharray:2 5}.chart .dot{fill:var(--c);stroke:var(--color-surface);stroke-width:2}.chart .wash{fill:var(--c);opacity:.1}.chart .plan{stroke:var(--color-text);stroke-width:2}.chart .goal{stroke:var(--color-textSecondary);stroke-width:1.5;stroke-dasharray:6 4}.chart .hair{stroke:var(--color-borderStrong)}
.legend{display:flex;flex-wrap:wrap;gap:var(--space-050) var(--space-200);margin:0;padding:0;list-style:none;font-size:var(--fs-footnote);line-height:var(--lh-footnote);color:var(--color-textSecondary)}.legend li{display:flex;align-items:center;gap:var(--space-100)}.legend i{width:12px;height:12px;border-radius:2px;background-color:var(--c)}.legend i.ln{height:2px;border-radius:1px}
/* 内訳の1本の帯：<div class="split"><i class="s1" style="flex:46">。横棒の一覧：<ol class="bars"><li><span>名前</span><i style="--v:.72"></i><b>値</b>（--vは最大を1とした割合） */
.split{display:flex;gap:2px}.split i{height:16px;min-width:2px;background-color:var(--c)}.split i:first-child{border-radius:4px 0 0 4px}.split i:last-child{border-radius:0 4px 4px 0}
.bars{display:grid;grid-template-columns:minmax(0,max-content) 1fr;gap:var(--space-150);margin:0;padding:0;list-style:none}.bars li{display:grid;grid-column:1/-1;grid-template-columns:subgrid;align-items:center}.bars li>div{display:flex;align-items:center;gap:var(--space-100)}.bars i{flex:none;width:calc(var(--v)*(100% - 72px));min-width:2px;height:16px;border-radius:0 4px 4px 0;background-color:var(--c,var(--color-accent))}.bars b{font-weight:600;font-variant-numeric:tabular-nums;white-space:nowrap}
/* ダッシュボード：<div class="dash"><section class="card w8">。幅はw3 w4 w6 w8 w12 */
.dash{display:grid;grid-template-columns:repeat(12,minmax(0,1fr));gap:var(--space-200)}.dash>*{grid-column:span 12;min-width:0}@media(max-width:599px){.dash>.w3{grid-column:span 6}}@media(min-width:600px){.dash>:is(.w3,.w4,.w6){grid-column:span 6}}@media(min-width:840px){.dash>.w3{grid-column:span 3}.dash>.w4{grid-column:span 4}.dash>.w8{grid-column:span 8}}
/* カード：<section class="card"><header><h2>見出し</h2><a>リンクか…</a></header>中身<footer>。押せるカードは<a class="card card-link">、選べるカードは<label class="card card-pick"><input type="radio"> */
.card{display:flex;flex-direction:column;gap:var(--space-150);min-width:0;padding:var(--card-pad);border-radius:var(--radius-xl);background-color:var(--color-surface);color:var(--color-text)}.card>header{display:flex;align-items:flex-start;justify-content:space-between;gap:var(--space-150)}.card h2{margin:0;font-size:var(--fs-headline);line-height:var(--lh-headline);font-weight:600}.card>footer{display:flex;flex-wrap:wrap;align-items:center;gap:var(--space-100) var(--space-200);margin-top:auto;font-size:var(--fs-footnote);line-height:var(--lh-footnote);color:var(--color-textSecondary)}
.card-link,.card-pick{box-shadow:inset 0 0 0 var(--stroke-1) var(--color-border);text-decoration:none;cursor:pointer}@media(hover:hover){:is(.card-link,.card-pick):hover{background-image:linear-gradient(var(--state-hover),var(--state-hover))}.card-pick:has(:checked):hover{background-image:linear-gradient(var(--state-controlHover),var(--state-controlHover))}}.card-pick:has(:checked){background-color:var(--color-accentTint);box-shadow:inset 0 0 0 var(--stroke-2) var(--color-accent)}.card-pick:has(:focus-visible){outline:var(--stroke-2) solid var(--color-focus);outline-offset:2px}
.skel{border-radius:var(--radius-md);background-color:var(--color-surfaceSecondary)}/* 骨組み。動かさない */
/* 印刷。ページ番号は@pageの下の欄に出る（対応しないブラウザでは出ない） */
@page{size:A4;margin:15mm;@bottom-right{content:counter(page) "／" counter(pages)}}
@media print{:root,:root[data-theme]{color-scheme:light;--color-textSecondary:#000000;--shadow-float:none}body{background:none;padding:0}nav,button,.btn,.tabbar,.no-print{display:none!important}.card{border:var(--stroke-1) solid var(--color-borderStrong);box-shadow:none}.table-scroll{overflow:visible}.steps li::after,.meter,.meter>i,.count,.split i,.bars i,.legend i{-webkit-print-color-adjust:exact;print-color-adjust:exact}thead{display:table-header-group}tr,.card.keep,.total{break-inside:avoid}h2,h3{break-after:avoid}}
```
