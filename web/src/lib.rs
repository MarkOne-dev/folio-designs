use gpui_kit::assets::Assets;
use gpui_kit::component::button::*;
use gpui_kit::component::label::Label;
use gpui_kit::component::*;
use gpui_kit::prelude::*;
use gpui_kit::*;
use std::borrow::Cow;
use std::cell::RefCell;
use wasm_bindgen::prelude::*;

#[cfg(target_family = "wasm")]
thread_local! {
    static APPLICATION: RefCell<Option<ApplicationHandle>> = const { RefCell::new(None) };
}

struct Gallery {
    selected_engine: &'static str,
}

impl Gallery {
    fn component_row(name: &'static str, kind: &'static str) -> impl IntoElement {
        div()
            .h_flex()
            .justify_between()
            .items_center()
            .w_full()
            .p_3()
            .border_b_1()
            .child(Label::new(name))
            .child(Label::new(kind))
    }
}

impl Render for Gallery {
    fn render(&mut self, _: &mut Window, cx: &mut Context<Self>) -> impl IntoElement {
        let engine = self.selected_engine;
        div()
            .v_flex()
            .size_full()
            .p_8()
            .gap_6()
            .child(
                div()
                    .v_flex()
                    .gap_2()
                    .child(Label::new("Folio Designs"))
                    .child(Label::new("Reusable document components"))
                    .child(Label::new("WebAssembly gallery powered by GPUI Kit")),
            )
            .child(
                div()
                    .h_flex()
                    .items_center()
                    .gap_3()
                    .child(Label::new("Preview engine"))
                    .child(
                        Button::new("typst")
                            .label(engine)
                            .primary()
                            .on_click(cx.listener(|this, _, _, _| {
                                this.selected_engine = "Typst";
                            })),
                    ),
            )
            .child(
                div()
                    .v_flex()
                    .gap_1()
                    .w_full()
                    .child(Label::new("COMPONENTS"))
                    .child(Self::component_row("Cover", "folio-cover"))
                    .child(Self::component_row("Header", "folio-header"))
                    .child(Self::component_row("Footer", "folio-footer"))
                    .child(Self::component_row("Table of contents", "folio-toc"))
                    .child(Self::component_row("Callout", "folio-callout"))
                    .child(Self::component_row("Table", "folio-table"))
                    .child(Self::component_row("Code block", "folio-code-block"))
                    .child(Self::component_row("Quote", "folio-quote"))
                    .child(Self::component_row("Figure", "folio-figure"))
                    .child(Self::component_row("Bibliography", "folio-bibliography")),
            )
    }
}

#[cfg(target_family = "wasm")]
fn web_application() -> Application {
    gpui_platform::single_threaded_web()
}

#[wasm_bindgen]
pub fn run() -> Result<(), JsValue> {
    console_error_panic_hook::set_once();
    let _ = console_log::init_with_level(log::Level::Info);
    tracing_wasm::set_as_global_default();

    #[cfg(target_family = "wasm")]
    gpui_platform::web_init();

    #[cfg(target_family = "wasm")]
    let app = web_application();
    #[cfg(not(target_family = "wasm"))]
    let app = gpui_kit::application();

    let app = app.with_assets(Assets::new("/folio-designs/"));
    let launch = |cx: &mut App| {
        gpui_kit::init(cx);
        let ui_font = Cow::Borrowed(include_bytes!("../fonts/Inter-Regular.ttf").as_slice());
        let mono_font =
            Cow::Borrowed(include_bytes!("../fonts/JetBrainsMono-Regular.ttf").as_slice());
        let system_font =
            Cow::Borrowed(include_bytes!("../fonts/IBMPlexSans-Regular.ttf").as_slice());
        cx.text_system()
            .add_fonts(vec![ui_font, mono_font, system_font])
            .expect("Failed to load embedded fonts");
        gpui_kit::open_window(WindowOptions::default(), cx, |_, cx| {
            cx.new(|_| Gallery {
                selected_engine: "HTML",
            })
        })
        .detach_and_log_err(cx);
        cx.activate(true);
    };

    #[cfg(target_family = "wasm")]
    APPLICATION.with(|application| {
        *application.borrow_mut() = Some(app.run_embedded(launch));
    });
    #[cfg(not(target_family = "wasm"))]
    app.run(launch);

    Ok(())
}
