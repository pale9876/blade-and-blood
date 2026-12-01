use godot::prelude::*;


struct RustEasylib;


mod time_square;
mod crew_animation_player;


#[gdextension()]
unsafe impl ExtensionLibrary for RustEasylib
{
    fn on_stage_init(stage:InitStage)
    {

    }
}
