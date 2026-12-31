#include "MythicPlusCoinRules.h"
#include <cassert>
#include <cstdio>

int main()
{
    CoAMythicPlusCoins::Rules r;
    assert(CoAMythicPlusCoins::CalculateMythicCoinBase(r, 1) == 50);
    assert(CoAMythicPlusCoins::CalculateMythicCoinBase(r, 10) == 500);
    assert(CoAMythicPlusCoins::CalculateMythicCoinBase(r, 20) == 1050);
    assert(CoAMythicPlusCoins::CalculateMythicCoinBase(r, 30) == 1700);
    assert(CoAMythicPlusCoins::CalculateMythicCoinBase(r, 40) == 2450);
    assert(CoAMythicPlusCoins::CalculateMythicCoinRunTotal(r, 1, true, 0.60) == 73);
    assert(CoAMythicPlusCoins::CalculateMythicCoinRunTotal(r, 10, true, 0.60) == 725);
    assert(CoAMythicPlusCoins::CalculateMythicCoinRunTotal(r, 20, true, 0.30) == 1208);
    assert(CoAMythicPlusCoins::CalculateMythicCoinRunTotal(r, 40, false, 0.0) == 1470);
    assert(CoAMythicPlusCoins::CalculateMythicCoinRunTotal(r, 40, true, 0.60) == 3553);
    assert(CoAMythicPlusCoins::CalculateMythicCoinTimeMultiplier(r, false, 0.9) == 0.60);
    assert(CoAMythicPlusCoins::CalculateMythicCoinTimeMultiplier(r, true, 0.1999) == 1.00);
    assert(CoAMythicPlusCoins::CalculateMythicCoinTimeMultiplier(r, true, 0.20) == 1.15);
    assert(CoAMythicPlusCoins::CalculateMythicCoinTimeMultiplier(r, true, 0.3999) == 1.15);
    assert(CoAMythicPlusCoins::CalculateMythicCoinTimeMultiplier(r, true, 0.40) == 1.30);
    assert(CoAMythicPlusCoins::CalculateMythicCoinTimeMultiplier(r, true, 0.5499) == 1.30);
    assert(CoAMythicPlusCoins::CalculateMythicCoinTimeMultiplier(r, true, 0.55) == 1.45);
    assert(CoAMythicPlusCoins::CalculateMythicFirstClear(20, 50, 2) == 90);
    assert(CoAMythicPlusCoins::CalculateMythicFirstClear(1, 50, 2) == 52);
    r.softQuadraticEnable = false;
    assert(CoAMythicPlusCoins::CalculateMythicCoinBase(r, 40) == 2000);
    r.softQuadraticEnable = true;
    r.quadraticStartLevel = 15;
    r.quadraticFactor = 1.0;
    assert(CoAMythicPlusCoins::CalculateMythicCoinBase(r, 20) == 1025);
    std::puts("mythic_plus_coin_rules: OK");
    return 0;
}
