use godot::prelude::*;

#[derive(GodotClass)]
#[class(init, singleton, base=Node)]
pub struct TimeSquare
{
    #[init(val=1.0)]
    #[var(set=set_scale)]
    pub scale: f64,

    base: Base<Node>
}


#[godot_api]
impl TimeSquare
{
    #[signal] pub fn time_scale_changed();


    #[func]
    pub fn set_scale(&mut self, val: f64) {
        self.scale = val;
        self.signals().time_scale_changed().emit();
    }
}