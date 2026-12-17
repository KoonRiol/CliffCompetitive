#> riol.assets:core/weapon/001.bow/weapon_skill/shoot/excharge
#
#   追加チャージのダメージ処理
#
# @within
#   function riol.assets:core/weapon/001.bow/weapon_skill/shoot/hit
#   function riol.assets:core/weapon/001.bow/weapon_skill/shoot/excharge/loop
    execute if score $_extraCharge Temporary matches 1.. run function riol.cc:core/damage/_
    scoreboard players remove $_extraCharge Temporary 1

    execute as @e[tag=riol.cc.attacker,limit=1,sort=nearest] run function #oh_my_dat:please
    function riol.assets:core/weapon/001.bow/skill/passive/hit

    #tellraw @a [{nbt:WindBow_ExDamage.DamageAPI.Argument.Damage,storage:"riol_api:"}]
    execute if score $_extraCharge Temporary matches 1.. run function riol.assets:core/weapon/001.bow/weapon_skill/shoot/excharge/loop