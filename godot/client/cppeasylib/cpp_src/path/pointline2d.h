#pragma once


#include <godot_cpp/classes/line2d.hpp>


using namespace godot;


class PointLine2D : public RefCounted
{
    GDCLASS(PointLine2D, RefCounted)

    private:
    

    protected:
    static
    void _bind_methods();

    public:
    

    PointLine2D();
    ~PointLine2D();

};