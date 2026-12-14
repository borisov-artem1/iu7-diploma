cmake_minimum_required(VERSION 3.21)

project(VacuumDesorption
        VERSION 1.0.0
        DESCRIPTION "Monte Carlo vacuum desorption simulation"
        LANGUAGES CXX
)



# ============================================================
# C++ configuration
# ============================================================
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# ============================================================
# Dependencies
# ============================================================
find_package(Qt6 6.5 REQUIRED COMPONENTS
        Core
        Gui
        Qml
        Quick
        QuickControls2
        Concurrent
)

qt_policy(SET QTP0004 NEW)

find_package(Threads REQUIRED)

# Sets AUTOMOC / AUTORCC / AUTOUIC and a few platform defaults
# (Qt 6.3+). Replaces the manual `set(CMAKE_AUTOMOC ON)` block.
qt_standard_project_setup(REQUIRES 6.5)

# ============================================================
# Build options
# ============================================================
option(BUILD_TESTING "Build unit tests" OFF)

# ============================================================
# Core library — strictly Qt-free
# ============================================================
add_library(vacuum_core STATIC)

target_sources(vacuum_core
    PRIVATE
        src/core/geometry/Geometry.cpp
        src/core/geometry/GeometryValidator.cpp
        src/core/simulation/Simulation.cpp
        src/core/simulation/MonteCarloEngine.cpp
        src/core/simulation/RandomGenerator.cpp
        src/core/simulation/RayTracer.cpp
        src/core/simulation/MoleculeGenerator.cpp
        src/core/analytics/Analytics.cpp
        src/core/analytics/StatisticalAnalyzer.cpp
        src/helpers/ThreadPool.cpp
    PUBLIC
        src/core/geometry/Geometry.h
        src/core/geometry/GeometryValidator.h
        src/core/geometry/Surface.h
        src/helpers/ThreadPool.h
        src/helpers/utils.h
)

target_include_directories(vacuum_core
    PUBLIC
        ${CMAKE_CURRENT_SOURCE_DIR}/src/core
    PRIVATE
        ${CMAKE_CURRENT_SOURCE_DIR}/src
)

target_link_libraries(vacuum_core PUBLIC Threads::Threads)

if(NOT WIN32)
    target_link_libraries(vacuum_core PUBLIC m)
endif()

# ============================================================
# Application layer
# ============================================================
add_library(vacuum_application STATIC)

target_sources(vacuum_application PRIVATE
        src/application/SimulationService.cpp
        src/application/GeometryService.cpp
)

target_include_directories(vacuum_application PUBLIC
        ${CMAKE_CURRENT_SOURCE_DIR}/src
)

target_link_libraries(vacuum_application
    PUBLIC
        vacuum_core
        Qt6::Core
)

# ============================================================
# Infrastructure layer
# ============================================================
add_library(vacuum_infrastructure STATIC)

target_sources(vacuum_infrastructure PRIVATE
        src/infrastructure/serialization/JsonGeometrySerializer.cpp
        src/infrastructure/export/CsvExporter.cpp
)

target_include_directories(vacuum_infrastructure PUBLIC
        ${CMAKE_CURRENT_SOURCE_DIR}/src
)

target_link_libraries(vacuum_infrastructure
    PUBLIC
        vacuum_core
        Qt6::Core
)

# ============================================================
# Main executable
# ============================================================
qt_add_executable(VacuumDesorption
        src/main.cpp

        # Controllers
        src/presentation/controllers/GeometryController.cpp
        src/presentation/controllers/GeometryController.h
        src/presentation/controllers/SimulationController.cpp
        src/presentation/controllers/SimulationController.h
        src/presentation/controllers/ResultsController.cpp
        src/presentation/controllers/ResultsController.h

        # Models
        src/presentation/models/GeometryModel.cpp
        src/presentation/models/GeometryModel.h
)

target_include_directories(VacuumDesorption PRIVATE
        ${CMAKE_CURRENT_SOURCE_DIR}/src
)

target_link_libraries(VacuumDesorption
    PRIVATE
        vacuum_application
        vacuum_infrastructure
        Qt6::Core
        Qt6::Gui
        Qt6::Qml
        Qt6::Quick
        Qt6::QuickControls2
        Qt6::Concurrent
)

# ============================================================
# QML module — replaces qmldir + qrc for QML files
# ============================================================

# Tell Qt that Theme.qml is a singleton. This is what
# replaces the manual `singleton Theme 1.0 Theme.qml` line in qmldir.
set_source_files_properties(
    src/presentation/qml/themes/Theme.qml
    PROPERTIES QT_QML_SINGLETON_TYPE TRUE
)

qt_add_qml_module(VacuumDesorption
    URI VacuumDesorption
    VERSION 1.0
    QML_FILES
        src/presentation/qml/Main.qml
        src/presentation/qml/themes/Theme.qml
        src/presentation/qml/components/AppMenu.qml
        src/presentation/qml/components/AppMenuBar.qml
        src/presentation/qml/components/AppToolBar.qml
        src/presentation/qml/components/ModelTree.qml
        src/presentation/qml/components/Viewport.qml
        src/presentation/qml/components/PropertiesPanel.qml
        src/presentation/qml/components/ConsolePanel.qml
        src/presentation/qml/components/AppStatusBar.qml

    RESOURCES
        src/presentation/resources/disk_with_hole.png
        src/presentation/resources/disk_without_hole.png
        src/presentation/resources/cylinder_with_hole.png
        src/presentation/resources/cylinder_without_hole.png
        src/presentation/resources/analytics.png
        src/presentation/resources/calculation.png
        src/presentation/resources/cancel_file.png
        src/presentation/resources/create_file.png
        src/presentation/resources/cube.png
        src/presentation/resources/open_file.png
        src/presentation/resources/retrieve_file.png
        src/presentation/resources/save_file.png
        src/presentation/resources/settings.png
        src/presentation/resources/information.png
        src/presentation/resources/tick.png
)

# ============================================================
# Compiler warnings
# ============================================================
set(VACUUM_TARGETS
        vacuum_core
        vacuum_application
        vacuum_infrastructure
        VacuumDesorption
)

if(MSVC)
    foreach(t IN LISTS VACUUM_TARGETS)
        target_compile_options(${t} PRIVATE /W4)
    endforeach()
else()
    foreach(t IN LISTS VACUUM_TARGETS)
        target_compile_options(${t} PRIVATE -Wall -Wextra -Wpedantic)
    endforeach()
endif()

# ============================================================
# Tests
# ============================================================
if(BUILD_TESTING)
    enable_testing()
    add_subdirectory(tests)
endif()