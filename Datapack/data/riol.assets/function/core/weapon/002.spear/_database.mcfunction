### 設定するよ。

## 死亡時の必殺技チャージ残量
tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear 死亡時の必殺技チャージ残量を設定しています..."}]
execute unless data storage riol_api: _Database.WaterSpear.DeathUltimateLost.value run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear 死亡時の必殺技チャージ残量が未設定です。初期値(30%)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear.DeathUltimateLost.value run data modify storage riol_api: _Database.WaterSpear.DeathUltimateLost.value set value 0.3f

## 基礎攻撃力
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の初期攻撃力を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear._baseAttack run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の初期攻撃力が未設定です。初期値(10)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear._baseAttack run data modify storage riol_api: _Database.WaterSpear._baseAttack set value 10f

## 必要必殺ポイント
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の最大EPを確認しています..."}]
execute unless score $WaterSpear.useUltimatePoint _Database matches 1.. run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の使用必殺ポイントが未設定です。初期値(220)に設定しました。"}]
execute unless score $WaterSpear.useUltimatePoint _Database matches 1.. run scoreboard players set $WaterSpear.useUltimatePoint _Database 220

## スキルの倍率
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の通常攻撃基礎倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear.normalAttack.damage run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の通常攻撃基礎倍率が未設定です。初期値(40%)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear.normalAttack.damage run data modify storage riol_api: _Database.WaterSpear.normalAttack.damage set value 0.40f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の通常攻撃リーチを確認しています..."}]
execute unless score $WaterSpear.normalAttack.range _Database matches 1.. run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の通常攻撃リーチが未設定です。初期値(30 0.2単位)に設定しました。"}]
execute unless score $WaterSpear.normalAttack.range _Database matches 1.. run scoreboard players set $WaterSpear.normalAttack.range _Database 30
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の武器スキル基礎倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear.weaponSkill.damage run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の武器スキル基礎倍率が未設定です。初期値(40%)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear.weaponSkill.damage run data modify storage riol_api: _Database.WaterSpear.weaponSkill.damage set value 0.40f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の武器スキル吹き飛ばし倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear.weaponSkill.impuls run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の武器スキル吹き飛ばし倍率が未設定です。初期値(0.5)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear.weaponSkill.impuls run data modify storage riol_api: _Database.WaterSpear.weaponSkill.impuls set value 0.5f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の武器スキル追加倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear.weaponSkill.extra.damage run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の武器スキル追加倍率が未設定です。初期値(1%)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear.weaponSkill.extra.damage run data modify storage riol_api: _Database.WaterSpear.weaponSkill.extra.damage set value 0.01f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の武器スキル最大追加倍率加算を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear.weaponSkill.extra.max run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の武器スキル最大追加倍率加算が未設定です。初期値(30層)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear.weaponSkill.extra.max run data modify storage riol_api: _Database.WaterSpear.weaponSkill.extra.max set value 30f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の武器スキル強化時倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear.weaponSkill.ultimate_damage run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の武器スキル強化時倍率が未設定です。初期値(60%)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear.weaponSkill.ultimate_damage run data modify storage riol_api: _Database.WaterSpear.weaponSkill.ultimate_damage set value 0.60f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル1基礎倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear.skill1.damage run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル1基礎倍率が未設定です。初期値(150%)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear.skill1.damage run data modify storage riol_api: _Database.WaterSpear.skill1.damage set value 1.50f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル1防御アップ倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear.skill1.buff_defense run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル1防御アップ倍率が未設定です。初期値(50%)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear.skill1.buff_defense run data modify storage riol_api: _Database.WaterSpear.skill1.buff_defense set value 50f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2基礎倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear.skill2.damage run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2基礎倍率が未設定です。初期値(30%)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear.skill2.damage run data modify storage riol_api: _Database.WaterSpear.skill2.damage set value 0.3f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2回復変換効率を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear.skill2.heal_strength run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2回復変換効率が未設定です。初期値(8%)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear.skill2.heal_strength run data modify storage riol_api: _Database.WaterSpear.skill2.heal_strength set value 0.08f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2回復変換効率(必殺時)を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear.skill2.ultimate.heal_strength run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2回復変換効率(必殺時)が未設定です。初期値(5%)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear.skill2.ultimate.heal_strength run data modify storage riol_api: _Database.WaterSpear.skill2.ultimate.heal_strength set value 0.05f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2必殺技中倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear.skill2.ultimate.damage run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2必殺技中倍率が未設定です。初期値(60%)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear.skill2.ultimate.damage run data modify storage riol_api: _Database.WaterSpear.skill2.ultimate.damage set value 0.6f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2基礎攻撃速度を確認しています..."}]
execute unless score $WaterSpear.skill2.speed _Database matches 1.. run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2基礎攻撃速度が未設定です。初期値(30)に設定しました。"}]
execute unless score $WaterSpear.skill2.speed _Database matches 1.. run scoreboard players set $WaterSpear.skill2.speed _Database 30
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2継続時間を確認しています..."}]
execute unless score $WaterSpear.skill2.duration _Database matches 1.. run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2継続時間が未設定です。初期値(15秒)に設定しました。"}]
execute unless score $WaterSpear.skill2.duration _Database matches 1.. run scoreboard players set $WaterSpear.skill2.duration _Database 300
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2必殺時追加基礎攻撃速度を確認しています..."}]
execute unless score $WaterSpear.skill2.ultimate.speed _Database matches 1.. run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2必殺時追加基礎攻撃速度が未設定です。初期値(10)に設定しました。"}]
execute unless score $WaterSpear.skill2.ultimate.speed _Database matches 1.. run scoreboard players set $WaterSpear.skill2.ultimate.speed _Database 10
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2必殺時追加継続時間を確認しています..."}]
execute unless score $WaterSpear.skill2.ultimate.duration _Database matches 1.. run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2必殺時追加継続時間が未設定です。初期値(5秒)に設定しました。"}]
execute unless score $WaterSpear.skill2.ultimate.duration _Database matches 1.. run scoreboard players set $WaterSpear.skill2.ultimate.duration _Database 100
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2揺らぎ獲得時の攻撃速度加算を確認しています..."}]
execute unless score $WaterSpear.skill2.addSpeed _Database matches 1.. run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2揺らぎ獲得時の攻撃速度加算が未設定です。初期値(1)に設定しました。"}]
execute unless score $WaterSpear.skill2.addSpeed _Database matches 1.. run scoreboard players set $WaterSpear.skill2.addSpeed _Database 1
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の必殺技継続時間を確認しています..."}]
execute unless score $WaterSpear.ultimate.duration _Database matches 1.. run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の必殺技継続時間が未設定です。初期値(30s)に設定しました。"}]
execute unless score $WaterSpear.ultimate.duration _Database matches 1.. run scoreboard players set $WaterSpear.ultimate.duration _Database 600

## 特殊
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の最大バフ累積可能数を確認しています..."}]
execute unless score $WaterSpear.fluctuation.maxstack _Database matches 1.. run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の最大バフ累積可能数が未設定です。初期値(10)に設定しました。"}]
execute unless score $WaterSpear.fluctuation.maxstack _Database matches 1.. run scoreboard players set $WaterSpear.fluctuation.maxstack _Database 10
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の揺らぎ追加累積可能数を確認しています..."}]
execute unless score $WaterSpear.fluctuation.extraStack _Database matches 1.. run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の揺らぎ追加累積可能数が未設定です。初期値(10)に設定しました。"}]
execute unless score $WaterSpear.fluctuation.extraStack _Database matches 1.. run scoreboard players set $WaterSpear.fluctuation.extraStack _Database 10