# I/Oマップ / I/O map

更新日：2026-12-13。RCBusポート$xxはCPUアドレス$FExxに対応する。以下は実機で使用した周辺モジュールの設定であり、CPUカード上のデバイスではない。

## 1. ポート一覧

| CPUアドレス | RCBusポート | デバイス | 構成 |
|---|---|---|---|
| $FE10–$FE17 | $10–$17 | CF/IDE ATA task file | 後期 |
| $FE78–$FE7B | $78–$7B | MMU窓0–3 | 後期 |
| $FE7C | $7C | MMU enable | 後期 |
| $FE80–$FE81 | $80–$81 | 6850 ACIA | 初期 |
| $FE98–$FE99 | $98–$99 | TMS9918A VDP | 後期 |
| $FEC0–$FEC7 | $C0–$C7 | 16C2552 UART A | 後期 |
| $FEC8–$FECF | $C8–$CF | 16C2552 UART B | 後期 |
| $FE60–$FE67 | $60–$67 | MC6840 PTM | 当初計画のみ、未搭載 |

その他は本資料で未割当。未接続ポートの読出し値は保証しない。RTC/SD、MC6821は検証対象外。

## 2. 初期コンソール：6850

| アドレス | 読出し | 書込み |
|---|---|---|
| $FE80 | Status | Control |
| $FE81 | RX Data | TX Data |

独立したACIAクロック7.3728 MHz、64分周、115200 bps、8N1、フロー制御なし、ポーリング。Controlへ$03（Master Reset）、続いて$16を書込む。Status bit0で受信可能、bit1で送信可能を判定。カード側はCPUのE/R/W信号を使う設定とする。

## 3. 後期コンソール：16C2552

EtchedPixels Dual UARTカードを使用。独立クロック1.8432 MHz、divisor=1、115200 bps、8N1、フロー制御なし。

| Offset | A / B | 読出し / 書込み |
|---|---|---|
| 0 | $FEC0 / $FEC8 | RBR / THR、DLAB=1時DLL |
| 1 | $FEC1 / $FEC9 | IER、DLAB=1時DLM |
| 2 | $FEC2 / $FECA | IIR / FCR |
| 3 | $FEC3 / $FECB | LCR |
| 4 | $FEC4 / $FECC | MCR |
| 5 | $FEC5 / $FECD | LSR |
| 6 | $FEC6 / $FECE | MSR |
| 7 | $FEC7 / $FECF | SCR |

上表は16550互換のレジスタ定義。UART IRQはIERで有効化、IIRで原因判定し、RXではLSRとRBR、TXではTHRE割込みの解除を行う。診断ではMCR=$0B、IER=$01（RX）または$02（TX）、終了後IER=0、MCR=$03。カードのINTは常時配線されている。ACIAとは初期化・レジスタ構成が異なる。

## 4. CF / IDE

Karl's Serial and Storage ModuleのIDE/CF部のみ使用（同カードのACIAは未使用）。8bit PIO、Master、LBA28、1セクタ512バイト。

| アドレス | 読出し | 書込み |
|---|---|---|
| $FE10 | Data | Data |
| $FE11 | Error | Features |
| $FE12 | Sector Count | Sector Count |
| $FE13 | LBA low | LBA low |
| $FE14 | LBA mid | LBA mid |
| $FE15 | LBA high | LBA high |
| $FE16 | Device/Head | Device/Head |
| $FE17 | Status | Command |

SET FEATURES=$EF（Features=$01で8bit転送）、IDENTIFY=$EC、READ=$20、WRITE=$30。BSY/DRDY/DRQ/DF/ERRを監視しタイムアウトを設ける。FLUSH CACHE=$E7は対応が有効なIDENTIFY情報で確認できるカードに限定する。重要データのCFで書込み診断を行わない。

## 5. TMS9918A

jblangのVideo Cardを使用。16 KiB VRAM。

| アドレス | 用途 |
|---|---|
| $FE98 | VRAMデータ |
| $FE99 | 制御書込み / Status読出し |

R0–R7設定は値、次に$80 OR レジスタ番号。R1 bit5がVBlank IRQ許可。Status読出しはbit7のVBlankフラグを解除し、制御ラッチを初期化する。IRQはRCBus /INTに接続（NMI側ではない）。FUZIXはVBlankを6分周し、60 Hz入力なら約10 Hzのtickを生成する。50 Hz入力の場合は同じ分周では約8.33 Hzとなるため、別途対応が必要。絶対時間精度は未測定。

## 6. 共有IRQ

UARTとVDPはCPU /IRQを共有する。ハンドラはVDP Status bit7とUART IIRを確認し、各割込み源を適切に解除する。CPU IRQベクタは$FFF8/$FFF9。出力分離、プルアップ、カードRevisionを確認すること。今回の実機成功は他の個体での電気的互換性を保証しない。

関連：[メモリマップ](MEMORY_MAP.md)、[ハードウェア仕様](HARDWARE.md)、[試験報告](TEST_REPORT.md)。根拠：開発記録、診断ROM開発・実機試験記録、FUZIX移植記録v0.4。
