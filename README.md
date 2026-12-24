# Лазурит NextBot

**Кодовое имя:** LazuritNextBot  
**Версия:** 1.0.0  
**Статус:** исходный снимок; проверка в игре ещё нужна.

## Русский

Лазурит — NextBot NPC для Garry’s Mod. У него 1000 здоровья, скорость передвижения 600 и атака, убивающая игрока с одного попадания. Он преследует ближайшего живого игрока напрямую, без navmesh, и пытается перепрыгнуть препятствие, если застрянет. Стены и высокие преграды он обходить не умеет. При убийстве игрока проигрывается звук `sound/lazurit_nextbot/bee_lazur.wav`.

### Установка

Скопируйте папку в `garrysmod/addons/lazurit_nextbot`, затем перезапустите игру или смените карту. Выберите NPC в категории NextBot.

## English

Lazurit is a NextBot NPC for Garry’s Mod. It has 1,000 health, moves at speed 600, and kills a player with one hit. It directly chases the nearest living player without navmesh and attempts to jump when stuck. It does not navigate around walls or tall obstacles. A kill plays `sound/lazurit_nextbot/bee_lazur.wav`.

### Install

Copy the folder into `garrysmod/addons/lazurit_nextbot`, then restart the game or change the map. Find the NPC in the NextBot category.

## Checks

Lua files pass `luac -p`. Garry’s Mod runtime behavior has not been verified as part of this publication.
