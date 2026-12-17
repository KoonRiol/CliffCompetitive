#> riol.assets:core/weapon/001.bow/weapon_skill/shoot/hit
#
# 当たった時の処理。
#
# @within function riol.assets:core/weapon/001.bow/weapon_skill/shoot/loop

### 実行

    execute if score $extraCharge Temporary matches 5.. run function riol.cc:core/custom_effect/add
    function riol.cc:core/damage/_

    execute as @e[tag=riol.cc.attacker,limit=1,sort=nearest] run function #oh_my_dat:please
    function riol.assets:core/weapon/001.bow/skill/passive/hit
    tag @s add riol.cc.attacked

    data modify storage riol_api: DamageAPI_Tmp set from storage riol_api: DamageAPI
    data modify storage riol_api: DamageAPI set from storage riol_api: WindBow_ExDamage.DamageAPI
    scoreboard players operation $_extraCharge Temporary = $extraCharge Temporary
    execute if score $_extraCharge Temporary matches 1.. positioned ~ ~-1.2 ~ run function riol.assets:core/weapon/001.bow/weapon_skill/shoot/excharge/loop
    data modify storage riol_api: DamageAPI set from storage riol_api: DamageAPI_Tmp
    data remove storage riol_api: DamageAPI_Tmp
    scoreboard players reset $_extraCharge Temporary