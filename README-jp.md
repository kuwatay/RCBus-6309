# RCBus-6309

[English](README.md)

RC2014/RCBusの40ピンバックプレーンに対応したHD63C09E CPUカードです。既存のRCBus周辺モジュールを組み合わせ、6809系のモジュール型コンピュータを構築することを目的としています。

**EtchedPixels（Alan Cox氏）の6809 CPU Card for RC2014** を基本設計とし、E版CPU用の外部E/Qクロック生成回路、交換式オシレータ、リセット回路などを追加・改良しました。初期の立上げでは簡単なメモリ・シリアル構成で1.8432 MHzの動作を確認し、その後、バンク切替メモリを用いた3 MHzの構成でFUZIXの動作に成功しています。さらに、16 MHzオシレータによる実験的な4 MHz動作でもFUZIXの起動と2 MiBのCompactFlash連続読出しに成功しました。


<p align="center">
  <img src="images/RCBus-6309E.jpg" width="48%" alt="HD63C09E CPUカード">
  <img src="images/RCBus-6309E2.jpg" width="48%" alt="HD63C09E CPUカード">
</p>
<p align="center"><em>HD63C09E CPUカード</em></p>

## 特徴

- 日立HD63C09Eを採用。6809互換モード、標準構成では3 MHzで動作。
- **実験的な4 MHz動作：** 16 MHzオシレータでFUZIXが起動・動作し、CF連続読出しで約93.1 KiB/sを記録。
- RC2014/RCBus 40ピンインターフェース、16ビットアドレス・8ビットデータバス。
- `$FE00–$FEFF` のメモリマップドI/OをRCBusのI/Oポート `$00–$FF` に変換。
- EおよびR/Wからバス制御信号を生成。
- 74HCT74による外部E/Qクロック生成。12 MHzおよび16 MHzオシレータで実機確認（後者は実験的なオーバークロック）。
- DIP-8/DIP-14兼用フットプリントによる交換式オシレータ（同時実装不可）。
- 現行設計ではDS1232Nを用いた電源投入時リセットおよび手動リセット回路。
- RCBus周辺機器用の割込みインターフェース。
- KiCadの回路図・PCB設計データ。独自ライブラリをプロジェクト内に同梱。
- ハードウェア立上げ・動作確認用の専用診断ROM。

## システム構成

CPUカードはメモリや周辺機器を搭載せず、CPU、クロック、リセット、バスインターフェースに機能を集約しています。以下はCPUカード単体ではなく、実機確認時のシステム全体の構成です。

```text
RC2014 / RCBus バックプレーン
├── RCBus-6309 CPUカード（HD63C09E、3 MHz）
├── 512 KiB Flash / 512 KiB SRAMカード
│   └── 74HCT670によるMMU、16 KiB × 4ウィンドウ
├── 16C2552 Dual UARTカード
├── IDE / CompactFlashインターフェース（8ビットモード）
└── TMS9918A VDPカード
    └── VBlank割込みをFUZIXのシステムタイマーに利用
```

| 項目 | 実機確認時の仕様 |
| --- | --- |
| CPU | HD63C09E、6809互換モード |
| オシレータ / E・Q | 12 MHz / 3 MHz（標準）、16 MHz / 4 MHz（実験） |
| 電源 | +5 V |
| Flash ROM | 512 KiB、SST39SF040 |
| SRAM | 512 KiB |
| MMU | 74HCT670、16 KiB × 4ウィンドウ |
| シリアルコンソール | 16C2552 チャネルA、115200 baud、8N1 |
| ストレージ | CompactFlash、8ビットIDE |
| 画面・システムタイマー | TMS9918A VDP、VBlank割込みを約10 Hzに分周してFUZIXで利用 |

他のRCBusモジュールはCPUカードの設計範囲に含まれません。当初の仕様検討では非E版CPUおよびMC6840タイマーも想定していましたが、現行PCBで動作確認済みの構成を意味するものではありません。実機確認済みのFUZIX構成ではMC6840を必要としません。


<p align="center">
  <img src="images/FUZIXSetup01.jpg" width="48%" alt="FUZIX動作構成">
  <img src="images/FUZIXSetup02.jpg" width="48%" alt="FUZIX動作構成">
</p>
<p align="center"><em>FUZIX動作構成</em></p>

## メモリマップ・I/Oマップ

CPUカードではアドレス上位8ビットをデコードし、`$FE00–$FEFF` をI/O領域として選択します。それ以外をメモリ領域とします。実機の別モジュール上のMMUでは次の4ウィンドウを使用します。

| CPUアドレス範囲 | MMUレジスタ |
| --- | --- |
| `$0000–$3FFF` | `$FE78` |
| `$4000–$7FFF` | `$FE79` |
| `$8000–$BFFF` | `$FE7A` |
| `$C000–$FFFF` | `$FE7B` |

Flashページは `$00–$1F`、SRAMページは `$20–$3F` です。実機構成では `$FE7C` に `1` を書き込むとページ切替が有効になります。ページ切替有効時もI/Oウィンドウは予約されています。リセット時はFlash Bank 0がミラーされ、リセットベクタをFlash物理オフセット `$3FFE–$3FFF` に配置します。

| 周辺機器 | CPU側MMIOアドレス |
| --- | --- |
| IDE / CFレジスタ | `$FE10–$FE17` |
| MMUページレジスタ | `$FE78–$FE7B` |
| MMU有効化 | `$FE7C` |
| TMS9918A データ / 制御・ステータス | `$FE98–$FE99` |
| UARTチャネルA | `$FEC0–$FEC7` |
| UARTチャネルB | `$FEC8–$FECF` |

上記は実機確認時のシステム構成であり、各周辺カードのアドレス設定を合わせる必要があります。

## ハードウェア設計・基板製造

KiCadプロジェクトは `hardware/cpu-board/` に配置します。対応するKiCadで `rcbus-6309e.kicad_pro` を開いてください。回路図・PCBのプロジェクト名は従来のものを維持します。

独自フットプリント `RCBus_6309E.pretty/` は `fp-lib-table` からプロジェクト相対パスで参照します。独自シンボル4種類（`DS1232N`、`HD63C09E`、`OSC_DIP8_DIP14`、`RESET_SW`）は `Custom.kicad_sym` と `sym-lib-table` に収録・登録済みです。プロジェクト内のライブラリを使用したKiCadの動作確認も完了しています。

回路図PDF、BOM、製造用データを用意しています。RN2の実装値は4.7 kΩ（8素子共通端子型）です。基板を発注する前には、基板Revision、回路図とPCBの整合性、Gerber・ドリルデータ、ERC・DRCの結果を確認してください。正式公開時のKiCadバージョンおよび基板Revisionは今後明記します。

組立時には、オシレータのピン配置・電源電圧、E/Qタイミング、リセット配線、周辺カードのアドレス設定を実際の回路図で確認してください。2種類のオシレータの同時実装や、競合するクロック・リセット出力の接続は避けてください。当初の仕様検討資料は設計履歴であり、完成版の回路図や組立手順の代わりにはなりません。

## ハードウェア診断・実機試験

### 第1段階：CPUカードの立上げ（2026年11月）

初期試験ではHD63C09E、7.3728 MHz発振器（E/Qは1.8432 MHz）、メモリカードとして改造したSC708、および別の6850 ACIAカードを使用しました。ACIAは `$FE80`（制御・ステータス）、`$FE81`（データ）、115200 baud、8N1、ポーリング、フロー制御なしの設定です。SC708はZ80 CPUを使用せず、メモリ選択回路を改造し、`$0000–$7FFF` に32 KiB RAM、`$8000–$FDFF` および `$FF00–$FFFF` にROMを配置しました。


<p align="center">
  <img src="images/MinimumSetup.jpg" width="75%" alt="初期動作試験構成">
</p>
<p align="center"><em>初期動作試験構成</em></p>

| 試験項目 | 結果 |
| --- | --- |
| E/Qクロック生成 | 周波数と90度の位相差を確認。QがEに先行 |
| RESET・ROM実行 | ROM配置修正後、BRA無限ループの正常実行を確認 |
| RAM書込みタイミング | `$55`/`$AA` の交互書込み。観測結果は7/10 CPUサイクル（3.798/5.425 µs）の理論値と整合 |
| I/Oデコード | `$FE80` の連続読出しでI/OおよびACIA選択信号を確認 |
| 6850 ACIAエコー | 115200 baud、8N1で成功 |
| 全32 KiB RAM自己診断 | 2026年11月30日、6種類の全パターンに合格 |
| 応用ソフトウェア試験 | GAME09インタプリタの実行に成功 |

測定にはオシロスコープ、Digilent Digital Discovery（WaveForms）、ZEROPLUS Logic Cube LAP-C(16032)を使用しました。RESET、E、Q、アドレス線、R/W、`/RD`、`/WR`、`/MREQ`、`/IORQ`、ROM選択、ACIAチップセレクトなどを観測しています。

改造方法の詳細は [SC708メモリカード改造記録](docs/SC708_6309E_TestMemory_Modification.md) を参照してください。元のFLASHを用いる設計案と、実機のW27C512（A15固定）でのROM配置は異なります。


<p align="center">
  <img src="images/SC708ModMemory.jpg" width="48%" alt="初期試験用の改造SC708メモリカード">
  <img src="images/SC708ModMemory2.jpg" width="48%" alt="初期試験用の改造SC708メモリカード">
</p>
<p align="center"><em>初期試験用の改造SC708メモリカード</em></p>

初期のROM実行不良は、改造SC708上でW27C512のA15がLowに固定されていたことに起因するROM配置の不一致でした。CPU側 `$FFFE–$FFFF` のリセットベクタはROM内部 `$7FFE–$7FFF` に格納する必要がありました。ROMイメージの配置を修正することで、CPUカードの基本回路を変更せずに解消しました。この対応は初期試験用メモリカード固有のものであり、後のMMU構成とは異なります。

32 KiB RAM自己診断は、試験中にRAM上のスタックや作業領域を使用しない設計です。6種類のパターンごとに全領域へ書き込んだ後、全領域を読み戻して比較します。実機の出力は以下のとおりです。

```text
HD63C09E RAM TEST 0000-7FFF
00 ... OK
FF ... OK
55 ... OK
AA ... OK
ADDR LOW ... OK
ADDR HIGH ... OK
PASS: ALL 32768 BYTES
```

合計196,608バイト分の書込みと、同数の読み戻し・比較に成功しました。初期測定で観測されたRESET信号の短時間の変化については、11月の報告書では原因未確定です。RESET解除後の安定動作は確認されています。

### 第2段階：バンク切替メモリ構成と診断ROM v1.0

FUZIXの移植に先立ち、ハードウェアの検証を目的とした診断ROM v1.0を開発しました。実機では以下の試験を実施しています。

- シリアルコンソール通信と割込み動作。
- バンク切替RAMのアクセスおよび全RAM構成でのプログラム実行。
- CompactFlashのセクタアクセス。
- TMS9918A VBlank割込みおよびUART割込みとの共存。
- SWI/RTIの動作。

診断ROMのソースは本ハードウェアリポジトリの `firmware/diagnostic/` で管理する予定です。

### 試験資料と再現性

ハードウェア関連の試験資料を以下の構成で公開する予定です。ファイル名は開発時の成果物を示しており、実際の配置・再配布条件は公開前に確認します。

| 配置先 | 内容 |
| --- | --- |
| `docs/` | [SC708_6309E_TestMemory_Modification.md](docs/SC708_6309E_TestMemory_Modification.md) — 初期試験用SC708メモリカード改造記録（日本語） |
| `firmware/tests/` | BRA、RAM55AA、FE80連続読出し、6850エコー試験プログラム・ROM |
| `firmware/ram-diagnostic/` | `RAM_Diagnostic.asm`、`W27C512_A15Low_RAM_Diagnostic.bin`（初期32 KiB試験） |
| `firmware/diagnostic/` | 後期のバンク切替メモリ用診断ROM v1.0、ソース・ビルドツール |
| `tests/measurements/` | `Memory-access-timing-after-reset.sr`、`Memory-access-bra.sr`、`Memory-access-ram.sr`、`6809E.csv` |
| `tests/logs/` | 診断結果・実機試験ログ |
| `docs/` | ハードウェアに限定した試験報告書、トラブル対処、設計履歴 |

ROMイメージはメモリ・シリアル構成に合ったものを使用してください。初期の64 KiB W27C512用イメージと後期のバンク切替Flash用イメージには互換性がありません。RAM診断はRAMの内容を書き換えるため、必要なデータは事前に保存してください。11月の開発報告書にはGAME09の詳細も含まれるので、原本は非公開で保存するか、ハードウェア部分だけを抽出した公開版を作成します。

## ソフトウェアプロジェクト

### FUZIX

上流FUZIXの `rcbus-6809` プラットフォームをベースにFUZIX 0.5を移植しました。当初予定していたMC6840の代わりにTMS9918AのVBlank割込みをシステムタイマーとして使用しています。CFからの自動起動、ルートファイルシステムのマウント、ログイン、シェルコマンド、ファイル操作、基本的なマルチタスク動作を実機で確認しました。

移植パッチ、ブートROM、Dockerによるクロスビルド環境は別プロジェクト `RCBus-6309-FUZIX` で管理します。v1.0-rc1では実機確認済みのカーネルとブートROMをバイト単位で再現できました。新規生成したCFイメージ全体の実機回帰試験はまだ確認されていません。


<p align="center">
  <img src="images/FUZIX_screen.png" width="75%" alt="FUZIX 0.5 実機シリアルコンソール（2026年12月12日）">
</p>
<p align="center"><em>FUZIX 0.5 実機シリアルコンソール（2026年12月12日）</em></p>

画面では `uname -a` が `Fuzix 0.5 rcbus-6309` を返し、512 KiB RAMのうち464 KiBがプロセス用として利用可能であること、`/dev/hda1` がルートファイルシステムとしてマウントされていること、`df`、`free`、`date`、`who`、`uptime`、`ps` の動作を確認できます。SDカードは未検出で、日時は起動時に手動設定しています。画面単独ではCFイメージのビルド識別子までは確認できません。

### 実験的な4 MHz動作（2026年12月13日）

12 MHzオシレータを16 MHzに交換し、E/Qクロックを3 MHzから4 MHzへ引き上げました（33.3%のクロックアップ）。実機でFUZIXが正常に起動し、以下のCompactFlash連続読出し試験に成功しました。

```text
# uptime
 20:51:38 up 00:01, 1 user, load average: 0.75 0.92 0.96
# time dd if=/dev/hda1 of=/dev/null bs=512 count=4096
0+4096 records in
0+4096 records out

real       22.0
user        0.6
sys        20.5
#
```

| 測定項目 | 結果 |
| --- | --- |
| オシレータ / CPUクロック | 16 MHz / 4 MHz |
| 読出しデータ量 | 4,096 × 512バイト = 2 MiB |
| 実行時間 | 22.0秒 |
| 実効読出し速度 | 93.1 KiB/s（95.3 kB/s） |
| ユーザー / システムCPU時間 | 0.6秒 / 20.5秒 |

この測定はFUZIX上での読出し処理全体の性能であり、CFインターフェース単体の転送速度ではありません。4 MHzはCPUの定格外の実験的動作であり、標準構成は引き続き3 MHzとします。4 MHzでの長時間安定性、総合診断の全項目および読出しデータの正しさの照合は未確認です。また、比較用の3 MHzでの同一ベンチマークは未測定です。

### GAME09・GAME09C

GAME09は当初のハードウェア設計目標には含まれていませんでした。その後、応用ソフトウェアによるハードウェア試験としてGAME09インタプリタを移植し、初期のSC708・6850構成で正常動作を確認しました。GAME09とGAME09Cは著作権・再配布条件の確認後、別リポジトリで公開する予定です。ROMバイナリ、ダンプ、パッチスクリプト、詳細な移植資料は本ハードウェアリポジトリの対象外とします。

関連リポジトリへのリンクは公開後に追加します。

## 技術資料

- [ハードウェア詳細仕様](docs/HARDWARE.md)
- [メモリマップ](docs/MEMORY_MAP.md)
- [I/Oマップ](docs/IO_MAP.md)
- [ハードウェア試験報告](docs/TEST_REPORT.md)
- [SC708改造記録](docs/SC708_6309E_TestMemory_Modification.md)
- [回路図PDF](docs/schematics/rcbus-6309e-schematic.pdf)
- [部品表](hardware/cpu-board/bom/BOM.md)
- [実装資料](hardware/cpu-board/bom/ASSEMBLY.md)
- [開発履歴](CHANGELOG.md)

## リポジトリ構成

公開用の予定構成です。一部の関連資料は準備中です。

```text
RCBus-6309/
├── README.md
├── README-jp.md
├── LICENSE
├── THIRD_PARTY.md
├── CHANGELOG.md
├── hardware/
│   └── cpu-board/       # KiCad設計、独自ライブラリ、BOM、製造データ
├── firmware/
│   ├── tests/           # 初期立上げ試験プログラム
│   ├── ram-diagnostic/  # 初期32 KiB RAM診断
│   └── diagnostic/      # バンク切替メモリ用診断ROM v1.0
├── docs/                # 仕様書、回路図PDF、設計履歴
│   ├── SC708_6309E_TestMemory_Modification.md
│   └── ...
├── images/              # 基板・システム写真
└── tests/
    ├── measurements/    # ロジックアナライザ測定データ・CSV
    └── logs/            # 実機試験記録
```

## 開発経緯

2026年9月14日の仕様検討資料（文書版1.1）では、E版・非E版の6809/6309系CPUに対応する汎用CPUカードを検討し、モニタおよびFUZIXの動作を目標としていました。2026年11月30日の開発報告書には、1.8432 MHzでの初期立上げ、SC708改造、6850通信、全32 KiB RAM試験の成果が記録されています。その後、3 MHzのバンク切替メモリ構成へ進み、診断ROM v1.0の開発とFUZIX移植を行いました。GAME09は後から試験環境として追加したものです。仕様書の文書版1.1は設計検討時の版であり、完成PCBのRevisionではありません。

## 謝辞・ライセンス

基本設計である6809 CPU Card for RC2014およびFUZIXを開発されたAlan Cox（EtchedPixels）氏、ならびにRCBus/RC2014コミュニティの皆様に感謝します。当初のシステム設計ではKarl's Serial and Storage ModuleのIDEインターフェースを含む、別のメモリ・周辺モジュールを利用しています。

FUZIX公式サイト：<https://www.fuzix.org/>

本プロジェクトは独立したコミュニティプロジェクトであり、RC2014やFUZIXの公式リリースではありません。基本設計、改変回路、ライブラリ部品については出典を明記し、元の再配布条件を尊重します。[LICENSE](LICENSE) と [THIRD_PARTY.md](THIRD_PARTY.md) は暫定版です。EtchedPixels氏の元設計の再配布条件が確定するまで、派生設計の公開は保留します。本READMEによって第三者の著作物に新たなライセンスを設定するものではありません。FUZIXおよびGAME09関連ソフトウェアにはそれぞれのライセンスが適用されます。
