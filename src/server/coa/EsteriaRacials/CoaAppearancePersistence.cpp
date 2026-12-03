#include "CharacterDatabase.h"
#include "CoACustomRaces.h"
#include "Player.h"
#include "ScriptMgr.h"

namespace
{
    class CoaAppearancePersistence final : public PlayerScript
    {
    public:
        CoaAppearancePersistence() : PlayerScript("CoaAppearancePersistence", { PLAYERHOOK_ON_LOGIN }) { }

        void OnPlayerLogin(Player* player) override
        {
            if (!CoACustomRaces::IsEnabled())
                return;

            uint32 const guid = player->GetGUID().GetCounter();

            CharacterDatabasePreparedStatement* stmt = CharacterDatabase.GetPreparedStatement(CHAR_SEL_BODY_SHAPE);
            stmt->SetData(0, guid);
            player->LoadBodyShape(CharacterDatabase.Query(stmt));

            stmt = CharacterDatabase.GetPreparedStatement(CHAR_SEL_RETAIL_LOOK);
            stmt->SetData(0, guid);
            player->LoadRetailLook(CharacterDatabase.Query(stmt));

            stmt = CharacterDatabase.GetPreparedStatement(CHAR_SEL_FORM_LOOK);
            stmt->SetData(0, guid);
            player->LoadFormLook(CharacterDatabase.Query(stmt));

            stmt = CharacterDatabase.GetPreparedStatement(CHAR_SEL_EXTENDED_APPEARANCE);
            stmt->SetData(0, guid);
            if (PreparedQueryResult extra = CharacterDatabase.Query(stmt))
                player->SetExtraAppearance((*extra)[0].Get<uint64>());

            player->SendBodyShapeTo(player);
            player->SendRetailLookTo(player);
            player->BroadcastAppearance();
        }
    };
}

void AddSC_CoaAppearancePersistence()
{
    new CoaAppearancePersistence();
}
