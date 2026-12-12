---
area: modules
type: fixed
audience: players
title: 组队共享的专业经验限制在同一地图实例、近距离和冷却之内
---
持有组队专业经验规则的队友过去无论身在何处都会分到经验。现在队友必须与触发者处于同一地图实例、距离不超过 CoAChallenges.ProfessionXP.PartyRadius 码，并且每名队友在 PartyCooldownMs 毫秒内只结算一次；被拒绝的请求会计入日志。
