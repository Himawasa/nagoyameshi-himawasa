# 🍱 なごやめし - Nagoyameshi

名古屋グルメのレビュー＆予約サイト

Spring Boot + Thymeleaf で構築した、名古屋の飲食店を探して予約・レビューできるWebアプリケーションです。

## 🌟 主な機能

| 機能 | 説明 |
|---|---|
| 🔍 **店舗検索** | キーワード・カテゴリ・価格帯で店舗を検索 |
| 📝 **レビュー投稿** | 店舗への口コミレビューを投稿・編集・削除 |
| ❤️ **お気に入り** | 気になる店舗をお気に入り登録 |
| 📅 **予約機能** | 来店日時・人数を指定して予約 |
| 👤 **会員管理** | ユーザー登録・ログイン・プロフィール編集 |
| 🔐 **管理者機能** | 店舗CRUD・カテゴリ管理・ユーザー管理 |

## 🛠️ 技術スタック

| カテゴリ | 技術 |
|---|---|
| **バックエンド** | Java 17 / Spring Boot 3.4.2 |
| **テンプレート** | Thymeleaf |
| **認証** | Spring Security |
| **データベース** | PostgreSQL |
| **ORM** | Spring Data JPA / Hibernate |
| **CSS** | Bootstrap 5 |
| **デプロイ** | Render.com |

## 📦 ローカル開発環境のセットアップ

### 前提条件
- Java 17 以上
- PostgreSQL 14 以上
- Maven（mvnwラッパー同梱）

### 1. データベースを作成
```sql
CREATE DATABASE nagoyameshi_db;
```

### 2. アプリケーションを起動
```bash
./mvnw spring-boot:run
```

### 3. ブラウザでアクセス
```
http://localhost:8080
```

### デモアカウント

| 種別 | メールアドレス | パスワード |
|---|---|---|
| 一般会員 | taro.samurai@example.com | password |
| 有料会員 | hanako.samurai@example.com | password |
| 管理者 | jiro.samurai@example.com | password |

## 📂 プロジェクト構成

```
src/main/java/com/example/nagoyameshi/
├── controller/     # リクエスト処理
├── entity/         # データベースエンティティ
├── enums/          # 列挙型
├── event/          # イベント処理（メール送信等）
├── form/           # フォームバリデーション
├── repository/     # データアクセス
├── security/       # 認証・認可設定
├── service/        # ビジネスロジック
└── util/           # ユーティリティ
```

## 📝 開発履歴

- **MySQL → PostgreSQL** へのデータベース移行を実施
- **Stripe決済機能** を除去し、ポートフォリオ向けに最適化
- 店舗画像をAI生成により名古屋グルメに特化した画像に刷新

## 👤 開発者

HiMaWaSa（ひまわさ）

## 📜 ライセンス

このプロジェクトはポートフォリオ目的で公開されています。
