# メモリマップ / Memory map

対象：RCBus-6309、2026-12-13。CPUカード自体にはメモリを搭載しない。初期試験と後期システムでROMの物理配置が異なる。

## 1. 共通の論理空間

CPUは64 KiBの16bitアドレス空間を持つ。$FE00–$FEFFは常時I/Oとして選択され、メモリではない。CPU $FFFE/$FFFFのリセットベクタは上位バイト、下位バイトの順（big-endian）。

## 2. 初期試験：改造SC708

![Minimum setup](../images/MinimumSetup.jpg)

| CPUアドレス | 用途 |
|---|---|
| $0000–$7FFF | RAM 32 KiB |
| $8000–$FDFF | ROM |
| $FE00–$FEFF | I/O |
| $FF00–$FFFF | ROM |
| $FFF2–$FFFF | SWI3以降の例外・RESETベクタ |

W27C512（64 KiB）は実機でA15がGND固定。CPUのROMアドレスから$8000を引いた値がROM内部オフセットになる。上位32 KiBは未使用で$FF埋め。

| CPU | ROM物理オフセット |
|---|---|
| $8000 | $0000 |
| $E000 | $6000 |
| $F800 | $7800 |
| $FFFE | $7FFE |
| $FFFF | $7FFF |

例えばBRA試験では$6000に20 FE、$7FFE/$7FFFにE0 00を格納する。元FLASHをそのまま使う設計案（A15配線維持）とは異なる。ROM種類・ソケット配線を確認してから書き込むこと。詳細：[SC708改造記録](SC708_6309E_TestMemory_Modification.md)。

## 3. 後期：512 KiB Flash + 512 KiB SRAM

別のRC2014/RCBus 512K ROM/RAMモジュールを使用する。74HCT670によるZeta2型MMUは16 KiBの4窓を独立して設定する。

| Window | CPU論理アドレス | 書込みレジスタ | 診断時 | 全RAM実行時 |
|---|---|---|---|---|
| 0 | $0000–$3FFF | $FE78 | $20 | $20 |
| 1 | $4000–$7FFF | $FE79 | $21 | $21 |
| 2 | $8000–$BFFF | $FE7A | $22 | $22 |
| 3 | $C000–$FFFF | $FE7B | $00 | $23 |

物理ページ$00–$1FはFlash、$20–$3FはSRAM。各32ページ×16 KiB。デバイス内オフセットはFlashの場合 `page*0x4000 + (address & 0x3FFF)`、SRAMの場合 `(page-0x20)*0x4000 + (address & 0x3FFF)`。$FE00–$FEFFのアクセスには適用しない。

MMUレジスタは書込み専用として扱い、現在値はソフトウェアで保持する。$FE7Cに1を書いて有効化、0で無効化する構成。使用カードの仕様も参照すること。

### RESET直後

MMUは無効。Flash Bank 0が4窓にミラーされる（I/O穴を除く）。CPU $FFFE/$FFFFはFlash物理$3FFE/$3FFFを読む。診断ROMおよびFUZIX用Boot ROMの入口はCPU $C000。16 KiB版は先頭バンク用、512 KiB版は残りを$FFで埋めたイメージ。

```text
RESET → Flash Bank 0 mirror → $C000
      → write $20,$21,$22,$00 to $FE78..$FE7B
      → write 1 to $FE7C
      → RAM in windows 0–2, Flash in window 3
```

実行中のコード、スタック、例外ベクタを含む窓の切替には注意する。診断時はS=$C000（下向きに伸びる）。全RAM試験では低位RAMの切替スタブを使用し、必要な割込みをマスクして切替・復元する。Window 3のRAM試験は別窓のFlashから行う。通常メモリとしてI/O穴にコードやデータを配置してはいけない。

## 4. ROMの選択

| 対象 | ROMの種類 | RESETベクタ物理位置 |
|---|---|---|
| 改造SC708 / 6850 ACIA | W27C512用初期試験・32 KiB RAM診断 | $7FFE–$7FFF |
| バンク切替 / 16C2552 | 総合診断ROM v1.0、FUZIX Boot ROM v0.2 | $3FFE–$3FFF |

両構成のROMは互換ではない。RAM診断は内容を破壊する。FUZIXのディスク配置・OS内部メモリ管理は別のFUZIXリポジトリで扱う。

関連：[ハードウェア仕様](HARDWARE.md)、[I/Oマップ](IO_MAP.md)、[試験報告](TEST_REPORT.md)。根拠：2026-11-30開発記録、SC708改造資料、診断ROM開発記録、FUZIX移植記録v0.4。
