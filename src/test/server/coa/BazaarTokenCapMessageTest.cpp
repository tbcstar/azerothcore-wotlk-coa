/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#include "AscensionBazaarTokenCap.h"
#include <gtest/gtest.h>

TEST(BazaarTokenCapMessage, DefaultWindowReadsPerHour)
{
    EXPECT_EQ(AscensionBazaarTokenCap::LimitMessage(1250, 3600, 42),
        "你已达到每小时 1250 个市集代币的上限。你可以在 42 分钟后再次获得市集代币。");
}

TEST(BazaarTokenCapMessage, LongerWindowNamesItsOwnLength)
{
    EXPECT_EQ(AscensionBazaarTokenCap::LimitMessage(1250, 7200, 90),
        "你已达到每 2 小时 1250 个市集代币的上限。你可以在 90 分钟后再次获得市集代币。");
    EXPECT_EQ(AscensionBazaarTokenCap::LimitMessage(1250, 5400, 62),
        "你已达到每 90 分钟 1250 个市集代币的上限。你可以在 62 分钟后再次获得市集代币。");
}

TEST(BazaarTokenCapMessage, WindowWithoutWholeMinutesReadsInSeconds)
{
    EXPECT_EQ(AscensionBazaarTokenCap::LimitMessage(10, 30, 1),
        "你已达到每 30 秒 10 个市集代币的上限。你可以在 1 分钟后再次获得市集代币。");
    EXPECT_EQ(AscensionBazaarTokenCap::LimitMessage(10, 90, 2),
        "你已达到每 90 秒 10 个市集代币的上限。你可以在 2 分钟后再次获得市集代币。");
}

TEST(BazaarTokenCapMessage, RemainingTimeIsAtLeastOneMinute)
{
    EXPECT_EQ(AscensionBazaarTokenCap::LimitMessage(10, 60, 0),
        "你已达到每分钟 10 个市集代币的上限。你可以在 1 分钟后再次获得市集代币。");
}
