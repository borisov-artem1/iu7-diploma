#include "Geometry.h"

namespace geometry
{
    Surface& Geometry::getSurface(std::size_t index)
    {
        return m_geometryVector.at(index);
    }

    const Surface& Geometry::getSurface(std::size_t index) const
    {
        return m_geometryVector.at(index);
    }


    bool Geometry::empty() const noexcept
    {
        return m_geometryVector.empty();
    }

    void Geometry::addSurface(Surface surface)
    {
        m_geometryVector.emplace_back(surface);
    }

    std::size_t Geometry::size() const noexcept
    {
        return m_geometryVector.size();
    }

    bool Geometry::removeSurface(const std::size_t index)
    {
        if (index >= m_geometryVector.size()) return false;

        m_geometryVector.erase(m_geometryVector.begin() + static_cast<std::ptrdiff_t>(index));
        return true;
    }
} // namespace geometry
