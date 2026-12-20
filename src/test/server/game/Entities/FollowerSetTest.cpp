/*
 * This file is part of the AzerothCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it under
 * the terms of the GNU General Public License as published by the Free Software
 * Foundation; either version 2 of the License, or (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
 * FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License along with
 * this program. If not, see <http://www.gnu.org/licenses/>.
 */

#include "AbstractFollower.h"
#include "IntegrationTestFixture.h"
#include "TestCreature.h"
#include "gtest/gtest.h"

#include <atomic>
#include <memory>
#include <thread>
#include <vector>

namespace
{

class TestFollower : public AbstractFollower
{
public:
    explicit TestFollower(Unit* target) : AbstractFollower(target) { }
};

class FollowerSetTest : public IntegrationTestFixture
{
protected:
    void SetUp() override
    {
        IntegrationTestFixture::SetUp();
        _target = CreateTestCreature(1, 50000, TEST_FACTION_HOSTILE_TO_ALL);
    }

    TestCreature* _target = nullptr;
};

TEST_F(FollowerSetTest, FollowerTracksItsTarget)
{
    TestFollower follower(_target);

    EXPECT_EQ(follower.GetTarget(), static_cast<Unit*>(_target));
}

TEST_F(FollowerSetTest, DetachingTheFollowersClearsThem)
{
    TestFollower follower(_target);

    _target->RemoveAllFollowers();

    EXPECT_EQ(follower.GetTarget(), nullptr);
}

TEST_F(FollowerSetTest, RetargetingLeavesThePreviousTarget)
{
    TestCreature* other = CreateTestCreature(2, 50001, TEST_FACTION_HOSTILE_TO_ALL);
    TestFollower follower(_target);

    follower.SetTarget(other);

    EXPECT_EQ(follower.GetTarget(), static_cast<Unit*>(other));
    other->RemoveAllFollowers();
    EXPECT_EQ(follower.GetTarget(), nullptr);
}

// The production crash was an AbstractFollower destructor erasing from a target's follower set while
// another thread modified the same set; the unordered_set bucket chain tore and the process died
// reading a null node.
TEST_F(FollowerSetTest, ConcurrentRegistrationAndDetachKeepTheSetIntact)
{
    std::vector<std::unique_ptr<TestFollower>> followers;
    std::atomic<bool> complete{false};
    std::atomic<uint32> registered{0};

    std::thread registrar([this, &followers, &complete, &registered]
    {
        for (uint32 i = 0; i < 40000; ++i)
        {
            followers.push_back(std::make_unique<TestFollower>(_target));
            registered.fetch_add(1, std::memory_order_relaxed);
            if (followers.size() > 64)
                followers.erase(followers.begin());
        }
        complete.store(true, std::memory_order_release);
    });

    while (!complete.load(std::memory_order_acquire))
        _target->RemoveAllFollowers();

    registrar.join();
    _target->RemoveAllFollowers();

    EXPECT_EQ(registered.load(), 40000u);
    for (std::unique_ptr<TestFollower> const& follower : followers)
        EXPECT_EQ(follower->GetTarget(), nullptr);
}

}
