#include "cast.h"

#include <godot_cpp/classes/world2d.hpp>
#include <godot_cpp/core/class_db.hpp>


using namespace godot;


Cast::Cast()
{
    _result = Dictionary();
    _action = Callable();
}


Cast::~Cast()
{

}


Ref<Cast> Cast::create_cast(
    Node2D* from,
    Vector2 to,
    int mask = 1,
    TypedArray<RID> exclude = TypedArray<RID>(),
    bool collide_with_area = true
)
{
    auto _cast = memnew(Cast);

    return _cast;
}


TypedArray<Dictionary> Cast::cast_point(Node2D* body, int mask, TypedArray<RID> exclude, bool collide_width_area)
{
    auto _state = body->get_world_2d()->get_direct_space_state();
    
    Ref<PhysicsPointQueryParameters2D> _query = memnew(PhysicsPointQueryParameters2D);
    _query->set_collide_with_areas(collide_width_area);
    _query->set_exclude(exclude);
    _query->set_position(body->get_global_position());
    _query->set_collision_mask(mask);

    return _state->intersect_point(_query);
}



ShapeQueryParam Cast::create_shape_param (
    CollisionShape2D* from_body_shape,
    Vector2 to_point,
    int mask = 1,
    TypedArray<RID> exclude = TypedArray<RID>(),
    bool collide_with_area = true
)
{
    if (from_body_shape == nullptr) UtilityFunctions::printerr("body shape is null");
    
    Vector2 _from_point = from_body_shape->get_global_position();
    Ref<Shape2D> _shape = from_body_shape->get_shape();
    Vector2 _motion = to_point - _from_point;
    Transform2D tf = from_body_shape->get_global_transform();

    ShapeQueryParam _param = memnew(PhysicsShapeQueryParameters2D);
    _param->set_transform(tf);
    _param->set_shape(_shape);
    _param->set_exclude(exclude);
    _param->set_motion(_motion);
    _param->set_collision_mask(mask);
    _param->set_collide_with_areas(collide_with_area);
    _param->set_collide_with_bodies(true);

    return _param;
}



Dictionary Cast::cast_shape (
    CollisionShape2D* from_body_shape,
    Vector2 to_point,
    int mask = 1,
    TypedArray<RID> exclude = TypedArray<RID>(),
    bool collide_with_area = true,
    Callable action = Callable().bind(Dictionary())
)
{
    if (from_body_shape == nullptr) UtilityFunctions::printerr("body shape is null");
    
    ShapeQueryParam _param = create_shape_param(
        from_body_shape,
        to_point,
        mask,
        exclude,
        collide_with_area
    );

    Dictionary rest_info = get_direct_space_state(from_body_shape)->get_rest_info(_param);

    if (!rest_info.is_empty())
        action.bind(rest_info).call();

    return rest_info;
}


RayQueryParam Cast::create_ray_param (
        Vector2 from,
        Vector2 to,
        int mask = 1,
        TypedArray<RID> exclude = TypedArray<RID>(),
        bool collide_with_area = true
)
{
    auto _param = PhysicsRayQueryParameters2D::create(from, to, mask, exclude);
    _param->set_collide_with_areas(collide_with_area);

    return _param;
}


Dictionary Cast::cast_ray (
    Node2D* from_body,
    Vector2 to_point,
    int mask = 1,
    TypedArray<RID> exclude = TypedArray<RID>(),
    bool collide_with_area = true,
    Callable act = Callable().bind(Dictionary())

)
{
    if (from_body == nullptr)
        return Dictionary();

    Vector2 from_point = from_body->get_global_position();
    auto _param = Cast::create_ray_param(from_point, to_point, mask, exclude, collide_with_area);
    Dictionary result = Cast::get_direct_space_state(from_body)->intersect_ray(_param);
    
    if (!result.is_empty())
    {
        act.call(result);
    }

    return result;
}



State* Cast::get_direct_space_state(Node2D* node)
{
    return node->get_world_2d()->get_direct_space_state();
}



void Cast::_bind_methods()
{
    ClassDB::bind_static_method(
        get_class_static(),
        D_METHOD(
            "cast_shape", // METHOD NAME
            "from_body_shape",
            "to_point",
            "mask",
            "exclude",
            "collide_with_area",
            "action"
        ),
        &Cast::cast_shape,
        DEFVAL(TypedArray<RID>()),
        DEFVAL(true),
        DEFVAL(Callable().bind(Dictionary()))
    );
    
    ClassDB::bind_static_method(
        get_class_static(),
        D_METHOD(
            "cast_point", // METHOD NAME
            "body",
            "mask",
            "exclude",
            "collide_with_area"
        ),
        &Cast::cast_point,
        DEFVAL(TypedArray<RID>()),
        DEFVAL(true)
    );

    ClassDB::bind_static_method(
        get_class_static(),
        D_METHOD(
            "create_shape_param", // METHOD NAME
            "from_body_shape",
            "to_point",
            "mask",
            "exclude",
            "collide_with_area"
        ),
        &Cast::create_shape_param,
        DEFVAL(TypedArray<RID>()),
        DEFVAL(true)
    );

    ClassDB::bind_static_method(
        get_class_static(),
        D_METHOD(
            "cast_ray", // METHOD NAME
            "from_body",
            "to",
            "mask",
            "exclude",
            "collide_with_area",
            "_action"
        ),
        &Cast::cast_ray,
        DEFVAL(TypedArray<RID>()),
        DEFVAL(true),
        DEFVAL(Callable().bind(Dictionary()))
    );

    ClassDB::bind_static_method(
        get_class_static(),
        D_METHOD(
            "create_cast",
            "from",
            "to",
            "mask",
            "exclude",
            "collide_with_area"
        ),
        &Cast::create_cast,
        DEFVAL(1),
        DEFVAL(TypedArray<RID>()),
        DEFVAL(true)
    );

}

