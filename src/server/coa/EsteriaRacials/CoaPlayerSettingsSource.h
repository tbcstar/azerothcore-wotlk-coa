/*
 * This file is part of the CoA server component. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 */

#ifndef COA_PLAYER_SETTINGS_SOURCE_H
#define COA_PLAYER_SETTINGS_SOURCE_H

#include <string_view>

namespace CoaPlayerSettingsSource
{
    constexpr char const* EsteriaRacials = "core.race_racials";

    inline bool IsMandatory(std::string_view source)
    {
        return source.rfind("core.", 0) == 0;
    }
}

#endif
