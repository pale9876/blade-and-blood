use godot::{classes::{INode, Node}, global::maxf, prelude::*};

use crate::time_square::TimeSquare;

struct RustEasylib;


mod time_square;
mod crew_animation_player;


#[derive(GodotClass)]
#[class(init, base=Node)]
struct TSTimer
{
    start: bool,
    wait_time: f64,
    
    base: Base<Node>
}

#[godot_api]
impl INode for TSTimer
{
    fn process(&mut self, _delta: f64)
    {
        if self.start
        {
            let time_scale = TimeSquare::singleton().bind().scale;
            
            self.wait_time = maxf(
                self.wait_time - _delta * time_scale, 0.
            );

            if self.start && self.wait_time == 0.
            {
                self.signals().timeout().emit();
                self.start = false;
            }
        }
    }
}


#[godot_api]
impl TSTimer
{
    #[signal] pub fn timeout();

    #[func]
    pub fn start(&mut self, time: f64)
    {
        self.wait_time = time;
        self.start = true;
    }
}


#[gdextension(entry_symbol = rusteasylib)]
unsafe impl ExtensionLibrary for RustEasylib
{
    fn on_stage_init(stage:InitStage)
    {

    }
}
