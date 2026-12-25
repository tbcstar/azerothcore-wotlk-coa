#include "CoAAnticheatMgr.h"

#include "AllGameObjectScript.h"
#include "GameObject.h"
#include "MovementHandlerScript.h"
#include "Object.h"
#include "Player.h"
#include "PlayerScript.h"
#include "ScriptMgr.h"
#include "ServerScript.h"
#include "Spell.h"
#include "Unit.h"
#include "WorldPacket.h"
#include "WorldScript.h"
#include "WorldSession.h"

namespace
{
class CoAAnticheatWorldScript : public WorldScript
{
public:
    CoAAnticheatWorldScript() : WorldScript("coa_anticheat_world")
    {
    }

    void OnStartup() override
    {
        CoAAnticheat::Manager::Instance().LoadConfig();
    }

    void OnAfterConfigLoad(bool /*reload*/) override
    {
        CoAAnticheat::Manager::Instance().LoadConfig();
    }
};

class CoAAnticheatPlayerScript : public PlayerScript
{
public:
    CoAAnticheatPlayerScript() : PlayerScript("coa_anticheat_player", {
        PLAYERHOOK_ON_LOGIN,
        PLAYERHOOK_ON_LOGOUT,
        PLAYERHOOK_ON_UPDATE,
        PLAYERHOOK_ON_SPELL_CAST,
        PLAYERHOOK_ANTICHEAT_SET_CAN_FLY_BY_SERVER})
    {
    }

    void OnPlayerLogin(Player* player) override
    {
        CoAAnticheat::Manager::Instance().OnPlayerLogin(player);
    }

    void OnPlayerLogout(Player* player) override
    {
        CoAAnticheat::Manager::Instance().OnPlayerLogout(player);
    }

    void OnPlayerUpdate(Player* player, uint32 diff) override
    {
        CoAAnticheat::Manager::Instance().OnPlayerUpdate(player, diff);
    }

    void OnPlayerSpellCast(Player* player, Spell* spell, bool /*skipCheck*/) override
    {
        CoAAnticheat::Manager::Instance().OnPlayerSpellCast(player, spell);
    }

    void AnticheatSetCanFlybyServer(Player* player, bool apply) override
    {
        CoAAnticheat::Manager::Instance().SetServerCanFly(player, apply);
    }
};

class CoAAnticheatMovementScript : public MovementHandlerScript
{
public:
    CoAAnticheatMovementScript() : MovementHandlerScript("coa_anticheat_movement", { MOVEMENTHOOK_ON_PLAYER_MOVE })
    {
    }

    void OnPlayerMove(Player* player, MovementInfo movementInfo, uint32 opcode) override
    {
        CoAAnticheat::Manager::Instance().OnPlayerMove(player, movementInfo, opcode);
    }
};

class CoAAnticheatServerScript : public ServerScript
{
public:
    CoAAnticheatServerScript() : ServerScript("coa_anticheat_server")
    {
    }

    void OnPacketReceived(WorldSession* session, WorldPacket const& packet) override
    {
        CoAAnticheat::Manager::Instance().OnPacketReceived(session, packet);
    }
};

class CoAAnticheatGameObjectScript : public AllGameObjectScript
{
public:
    CoAAnticheatGameObjectScript() : AllGameObjectScript("coa_anticheat_gameobject")
    {
    }

    void OnGameObjectAddWorld(GameObject* go) override
    {
        CoAAnticheat::Manager::Instance().OnGameObjectStateChanged(go, go->GetGoState());
    }

    void OnGameObjectStateChanged(GameObject* go, uint32 state) override
    {
        CoAAnticheat::Manager::Instance().OnGameObjectStateChanged(go, state);
    }
};
}

void AddSC_coa_anticheat()
{
    new CoAAnticheatWorldScript();
    new CoAAnticheatPlayerScript();
    new CoAAnticheatMovementScript();
    new CoAAnticheatServerScript();
    new CoAAnticheatGameObjectScript();
}
