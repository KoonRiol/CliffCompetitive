#> riol.cc:core/death/init/_
#
#
#
#

### ステータスなどを初期化

   # 死亡時にリセットが必要なステータスをリセット。
   execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{deathReset:1b}] run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffectsCache.takenDamage.needAttacker.requirementReset set value 1b
   execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{deathReset:1b}] run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffectsCache.takenDamage.noAttacker.requirementReset set value 1b
   function riol.assets:core/custom_effect/reset
   data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{deathReset:1b}]

   # 召喚物を削除
   execute store result storage riol_api: Tmp.ID int 1 run scoreboard players get @s OhMyDatID
   execute as @e[tag=riol.cc.projectile] run function riol.cc:core/owner_check/check_projectile with storage riol_api: Tmp
   execute as @e[tag=riol.cc.summon_entity] run function riol.cc:core/owner_check/check_summon_entity with storage riol_api: Tmp
   execute as @e[tag=riol.cc.check_entity] on passengers run kill @s
   kill @e[tag=riol.cc.check_entity]
   data remove storage riol_api: Tmp

   # ポイントを減算
   scoreboard players remove @s KDScore 1

   # 弓の専用リセットを実行
   execute if entity @s[tag=riol.cc.weapon.bow] run function riol.assets:core/weapon/001.bow/init
   # 槍の専用リセットを実行
   execute if entity @s[tag=riol.cc.weapon.spear] run function riol.assets:core/weapon/002.spear/init

   # リスポーン後無敵を付与
   data modify storage riol_api: CustomEffects.Argument.value set value 100.0f
   data modify storage riol_api: CustomEffects.Argument.duration._ set value 60i
   data modify storage riol_api: CustomEffects.Argument.name set value "invincible"
   data modify storage riol_api: CustomEffects.Argument.type set value "mul"
   data modify storage riol_api: CustomEffects.Argument.id set value "damageMitigation"
   execute store result storage riol_api: CustomEffects.Argument.owner int 1 run scoreboard players get @s OhMyDatID
   data modify storage riol_api: CustomEffects.Argument.deathReset set value 1b
   data modify storage riol_api: CustomEffects.Argument.treatable set value 0b
   data modify storage riol_api: CustomEffects.Argument.stackable set value 0b
   function riol.cc:core/custom_effect/add
   data remove storage riol_api: CustomEffects

   # リセット
   tag @s remove riol.cc.attacker 
   tag @s remove riol.cc.target 
   tag @s remove riol.cc.trigger.left_click
   tag @s remove riol.cc.trigger.right_click

   