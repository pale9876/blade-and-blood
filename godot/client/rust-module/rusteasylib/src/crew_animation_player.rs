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
    time_scale: f32,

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

        // let ptr = player.to_gd();
        
        // TimeSquare::singleton().bind_mut()
        //     .signals()
        //     .time_scale_changed()
        //     .connect_other(
        //         &ptr,
        //         |player| -> () {
                    
        //         }
        //     );

        player
    }

}


#[godot_api]
impl CrewAnimationPlayer
{
    #[func] fn get_time_scale(&self) -> f32 {
        TimeSquare::singleton().bind().scale * self.base().get_speed_scale()
    }
}