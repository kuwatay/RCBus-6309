# RCBus-6309 — ハードウェア仕様 / Hardware specification

更新日：2026-12-13。対象は製作済み HD63C09E CPUカード。基板Revisionは未確定であり、文書版1.1（2026-09-14）の設計案とは区別する。

## 1. 概要

EtchedPixels (Alan Cox) の6809 CPU Card for RC2014を基本設計とし、外部E/Q生成、交換式発振器、電源監視・手動リセットを追加したCPUカードである。ROM/RAM、MMU、UART、CF、VDPは別モジュールであり、CPUカード上に実装していない。2026年12月13日にAlan Cox氏から改変設計のCERN-OHL-P-2.0公開許諾を取得した。

![CPU card](../images/RCBus-6309E.jpg)
![CPU card, alternate view](../images/RCBus-6309E2.jpg)

| 項目 | 現行設計・実績 |
|---|---|
| CPU | U1 HD63C09E、DIP-40、6809互換モードで検証 |
| 電源 | DC 5 V |
| バス | RC2014/RCBus 40ピン、16bitアドレス、8bitデータ |
| クロック | X1 7.3728 MHzまたは12 MHz、E/Qは1.8432 MHzまたは3 MHz。16 MHz OSCで4 MHzの実験動作も確認 |
| E/Q生成 | U5 74HCT74、外部4分周 |
| I/Oデコード | U4 74HCT688、$FE00–$FEFF |
| バス制御 | U3 74HCT00 |
| リセット | U6 DS1232N、SW1手動リセット |
| プルアップ | RN2 4.7 kΩ、SIP-9共通端子型8素子（設計者確認値） |
| デカップリング | C1–C7 各100 nF |
| E/Q直列抵抗 | R9/R10 標準設計0 Ω、22–47 Ωオプション |

部品調達には [BOM](../hardware/cpu-board/bom/BOM.md) と [実装資料](../hardware/cpu-board/bom/ASSEMBLY.md) を参照。RN2の値は旧回路図の `R_Network08` 表記より優先する。実装値の全数照合は未実施。

## 2. クロック

U5の2個のD-FFを用いた4状態生成回路で入力クロックを4分周する。PCB接続は U5A D ← U5B Q、U5B D ← U5A /Q、両CLK共通。U5A QをR9経由でE、U5B QをR10経由でQへ接続する。非同期PRE/CLRはVCC固定であり、初期仕様のリセットによる状態初期化案は現行基板には実装されていない。初期試験でQがEに90度先行することをオシロスコープで確認した。

| 入力 | E/Q | 周期 | 用途 |
|---|---|---|---|
| 7.3728 MHz | 1.8432 MHz | 約542.5 ns | 初期試験 |
| 12 MHz | 3 MHz | 約333.3 ns | 後期診断・FUZIX |
| 16 MHz | 4 MHz | 250 ns | FUZIX起動・CF読出し（定格外、実験） |

DIP-8/14兼用フットプリントには一方のみ実装する。5 V、ピン配置、OE/NC仕様を部品データシートと照合すること。JP4とJP5は排他設定。外部バスクロックを使用する場合は他カードとの出力競合を避ける。

## 3. バスとI/O

A15–A8が$FEなら /IORQがLow、それ以外では /MREQがLow。現行回路では両者は反転関係で、Eでゲートされるのは /RD と /WR である。

```text
/RD = NOT(E AND R/W)
/WR = NOT(E AND NOT(R/W))
/MREQ = NOT(/IORQ)
```

論理名にスラッシュを付けて負論理を表す。KiCadネット名 `RD`、`WR`、`IORQ`、`MREQ`、`RESET`、`INT` 等はスラッシュなしでも物理的にはアクティブLowの信号を含む。

### J1: RCBus接続（PCBネットから抽出）

| ピン | 信号 |
|---|---|
| 1–16 | A15–A0（降順） |
| 17, 18 | GND, +5 V |
| 19–26 | /M1, /RESET, CLK, /INT, /MREQ, /WR, /RD, /IORQ |
| 27–34 | D0–D7（昇順） |
| 35–37 | 未接続 |
| 38, 39 | E（JP1経由）, R/W（JP2経由） |
| 40 | 未接続 |

/M1はRN2により非アサートに保持される。CPUの/IRQにはバス/INTが接続される。異なる周辺カードのIRQ出力方式とプルアップを確認し、プッシュプル出力を直結しないこと。

## 4. リセット・ジャンパ

DS1232NのアクティブLowリセット出力（U6 pin6）はJP3を介してCPU/バスRESETへ接続。SW1はPBRST入力をGNDに落とす。PCB上でU6 pin7（ST）はEに接続されている。U6 pin2はVCC、pin3はGND。電源投入時の過渡的変化の原因は未確定であり、全条件でのリセット保証を意味しない。

| ジャンパ | 閉じた場合 | 注意 |
|---|---|---|
| JP1 | EをJ1 pin38へ | 6850等のネイティブバス信号用 |
| JP2 | R/WをJ1 pin39へ | 同上 |
| JP3 | U6のリセット出力をRESETへ | 他のリセット源と電気的に両立する場合のみ |
| JP4 | ローカルOSCをU5へ | JP5は開放 |
| JP5 | バスCLKをU5へ | JP4は開放 |

外部クロックとローカルクロックの同時接続は禁止。JP3を開放してもCPUとバスRESET自体は分離されない。別の有効なリセット源が必要。設定変更は電源を切って行う。

### J3: デバッグヘッダ

| ピン | 信号 |
|---|---|
| 1 | BA |
| 2 | BS |
| 3 | /NMI |
| 4 | Q |
| 5 | E |
| 6 | /FIRQ |
| 7 | GND |

初期仕様で検討した大型デバッグヘッダではなく、現行PCBは7ピン。RN2 pin1はVCC、pin2–7は順に /M1, RESET, HALT, FIRQ, INT, NMI、pin8–9未接続。

## 5. 製作・確認

[回路図PDF](schematics/rcbus-6309e-schematic.pdf)、[KiCad設計](../hardware/cpu-board/rcbus-6309e.kicad_pro)、[BOM](../hardware/cpu-board/bom/BOM.md) を参照。独自シンボルとフットプリントはプロジェクト内に配置し、KiCadで読み込み確認済み。製造用Gerberと現行PCBの対応、ERC/DRCの未解決項目、基板Revisionを製造前に確認する。

電源投入前に電源短絡、IC方向、ジャンパ設定を確認し、最小構成から試験する。[試験報告](TEST_REPORT.md) を参照。非E版CPU、6309ネイティブモード、HALT/FIRQ/NMIの個別試験、温度・電圧マージンは検証済みとはしない。

## 6. 参考資料

- [メモリマップ](MEMORY_MAP.md) / [I/Oマップ](IO_MAP.md)
- SC708改造記録（非公開）
- [EtchedPixels original CPU card](https://hackaday.io/project/172025-6809-cpu-card-for-rc2014)

根拠：2026-09-14仕様検討資料v1.1、2026-11-30開発記録、添付KiCad回路図・PCB、診断ROM開発記録、設計者によるRN2値およびKiCad動作確認報告。
