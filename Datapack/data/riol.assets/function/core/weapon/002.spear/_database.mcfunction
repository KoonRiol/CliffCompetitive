### 設定するよ。

## 基礎攻撃力
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の初期攻撃力を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear._baseAttack run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の初期攻撃力が未設定です。初期値(30)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear._baseAttack run data modify storage riol_api: _Database.WaterSpear._baseAttack set value 10f

## 必要必殺ポイント
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の最大EPを確認しています..."}]
execute unless score $WaterSpear.useUltimatePoint _Database matches 1.. run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の使用必殺ポイントが未設定です。初期値(220)に設定しました。"}]
execute unless score $WaterSpear.useUltimatePoint _Database matches 1.. run scoreboard players set $WaterSpear.useUltimatePoint _Database 220

## スキルの倍率
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の通常攻撃基礎倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear.normalAttack.damage run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の通常攻撃基礎倍率が未設定です。初期値(50%)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear.normalAttack.damage run data modify storage riol_api: _Database.WaterSpear.normalAttack.damage set value 0.5f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の通常攻撃リーチを確認しています..."}]
execute unless score $WaterSpear.normalAttack.range _Database matches 1.. run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の通常攻撃リーチが未設定です。初期値(25 0.2単位)に設定しました。"}]
execute unless score $WaterSpear.normalAttack.range _Database matches 1.. run scoreboard players set $WaterSpear.normalAttack.range _Database 25
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の武器スキル基礎倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear.weaponSkill.damage run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の武器スキル基礎倍率が未設定です。初期値(40%)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear.weaponSkill.damage run data modify storage riol_api: _Database.WaterSpear.weaponSkill.damage set value 0.40f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の武器スキル追加倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear.weaponSkill.extra.damage run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の武器スキル追加倍率が未設定です。初期値(10%)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear.weaponSkill.extra.damage run data modify storage riol_api: _Database.WaterSpear.weaponSkill.extra.damage set value 0.10f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の武器スキル強化時倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear.weaponSkill.ultimate_damage run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear の武器スキル強化時倍率が未設定です。初期値(80%)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear.weaponSkill.ultimate_damage run data modify storage riol_api: _Database.WaterSpear.weaponSkill.ultimate_damage set value 0.80f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル1基礎倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear.skill1.damage run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル1基礎倍率が未設定です。初期値(10%)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear.skill1.damage run data modify storage riol_api: _Database.WaterSpear.skill1.damage set value 1.70f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2基礎倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WaterSpear.skill2.damage run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2基礎倍率が未設定です。初期値(30%)に設定しました。"}]
execute unless data storage riol_api: _Database.WaterSpear.skill2.damage run data modify storage riol_api: _Database.WaterSpear.skill2.damage set value 0.3f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2基礎攻撃速度を確認しています..."}]
execute unless score $WaterSpear.skill2.speed _Database matches 1.. run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WaterSpear のスキル2基礎攻撃速度が未設定です。初期値(50)に設定しました。"}]
execute unless score $WaterSpear.skill2.speed _Database matches 1.. run scoreboard players set $WaterSpear.skill2.speed _Database 50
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