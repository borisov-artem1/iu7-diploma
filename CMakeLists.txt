cmake_minimum_required(VERSION 3.16)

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

# Qt: automatic processing of QObject and resources
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC OFF)

# ============================================================
# Build options
# ============================================================

option(BUILD_TESTING "Build unit tests" OFF)

# ============================================================
# Dependencies
# ============================================================

find_package(Qt5 5.15 REQUIRED COMPONENTS
        Core
        Gui
        Qml
        Quick
        QuickControls2
        Concurrent
)



# ============================================================
# Core library
# Independent of Qt
# ============================================================

add_library(vacuum_core STATIC)

target_sources(vacuum_core
        PUBLIC
        src/core/geometry/Geometry.cpp
        src/core/geometry/Geometry.h
        src/core/geometry/GeometryValidator.cpp
        src/core/geometry/GeometryValidator.h
        src/core/geometry/Surface.h

        # Simulation
        src/core/simulation/Simulation.cpp
        src/core/simulation/MonteCarloEngine.cpp
        src/core/simulation/RandomGenerator.cpp
        src/core/simulation/RayTracer.cpp
        src/core/simulation/MoleculeGenerator.cpp

        # Analytics
        src/core/analytics/Analytics.cpp
        src/core/analytics/StatisticalAnalyzer.cpp

        PRIVATE
        src/helpers/ThreadPool.cpp
        src/helpers/ThreadPool.h
        src/helpers/utils.h
)

target_include_directories(vacuum_core
        PUBLIC
        ${CMAKE_CURRENT_SOURCE_DIR}/src/core
)

target_compile_features(vacuum_core PUBLIC cxx_std_17)

# ============================================================
# Application layer
# ============================================================

add_library(vacuum_application STATIC)

target_sources(vacuum_application PRIVATE
        src/application/SimulationService.cpp
        src/application/GeometryService.cpp
)

target_include_directories(vacuum_application
        PUBLIC
        ${CMAKE_CURRENT_SOURCE_DIR}/src
)

target_link_libraries(vacuum_application
        PUBLIC
        vacuum_core
)

# ============================================================
# Infrastructure layer
# ============================================================

add_library(vacuum_infrastructure STATIC)

target_sources(vacuum_infrastructure PRIVATE
        src/infrastructure/serialization/JsonGeometrySerializer.cpp
        src/infrastructure/export/CsvExporter.cpp
)

target_include_directories(vacuum_infrastructure
        PUBLIC
        ${CMAKE_CURRENT_SOURCE_DIR}/src
)

target_link_libraries(vacuum_infrastructure
        PUBLIC
        vacuum_core
        Qt5::Core
)

# ============================================================
# QML resources
# ============================================================

#qt5_add_resources(QML_RESOURCES
#        resources.qrc
#)

# ============================================================
# Main application
# ============================================================

add_executable(VacuumDesorption)

target_sources(VacuumDesorption PRIVATE
        src/main.cpp

        # Controllers
        src/presentation/controllers/GeometryController.cpp
        src/presentation/controllers/SimulationController.cpp
        src/presentation/controllers/ResultsController.cpp

        # Models
        src/presentation/models/GeometryModel.cpp

        # QML resources
        resources.qrc
)

target_include_directories(VacuumDesorption
        PRIVATE
        ${CMAKE_CURRENT_SOURCE_DIR}/src
)

target_link_libraries(VacuumDesorption
        PRIVATE
        vacuum_application
        vacuum_infrastructure

        Qt5::Core
        Qt5::Gui
        Qt5::Qml
        Qt5::Quick
        Qt5::QuickControls2
        Qt5::Concurrent
)

# ============================================================
# Compiler warnings
# ============================================================

if(MSVC)
    target_compile_options(vacuum_core PRIVATE
            /W4
    )

    target_compile_options(vacuum_application PRIVATE
            /W4
    )

    target_compile_options(vacuum_infrastructure PRIVATE
            /W4
    )

    target_compile_options(VacuumDesorption PRIVATE
            /W4
    )
else()
    foreach(target
            vacuum_core
            vacuum_application
            vacuum_infrastructure
            VacuumDesorption
    )
        target_compile_options(${target} PRIVATE
                -Wall
                -Wextra
                -Wpedantic
        )
    endforeach()
endif()

# ============================================================
# Tests
# ============================================================

if(BUILD_TESTING)
    enable_testing()
    add_subdirectory(tests)
endif()