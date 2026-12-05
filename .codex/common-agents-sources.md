# 共通原則の抽出元

- portfolio: `principles.md`、`python.md`、`testing.md`、`portfolio.md`、外部データ表示の詳細規約から、設計・境界・テストの原則を抽出。
- video-cue-engine、vj-copilot、cutup-studio: `principles.md`、`ddd.md`、`rust.md`、`testing.md`、`ui.md` から、型と責務、エラー、テストの原則を抽出。
- bookman_backend: portfolio のルールへの参照が中心。bookman_nextjs: その参照に加え Next.js 固有の実装規約を持つ。言語固有の規約として維持。
- ishinomaki2026: Issue、ブランチ、PR の個別スキルを持つ。ワークフローは他リポジトリと異なるため共通原則に統合しない。

言語固有の構文、ディレクトリ配置、ネイティブアプリのデザインと UI、データベースや記事固有の手順は、各リポジトリに残す。スキルは依頼ごとの手順として残し、常時適用する設計原則と混ぜない。