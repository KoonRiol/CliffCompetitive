#> riol.assets:core/weapon/000.debug/book/normal_attack/_
#
#
#
#

### デバッグ本の通常攻撃
    
    # エフェクトを自分に追加
    data modify storage riol_api: CustomEffects.Argument.value set value 100.0f
    data modify storage riol_api: CustomEffects.Argument.duration._ set value 200i
    data modify storage riol_api: CustomEffects.Argument.name set value "Debug_bookのバフ"
    data modify storage riol_api: CustomEffects.Argument.type set value "mul"
    data modify storage riol_api: CustomEffects.Argument.id set value "attackDamage"
    execute store result storage riol_api: CustomEffects.Argument.owner int 1 run scoreboard players get @s OhMyDatID
    data modify storage riol_api: CustomEffects.Argument.deathReset set value 1b
    data modify storage riol_api: CustomEffects.Argument.treatable set value 1b
    data modify storage riol_api: CustomEffects.Argument.isOwner set value 1b
    function riol.cc:core/custom_effect/add
    data remove storage riol_api: CustomEffects

    #表示と音
    summon minecraft:text_display ~ ~1 ~ {billboard:"center",see_through:1b,alignment:"center",Tags:["damageDisplay"],text:[{"text":"全ダメージ強化"}]}
    particle minecraft:end_rod ~ ~1 ~ 0.2 0.2 0.2 0.15 10 force
    particle minecraft:sonic_boom ~ ~1 ~ 0.2 0.2 0.2 1 10 force
    playsound minecraft:block.smithing_table.use master @s ~ ~ ~ 2 0.8 1
    playsound minecraft:block.beacon.power_select master @s ~ ~ ~ 2 2 1
    
    # 効果中のタグとスコアを設定
    tag @s add inSkill.normal_attack
    tag @s add riol.cc.weapon.debug_book
    tag @s add riol.cc.trigger.tick
    scoreboard players set @s NormalAttackDuration 200
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.NormalAttackData.Duration set value 200

    # リセット
    tag @s remove riol.cc.trigger.left_click