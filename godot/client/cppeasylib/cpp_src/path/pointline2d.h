#pragma once


#include <godot_cpp/classes/line2d.hpp>


using namespace godot;


class PointLine2D : public RefCounted
{
    GDCLASS(PointLine2D, RefCounted)

    protected:
    static void bind_methods();

};