#pragma once


#include <godot_cpp/variant/typed_array.hpp>


#include <godot_cpp/variant/rid.hpp>
#include <godot_cpp/classes/physics_shape_query_parameters2d.hpp>
#include <godot_cpp/classes/node2d.hpp>
#include <godot_cpp/classes/shape2d.hpp>
#include <godot_cpp/classes/collision_shape2d.hpp>
#include <godot_cpp/classes/physics_ray_query_parameters2d.hpp>
#include <godot_cpp/classes/world2d.hpp>
#include <godot_cpp/classes/physics_direct_space_state2d.hpp>
#include <godot_cpp/classes/character_body2d.hpp>
#include <godot_cpp/classes/area2d.hpp>
#include <godot_cpp/classes/ref.hpp>


using namespace godot;


class Cast : public RefCounted
{
    GDCLASS (Cast, RefCounted)

    private:
    Dictionary _result = Dictionary();
    Callable _action;

    void set_result(Dictionary val){ _result = val; }
    void regist_action();


    protected:
    static void _bind_methods();


    public:
    Cast();
    ~Cast();


    static
    Ref<Cast> create_cast(
        Node2D* from,
        Vector2 to,
        int mask,
        TypedArray<RID> exclude,
        bool collide_with_area
    );


    static
    PhysicsDirectSpaceState2D* get_direct_space_state(Node2D* node);
    

    static
    Dictionary cast_shape (
        CollisionShape2D* from_body_shape,
        Vector2 to_point,
        int mask,
        TypedArray<RID> exclude,
        bool collide_with_area
    );


    static
    Ref<PhysicsShapeQueryParameters2D> create_shape_param (
        CollisionShape2D* from_body_shape,
        Vector2 to_point,
        int mask,
        TypedArray<RID> exclude,
        bool collide_with_area
    );


    static
    Dictionary cast_ray (
        Node2D* from_body,
        Vector2 to_point,
        int mask,
        TypedArray<RID> exclude,
        bool collide_with_area,
        Callable act
    );


    static
    Ref<PhysicsRayQueryParameters2D> create_ray_param (
        Vector2 from,
        Vector2 to,
        int mask,
        TypedArray<RID> exclude,
        bool collide_with_area
    );
};