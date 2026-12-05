// the frame of the main window: it has none of its own, so the menu bar moves it,
// its buttons minimize, maximize and close it, and its edges resize it
use slint::ComponentHandle;
use slint::platform::WindowEvent;
use slint::winit_030::WinitWindowAccessor;
use slint::winit_030::winit::window::ResizeDirection;

use crate::App;

pub fn setup(ui: &App) {
    let weak = ui.as_weak();
    ui.on_drag_window(move || {
        if let Some(ui) = weak.upgrade() {
            // the system moves the window, so snapping to the edges of the screen still works
            ui.window().with_winit_window(|window| {
                let _ = window.drag_window();
            });
        }
    });

    let weak = ui.as_weak();
    ui.on_resize_window(move |side| {
        let direction = match side.as_str() {
            "n" => ResizeDirection::North,
            "s" => ResizeDirection::South,
            "e" => ResizeDirection::East,
            "w" => ResizeDirection::West,
            "ne" => ResizeDirection::NorthEast,
            "nw" => ResizeDirection::NorthWest,
            "se" => ResizeDirection::SouthEast,
            "sw" => ResizeDirection::SouthWest,
            _ => return,
        };
        if let Some(ui) = weak.upgrade() {
            ui.window().with_winit_window(|window| {
                let _ = window.drag_resize_window(direction);
            });
        }
    });

    let weak = ui.as_weak();
    ui.on_minimize_window(move || {
        if let Some(ui) = weak.upgrade() {
            ui.window().set_minimized(true);
        }
    });

    let weak = ui.as_weak();
    ui.on_maximize_window(move || {
        if let Some(ui) = weak.upgrade() {
            let maximized = !ui.window().is_maximized();
            ui.window().set_maximized(maximized);
            ui.set_is_maximized(maximized);
        }
    });

    // the same way as the close button of a frame, so the questions about a render or unsaved changes still come
    let weak = ui.as_weak();
    ui.on_close_window(move || {
        if let Some(ui) = weak.upgrade() {
            ui.window().dispatch_event(WindowEvent::CloseRequested);
        }
    });

    let weak = ui.as_weak();
    ui.on_reshaped(move || {
        if let Some(ui) = weak.upgrade() {
            let maximized = ui.window().is_maximized();
            if ui.get_is_maximized() != maximized {
                ui.set_is_maximized(maximized);
            }
        }
    });
}
