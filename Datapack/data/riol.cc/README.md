# Riol.CC(システムデータパック)

この名前空間内のコマンドは、他のデータパックを作成するときにも流用できるように作っています。

## 動作確認済みバージョン / Verified minecraft versions

26.4.1

### できること

DamageAPI
- ダメージを防御力、エフェクト効果、エンチャント、カスタムステータスを考慮して計算し、与えることができます。
- また、引数を入力することによって攻撃者を設定するなど様々なダメージを与えることができます。
- 発射物や召喚物は召喚者のステータスを参照してダメージを与えることができます。
- 発射物や召喚物などの多段ヒット防止もすることができます。
- ダメージの種類に応じて、そのダメージを100倍で表示することができます。※要設定

死亡処理
- 死亡時の処理が行えます。
- ダメージの種類に応じて、様々な死亡ログを出すことができます。※要設定

カスタムエフェクト
- 様々なステータスを操作するバフ/デバフを追加することができます。
- 引数を使用することでほとんどどんな効果でも作ることができます。※特殊カスタムエフェクトを作る際はriol.assetsに効果を記入

キャッシュ処理
- Casheを使用することによってデータパックの負荷を軽減しています。

その他諸々
- その他もろもろです

## 利用条件(riol.cc / riol.assets)

- 許可: 参考にする、改造して自分のデータパックで使う(改造版の配布を含む)
- 禁止: 自作発言、改造しないままの再配布
- お願い: 使ったら[X(himesamadayo__)](https://x.com/himesamadayo__)に教えてくれたらとても喜びます(義務ではありません。SNSあまり見ないので反応は遅いかも・・・)
- 本データパックを使用して起きた損害について作者は責任を負いません。
- 以下の第三者の部分は、それぞれのライセンスに従います。

## 使用ライブラリ

| 名前 | 作者(敬称略) | ライセンス |
|---|---|---|
| oh_my_dat / oh_its_dat | 赤石愛 | MIT(`data/oh_my_dat/LICENSE`) |
| ScoreDamage(DamageAPIの元) | ChenCMD | CC0-1.0 |
| BetterCollision | Ron-Tya-MC | CC0-1.0 |
| [flower_position](https://github.com/MCJE-Tech-Shares/Minecraft-JE-Technical-Note)(BetterCollisionに同封) | らすく/intsuc | MIT(`data/rusk_flower_position/LICENSE`) |
| PlayerImpulse_v26.4 ( pl_impulse / zz.pl_impulse ) | らすく | MIT(`data/pl_impulse/LICENSE`) |