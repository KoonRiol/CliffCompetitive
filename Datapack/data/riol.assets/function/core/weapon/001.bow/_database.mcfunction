### 設定するよ。

## 死亡時の必殺技チャージ残量
tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow 死亡時の必殺技チャージ残量を設定しています..."}]
execute unless data storage riol_api: _Database.WindBow.DeathUltimateLost.value run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow 死亡時の必殺技チャージ残量が未設定です。初期値(50%)に設定しました。"}]
execute unless data storage riol_api: _Database.WindBow.DeathUltimateLost.value run data modify storage riol_api: _Database.WindBow.DeathUltimateLost.value set value 0.5f

## 基礎攻撃力
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow の初期攻撃力を確認しています..."}]
execute unless data storage riol_api: _Database.WindBow._baseAttack run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow の初期攻撃力が未設定です。初期値(30)に設定しました。"}]
execute unless data storage riol_api: _Database.WindBow._baseAttack run data modify storage riol_api: _Database.WindBow._baseAttack set value 30f

## 必要必殺ポイント
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow の最大EPを確認しています..."}]
execute unless score $WindBow.useUltimatePoint _Database matches 1.. run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow の使用必殺ポイントが未設定です。初期値(360)に設定しました。"}]
execute unless score $WindBow.useUltimatePoint _Database matches 1.. run scoreboard players set $WindBow.useUltimatePoint _Database 360

## スキルの倍率
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow の通常攻撃基礎倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WindBow.normalAttack run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow の通常攻撃基礎倍率が未設定です。初期値(25%)に設定しました。"}]
execute unless data storage riol_api: _Database.WindBow.normalAttack run data modify storage riol_api: _Database.WindBow.normalAttack set value 0.25f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow の武器スキル基礎倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WindBow.weaponSkill.damage run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow の武器スキル基礎倍率が未設定です。初期値(50%)に設定しました。"}]
execute unless data storage riol_api: _Database.WindBow.weaponSkill.damage run data modify storage riol_api: _Database.WindBow.weaponSkill.damage set value 0.50f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow の武器スキル追加チャージ倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WindBow.weaponSkill.excharge.damage run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow の武器スキル追加チャージ倍率が未設定です。初期値(20%)に設定しました。"}]
execute unless data storage riol_api: _Database.WindBow.weaponSkill.excharge.damage run data modify storage riol_api: _Database.WindBow.weaponSkill.excharge.damage set value 0.20f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow の武器スキル強化時倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WindBow.weaponSkill.ultimate_damage run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow の武器スキル強化時倍率が未設定です。初期値(150%)に設定しました。"}]
execute unless data storage riol_api: _Database.WindBow.weaponSkill.ultimate_damage run data modify storage riol_api: _Database.WindBow.weaponSkill.ultimate_damage set value 1.50f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow のスキル1基礎倍率を確認しています..."}]
execute unless data storage riol_api: _Database.WindBow.skill1.damage run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow のスキル1基礎倍率が未設定です。初期値(10%)に設定しました。"}]
execute unless data storage riol_api: _Database.WindBow.skill1.damage run data modify storage riol_api: _Database.WindBow.skill1.damage set value 0.10f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow のスキル1爆発強度を確認しています..."}]
execute unless data storage riol_api: _Database.WindBow.skill1.impulse run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow のスキル1爆発強度が未設定です。初期値(1.5)に設定しました。"}]
execute unless data storage riol_api: _Database.WindBow.skill1.impulse run data modify storage riol_api: _Database.WindBow.skill1.impulse set value 1.5f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow のスキル1爆発強度2を確認しています..."}]
execute unless data storage riol_api: _Database.WindBow.skill1.impulse2 run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow のスキル1爆発強度2(self)が未設定です。初期値(2.4)に設定しました。"}]
execute unless data storage riol_api: _Database.WindBow.skill1.impulse2 run data modify storage riol_api: _Database.WindBow.skill1.impulse2 set value 2.4f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow のスキル2吸い寄せ力を確認しています..."}]
execute unless data storage riol_api: _Database.WindBow.skill2.impulse run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow のスキル2吸い寄せ力が未設定です。初期値(3)に設定しました。"}]
execute unless data storage riol_api: _Database.WindBow.skill2.impulse run data modify storage riol_api: _Database.WindBow.skill2.impulse set value 3f
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow の必殺技時武器スキル発射可能回数を確認しています..."}]
execute unless score $WindBow.ultimate.ammo _Database matches 1.. run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow の必殺技時武器スキル発射可能回数が未設定です。初期値(10)に設定しました。"}]
execute unless score $WindBow.ultimate.ammo _Database matches 1.. run scoreboard players set $WindBow.ultimate.ammo _Database 10

## 特殊
#tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow の武器スキル追加チャージ回数上限を確認しています..."}]
execute unless score $WindBow.exchargeLimit _Database matches 0.. run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: WindBow の武器スキル追加チャージ回数上限が未設定です。初期値(5, int)に設定しました。"}]
execute unless score $WindBow.exchargeLimit _Database matches 0.. run scoreboard players set $WindBow.exchargeLimit _Database 5