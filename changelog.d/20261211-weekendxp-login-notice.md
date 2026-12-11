---
area: modules
type: changed
audience: players
title: Weekend experience login notice now appears only while the bonus pays, once per login
---

A player who logs in while the weekend bonus is actually running receives one yellow system message
(`Player::SendSystemMessage`) per login: `{name}，你好，周末啦，已为你开启了双倍经验，祝你玩得愉快！`.
It is not sent when the window is closed, the multiplier does not exceed 1, the feature is disabled,
or the player is a bot, so nobody is told about a bonus that pays nothing.

New keys: `CoA.WeekendXP.LoginNotice.Enable` (default 1) and `CoA.WeekendXP.LoginNoticeText`
(default text above; supports `{name}`, `{rate}` and `{time}`). The older `CoA.WeekendXP.LoginNotice`
key is still read when the new one is absent, so existing configurations keep their setting.
