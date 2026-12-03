# 催眠アプリ ver.2.0（Rails版）

フィクション専用ゲーム。登場人物は全員架空の成人キャラクターです。

## 遊び方
1. ターゲット（3人の架空キャラ）から1人を選ぶ
2. コマンド「目を見つめる（+12）」「声を聞かせる（+18）」「合言葉を言う（+25）」で催眠深度ゲージを溜める
3. 深度に応じてステージ（覚醒→まどろみ→暗示受容→深催眠→完全支配♡）と反応セリフが変化。100%で催眠完了
4. 状態はセッションで保持。リセットボタンで最初から

## 起動方法
```bash
cd saimin_app
bin/rails server
# http://localhost:3000 を開く
```

## 構成
- `app/controllers/hypnosis_controller.rb` … キャラ定義・コマンド・ステージ判定・セッション管理
- `app/views/hypnosis/index.html.erb` … 画面（渦巻きアニメーション＋ゲージ）
- `config/routes.rb` … root / select_target / command / reset

Rails 7.1.5 / Ruby 3.2.3 で動作確認済み（2026-12-03）。
