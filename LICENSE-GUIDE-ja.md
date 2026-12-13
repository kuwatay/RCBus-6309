# 公開前のライセンス確認ガイド

2026-12-13 調査時点。LICENSE は採用案であり、権利確認済みの宣言ではありません。

1. EtchedPixels氏に元の6809 CPUカードの改変版KiCad・Gerber・回路図PDFの再配布可否、適用ライセンス、CERN-OHL-P-2.0の採用可否を確認する。retro-compの公開スレッドでの質問でもよい。回答を記録し、条件に合わせLICENSEとTHIRD_PARTY.mdを更新する。回答がないことを許諾と解釈しない。
2. 独自部分の著作権者名（Yoshitaka Kuwata、2026年）とライセンス案（ハードウェアCERN-OHL-P-2.0、ファームウェアMIT、文書・写真CC BY 4.0）を確認する。元設計に別条件があれば優先する。
3. Custom.kicad_symおよび独自フットプリントの由来を確認。KiCad由来の独立ライブラリは元のCC BY-SA 4.0と例外・帰属表示を保持する。
4. LICENSES/README.mdの公式リンクから必要な原文を入手し、採用ライセンスの原文を配置。今回MITのみ全文同梱。
5. SC708は出典を残し、自作改造記録を公開。第三者のモニタROM等を含めない。
6. 診断ROM・ツールの由来を確認し、既存のFUZIX側のライセンスとも整合させる。GAME09関連は別リポジトリ。docs/historyの原本にあるGAME09詳細は分離する。
7. 許諾確定まで派生CPU設計（KiCad、Gerber、回路図PDF等）は非公開。独立して権利を持つ文書等のみ先行公開する場合も内容を確認する。

## retro-comp 投稿案

Hi Alan and everyone,

I have built an HD63C09E RCBus CPU card based on Alan's 6809 CPU Card for RC2014, adding external E/Q clock generation and reset circuitry. It is now running FUZIX successfully.

I would like to publish my modified KiCad schematic and PCB files, Gerbers and documentation on GitHub, with full credit to the original design. Could you clarify the license for the original hardware design, and whether redistribution of my modified design under CERN-OHL-P-2.0 would be acceptable? I am happy to follow your preferred licensing terms.

Many thanks for sharing the original design!

Yoshitaka
