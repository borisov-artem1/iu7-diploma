#pragma once
#include <variant>

namespace geometry
{
    struct Disk
    {
        double outerRadius = 0.0;
        double innerRadius = 0.0;
    };

    struct Cylinder
    {
        double radius = 0.0;
        double height = 0.0;
    };

    using Surface = std::variant<Disk, Cylinder>;

} // namespace geometry
