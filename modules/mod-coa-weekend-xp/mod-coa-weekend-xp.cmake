set_property(GLOBAL APPEND PROPERTY ACORE_MODULE_TEST_INCLUDES
    "${CMAKE_SOURCE_DIR}/modules/mod-coa-weekend-xp/src")
set_property(GLOBAL APPEND PROPERTY ACORE_MODULE_TEST_SOURCES
    "${CMAKE_SOURCE_DIR}/modules/mod-coa-weekend-xp/tests/CoAWeekendXpWindowTest.cpp"
    "${CMAKE_SOURCE_DIR}/modules/mod-coa-weekend-xp/tests/CoAWeekendXpSourceTest.cpp"
    "${CMAKE_SOURCE_DIR}/modules/mod-coa-weekend-xp/tests/CoAWeekendXpLoginNoticeTest.cpp")
