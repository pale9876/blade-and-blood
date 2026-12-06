use godot::{
    classes::{IAnimationPlayer, AnimationPlayer},
    prelude::*
};
use crate::time_square::{TimeSquare};

#[derive(GodotClass)]
#[class(base=AnimationPlayer)]
struct CrewAnimationPlayer
{
    #[var(get=get_time_scale)]
    time_scale: f64,

    base: Base<AnimationPlayer>
}

#[godot_api]
impl IAnimationPlayer for CrewAnimationPlayer
{
    fn init(base: Base<AnimationPlayer>) -> Self
    {
        let player = Self {
            time_scale : 0.,
            base
        };

        player
    }

}


#[godot_api]
impl CrewAnimationPlayer
{
    #[func] fn get_time_scale(&self) -> f64 {
        let _time_scale = TimeSquare::singleton().bind().scale;
        _time_scale * f64::from(self.base().get_speed_scale())
    }
}