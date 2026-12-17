from pathlib import Path
import runpy


ROOT = Path(__file__).resolve().parents[3]
MODULE = ROOT / "modules/mod-coa-challenges/src"
PRESTIGE = ROOT / "modules/mod-coa-prestige/src/CoAPrestige.cpp"


def main():
    method = runpy.run_path(str(ROOT / "apps/coa-tests/client_compat/run.py"))["method"]
    lifecycle = (MODULE / "CoA.Challenges.Lifecycle.cpp").read_text(encoding="utf-8")
    scripts = (MODULE / "CoA.Challenges.Scripts.cpp").read_text(encoding="utf-8")
    review_h = (MODULE / "CoA.Challenges.Review.h").read_text(encoding="utf-8")
    prestige = PRESTIGE.read_text(encoding="utf-8")

    validate = method(lifecycle, "uint32 ValidateChallenge(Player* player, uint32 challengeID, uint32 level)")
    assert "bool const freshPrestigeStart = IsPrestiged(player) && player->GetLevel() == 1;" in validate
    assert "repeatablePrestigeTrial" not in validate
    assert validate.index("bool const freshPrestigeStart") < validate.index("!freshPrestigeStart")
    assert validate.index("!freshPrestigeStart") < validate.index("HasCompletionLevel(guid, challengeID, level)")
    is_prestiged = method(lifecycle, "bool IsPrestiged(Player* player)")
    assert "return player && player->HasAura(COA_PRESTIGE_AURA);" in is_prestiged
    assert "constexpr uint32 COA_PRESTIGE_AURA = CoAPrestige::PRESTIGE_AURA;" in review_h
    prestige_api = (ROOT / "modules/mod-coa-prestige/src/CoA.Prestige.API.h").read_text(encoding="utf-8")
    assert "constexpr uint32 PRESTIGE_AURA = 9930831;" in prestige_api

    assert "bool const firstCompletion = !HasCompletionLevel(guid, challengeID, level);" in lifecycle
    assert "GrantChallengeRewards(player, challengeID, level, firstItemReward, firstCompletion);" in lifecycle

    hook = method(scripts, "void OnPlayerCoAPrestige(Player* player, CharacterDatabaseTransaction trans) override")
    assert 'trans->Append("DELETE FROM coa_character_condition WHERE guid = {}", guid);' in hook
    assert "DirectExecute" not in hook
    saved = method(scripts, "void OnPlayerCoAPrestigeSaved(Player* player) override")
    assert "ResetConditionFlags(guid);" in saved
    assert "UntrackOutsideInteraction(guid);" in saved
    assert "DirectExecute(" not in saved
    assert "void UntrackOutsideInteraction(uint32 guid);" in review_h

    activate = method(prestige, "bool Activate(Player* player)")
    hook_at = activate.index("sScriptMgr->OnPlayerCoAPrestige(player, trans);")
    commit_at = activate.index("reservation.Commit(trans,")
    saved_at = activate.index("sScriptMgr->OnPlayerCoAPrestigeSaved(online);")
    assert activate.index("player->GiveLevel(FirstLevel);") < hook_at
    assert activate.index("player->AddAura(PrestigedAura, player);") < hook_at
    assert hook_at < commit_at < saved_at
    assert activate.index("if (!saved)") < saved_at
    flush = method(prestige, "void FlushDeferredPrestigeSaved(Player* player)")
    assert "sScriptMgr->OnPlayerCoAPrestigeSaved(player);" in flush

    print("PASS: every challenge kind reopens only at fresh prestige start; per-cycle condition flags are "
          "deleted in the prestige transaction and their caches reset after the commit")


if __name__ == "__main__":
    main()
