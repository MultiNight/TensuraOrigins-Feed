# NexusForge compat (alpha.62): upstream ran this EVERY tick -> 6-8 full-dimension
# entity selectors per tick (overworld+nether+end+per-player) causing chronic tick lag.
# Throttled to one scan pass every 60 ticks; boss HP upgrade tolerates 3s delay.
scoreboard objectives add nf_foxboss_tick dummy
scoreboard players add #nf_foxboss_tick nf_foxboss_tick 1
execute unless score #nf_foxboss_tick nf_foxboss_tick matches 60.. run return 0
scoreboard players set #nf_foxboss_tick nf_foxboss_tick 0
execute in minecraft:overworld run function foxboss:milim_stats/scan
execute in minecraft:the_nether run function foxboss:milim_stats/scan
execute in minecraft:the_end run function foxboss:milim_stats/scan
execute as @a at @s run function foxboss:milim_stats/scan
