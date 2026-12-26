#> riol.assets:core/weapon/002.spear/skill/2/in_ultimate/init
#
#
# @within
#   function riol.assets:core/weapon/002.spear/skill/2/in_ultimate/_

    execute positioned 0.0 0.0 0.0 run summon marker ^ ^ ^1 {Tags:[riol.cc.pos]}
    data modify entity @s Motion set from entity @e[tag=riol.cc.pos,limit=1] Pos
    kill @e[tag=riol.cc.pos]
    function #oh_my_dat:please
    execute as @a[tag=riol.cc.summoner] store result storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].SummonEntityData.Owner int 1 run scoreboard players get @s OhMyDatID
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].SummonEntityData.AttackDuration set value 0i
    scoreboard players set @s SkillTick 0
    scoreboard players set @s SkillTick2 -2
    scoreboard players operation @s SkillTick = $WaterSpear.skill2.duration _Database
    scoreboard players operation @s AttackSpeed = $WaterSpear.skill2.speed _Database
    scoreboard players operation @s AttackSpeed += $WaterSpear.skill2.ultimate.speed _Database
    scoreboard players operation @s SkillTick += $WaterSpear.skill2.ultimate.duration _Database