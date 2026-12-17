#> riol.assets:core/weapon/001.bow/weapon_skill/shoot/excharge/_
#
#   追加チャージの発射処理
#
# @within function riol.assets:core/weapon/001.bow/weapon_skill/shoot/_

### 実行

    #
    scoreboard players remove @s SkillTick 20
    scoreboard players operation @s SkillTick /= $10 Temporary
    scoreboard players add @s SkillTick 1
    scoreboard players operation @s SkillTick < $WindBow.exchargeLimit _Database
    scoreboard players operation $extraCharge Temporary = @s SkillTick
    execute if score $extraCharge Temporary matches 1 run function riol.assets:core/visual/view/bow/weapon_skill/shoot/1
    execute if score $extraCharge Temporary matches 2 run function riol.assets:core/visual/view/bow/weapon_skill/shoot/2
    execute if score $extraCharge Temporary matches 3 run function riol.assets:core/visual/view/bow/weapon_skill/shoot/3
    execute if score $extraCharge Temporary matches 4 run function riol.assets:core/visual/view/bow/weapon_skill/shoot/4
    execute if score $extraCharge Temporary matches 5.. run function riol.assets:core/visual/view/bow/weapon_skill/shoot/5