#pragma once
#include "Surface.h"
#include <vector>
#include <cstddef>

namespace geometry
{
    class Geometry
    {
    public:
        void addSurface(Surface surface);

        [[nodiscard]] bool removeSurface(std::size_t index);

        Surface& getSurface(std::size_t index);
        const Surface& getSurface(std::size_t index) const;

        std::size_t size() const noexcept;

        bool empty() const noexcept;
    private:
        std::vector<Surface> m_geometryVector;
    };
} // namespace geometry
