use gpui_kit::assets::Assets;
use gpui_kit::component::button::*;
use gpui_kit::component::label::Label;
use gpui_kit::component::scroll::ScrollableElement as _;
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

struct ComponentEntry {
    name: &'static str,
    kind: &'static str,
    description: &'static str,
}

const COMPONENTS: [ComponentEntry; 11] = [
    ComponentEntry {
        name: "Cover",
        kind: "folio-cover",
        description: "A considered opening for every document.",
    },
    ComponentEntry {
        name: "Header",
        kind: "folio-header",
        description: "Persistent context for every page.",
    },
    ComponentEntry {
        name: "Footer",
        kind: "folio-footer",
        description: "Page metadata and navigation.",
    },
    ComponentEntry {
        name: "Table of contents",
        kind: "folio-toc",
        description: "A clear map for long-form content.",
    },
    ComponentEntry {
        name: "Section",
        kind: "folio-section",
        description: "A typographic anchor for document structure.",
    },
    ComponentEntry {
        name: "Callout",
        kind: "folio-callout",
        description: "Notes, warnings, and decisions with emphasis.",
    },
    ComponentEntry {
        name: "Table",
        kind: "folio-table",
        description: "Structured information with visual rhythm.",
    },
    ComponentEntry {
        name: "Code block",
        kind: "folio-code-block",
        description: "Readable examples for technical content.",
    },
    ComponentEntry {
        name: "Quote",
        kind: "folio-quote",
        description: "Give important ideas room to breathe.",
    },
    ComponentEntry {
        name: "Figure",
        kind: "folio-figure",
        description: "Visual explanations with semantic captions.",
    },
    ComponentEntry {
        name: "Bibliography",
        kind: "folio-bibliography",
        description: "Structured references to close the loop.",
    },
];

struct Gallery {
    selected: usize,
    selected_engine: &'static str,
}

impl Gallery {
    fn component_card(selected: usize, index: usize, cx: &mut Context<Self>) -> impl IntoElement {
        let component = &COMPONENTS[index];
        let active = selected == index;
        let name = component.name;
        let kind = component.kind;
        div()
            .id(SharedString::from(format!("component-card-{index}")))
            .v_flex()
            .gap_2()
            .p_4()
            .rounded_lg()
            .border_1()
            .border_color(if active {
                cx.theme().primary
            } else {
                cx.theme().border
            })
            .bg(if active {
                cx.theme().accent
            } else {
                cx.theme().background
            })
            .cursor_pointer()
            .on_click(cx.listener(move |this, _, _, cx| {
                this.selected = index;
                cx.notify();
            }))
            .child(
                div()
                    .h_flex()
                    .items_center()
                    .justify_between()
                    .child(Label::new(name))
                    .child(
                        div()
                            .px_2()
                            .py_1()
                            .rounded_full()
                            .bg(cx.theme().muted)
                            .child(Label::new(format!("0{}", index + 1))),
                    ),
            )
            .child(
                div()
                    .text_xs()
                    .text_color(cx.theme().muted_foreground)
                    .child(kind),
            )
    }

    fn component_preview(kind: &str, engine: &str, cx: &mut Context<Self>) -> AnyElement {
        let accent = cx.theme().primary;
        let border = cx.theme().border;
        let muted = cx.theme().muted_foreground;
        let surface = cx.theme().secondary;

        match kind {
            "folio-cover" => div()
                .v_flex()
                .items_center()
                .justify_center()
                .gap_3()
                .flex_1()
                .child(Label::new("Folio Designs"))
                .child(div().h_1().w_48().rounded_full().bg(accent))
                .child(Label::new("Modern Report"))
                .child(div().text_xs().text_color(accent).child(engine.to_string()))
                .child(
                    div()
                        .text_sm()
                        .text_color(muted)
                        .child("A documentation-as-code preset"),
                )
                .into_any_element(),
            "folio-header" => div()
                .v_flex()
                .gap_4()
                .flex_1()
                .child(
                    div()
                        .h_flex()
                        .justify_between()
                        .pb_3()
                        .border_b_1()
                        .border_color(border)
                        .child(Label::new("Folio Designs"))
                        .child(
                            div()
                                .text_sm()
                                .text_color(accent)
                                .child(format!("Modern Report · {engine}")),
                        ),
                )
                .child(
                    div()
                        .h_flex()
                        .justify_between()
                        .text_sm()
                        .text_color(muted)
                        .child("Technical documentation")
                        .child("Chapter 01"),
                )
                .into_any_element(),
            "folio-footer" => div()
                .v_flex()
                .justify_end()
                .gap_4()
                .flex_1()
                .child(
                    div()
                        .h_flex()
                        .justify_between()
                        .pt_3()
                        .border_t_1()
                        .border_color(border)
                        .child(
                            div()
                                .text_sm()
                                .text_color(muted)
                                .child("Documentation as code"),
                        )
                        .child(Label::new(format!("01 · {engine}"))),
                )
                .into_any_element(),
            "folio-toc" => div()
                .v_flex()
                .gap_3()
                .flex_1()
                .child(Label::new(format!("Contents · {engine}")))
                .child(
                    div()
                        .h_flex()
                        .justify_between()
                        .border_b_1()
                        .border_color(border)
                        .pb_2()
                        .child(Label::new("01  Introduction"))
                        .child(div().text_sm().text_color(muted).child("1")),
                )
                .child(
                    div()
                        .h_flex()
                        .justify_between()
                        .border_b_1()
                        .border_color(border)
                        .pb_2()
                        .child(Label::new("02  Implementation"))
                        .child(div().text_sm().text_color(muted).child("3")),
                )
                .child(
                    div()
                        .h_flex()
                        .justify_between()
                        .child(Label::new("03  References"))
                        .child(div().text_sm().text_color(muted).child("5")),
                )
                .into_any_element(),
            "folio-section" => div()
                .v_flex()
                .gap_2()
                .flex_1()
                .child(div().text_xs().text_color(accent).child("SECTION"))
                .child(Label::new("The case for designed documentation"))
                .child(div().h_1().w_24().bg(accent))
                .child(
                    div()
                        .text_sm()
                        .text_color(muted)
                        .child(format!("Heading rhythm rendered by {engine}")),
                )
                .into_any_element(),
            "folio-callout" => div()
                .v_flex()
                .gap_2()
                .flex_1()
                .p_5()
                .rounded_lg()
                .border_l_4()
                .border_color(accent)
                .bg(cx.theme().accent)
                .child(Label::new(format!("About this preset · {engine}")))
                .child(
                    div()
                        .text_sm()
                        .text_color(muted)
                        .child("Components are defined once and implemented per engine."),
                )
                .into_any_element(),
            "folio-table" => div()
                .v_flex()
                .gap_2()
                .flex_1()
                .p_4()
                .rounded_lg()
                .border_1()
                .border_color(border)
                .child(
                    div()
                        .h_flex()
                        .justify_between()
                        .p_2()
                        .bg(surface)
                        .child(Label::new(format!("{engine} output")))
                        .child(Label::new("Output"))
                        .child(Label::new("Status")),
                )
                .child(
                    div()
                        .h_flex()
                        .justify_between()
                        .p_2()
                        .border_b_1()
                        .border_color(border)
                        .child(Label::new(engine))
                        .child(Label::new(if engine == "HTML" { "Web" } else { "PDF" }))
                        .child(div().text_sm().text_color(accent).child("Ready")),
                )
                .child(
                    div()
                        .h_flex()
                        .justify_between()
                        .p_2()
                        .child(Label::new("Semantic"))
                        .child(Label::new("Component"))
                        .child(div().text_sm().text_color(accent).child("Ready")),
                )
                .into_any_element(),
            "folio-code-block" => {
                let (language, first_line, second_line) = match engine {
                    "Typst" => (
                        "TYPST",
                        "#let message = [A semantic message]",
                        "#folio-callout(message)",
                    ),
                    "LaTeX" | "Tectonic" => (
                        "LATEX",
                        r"\begin{folioCallout}[info]{A semantic message}",
                        r"\end{folioCallout}",
                    ),
                    "Quarto" => ("QUARTO", r#"::: {.callout kind="info"}"#, ":::"),
                    "Pandoc" => ("PANDOC", r#"::: {.callout kind="info"}"#, ":::"),
                    _ => ("HTML", r#"<folio-callout kind="info">"#, "</folio-callout>"),
                };
                div()
                    .v_flex()
                    .gap_3()
                    .flex_1()
                    .p_5()
                    .rounded_lg()
                    .bg(cx.theme().foreground)
                    .child(div().text_sm().text_color(accent).child(language))
                    .child(div().text_sm().child(first_line))
                    .child(div().text_sm().text_color(muted).child(second_line))
                    .into_any_element()
            }
            "folio-quote" => {
                div()
                    .v_flex()
                    .justify_center()
                    .gap_3()
                    .flex_1()
                    .border_l_4()
                    .border_color(border)
                    .pl_5()
                    .child(div().text_lg().child(
                        "Good document design should be reusable, predictable, and readable.",
                    ))
                    .child(
                        div()
                            .text_sm()
                            .text_color(muted)
                            .child("— Folio principles"),
                    )
                    .into_any_element()
            }
            "folio-figure" => div()
                .v_flex()
                .justify_center()
                .gap_3()
                .flex_1()
                .items_center()
                .child(div().h_32().w_64().rounded_lg().bg(accent))
                .child(
                    div()
                        .text_sm()
                        .text_color(muted)
                        .child("Figure 1. Component architecture"),
                )
                .into_any_element(),
            "folio-bibliography" => div()
                .v_flex()
                .justify_center()
                .gap_3()
                .flex_1()
                .child(Label::new(format!("References · {engine}")))
                .child(
                    div()
                        .text_sm()
                        .text_color(muted)
                        .child("[1] Folio Design Principles · 2026"),
                )
                .child(
                    div()
                        .text_sm()
                        .text_color(muted)
                        .child("[2] Documentation Systems · 2025"),
                )
                .child(
                    div()
                        .text_sm()
                        .text_color(muted)
                        .child("[3] Typesetting for Teams · 2024"),
                )
                .into_any_element(),
            _ => div().flex_1().into_any_element(),
        }
    }

    fn preview(&self, cx: &mut Context<Self>) -> impl IntoElement {
        let component = &COMPONENTS[self.selected];
        let border = cx.theme().border;

        div()
            .v_flex()
            .gap_5()
            .size_full()
            .p_6()
            .rounded_lg()
            .bg(cx.theme().background)
            .border_1()
            .border_color(border)
            .child(
                div()
                    .h_flex()
                    .justify_between()
                    .items_start()
                    .child(
                        div()
                            .v_flex()
                            .gap_1()
                            .child(Label::new(component.name))
                            .child(
                                div()
                                    .text_sm()
                                    .text_color(cx.theme().muted_foreground)
                                    .child(component.description),
                            ),
                    )
                    .child(
                        div()
                            .px_3()
                            .py_1()
                            .rounded_full()
                            .bg(cx.theme().accent)
                            .child(Label::new(component.kind)),
                    ),
            )
            .child(
                div()
                    .v_flex()
                    .gap_4()
                    .flex_1()
                    .p_8()
                    .rounded_lg()
                    .bg(cx.theme().secondary)
                    .child(
                        div()
                            .h_flex()
                            .justify_between()
                            .items_center()
                            .pb_3()
                            .border_b_1()
                            .border_color(border)
                            .child(Label::new("Folio Designs"))
                            .child(
                                div()
                                    .text_sm()
                                    .text_color(cx.theme().muted_foreground)
                                    .child(self.selected_engine),
                            ),
                    )
                    .child(Self::component_preview(
                        component.kind,
                        self.selected_engine,
                        cx,
                    ))
                    .child(
                        div()
                            .mt_auto()
                            .h_flex()
                            .justify_between()
                            .items_center()
                            .pt_4()
                            .border_t_1()
                            .border_color(border)
                            .child(Label::new("Rendered component preview"))
                            .child(Label::new("v1.0.0")),
                    ),
            )
    }
}

impl Render for Gallery {
    fn render(&mut self, _: &mut Window, cx: &mut Context<Self>) -> impl IntoElement {
        let component = &COMPONENTS[self.selected];
        let engines = ["HTML", "Typst", "LaTeX", "Tectonic", "Quarto", "Pandoc"];
        let selected = self.selected;
        let mut component_cards = Vec::new();
        for index in 0..COMPONENTS.len() {
            component_cards.push(Self::component_card(selected, index, cx).into_any_element());
        }

        div()
            .v_flex()
            .size_full()
            .bg(cx.theme().background)
            .child(
                div()
                    .h_flex()
                    .items_center()
                    .justify_between()
                    .px_6()
                    .py_4()
                    .border_b_1()
                    .border_color(cx.theme().border)
                    .child(
                        div()
                            .h_flex()
                            .items_center()
                            .gap_3()
                            .child(
                                div()
                                    .size_8()
                                    .rounded_lg()
                                    .bg(cx.theme().primary)
                                    .items_center()
                                    .justify_center()
                                    .child(Label::new("F")),
                            )
                            .child(
                                div()
                                    .v_flex()
                                    .gap_0()
                                    .child(Label::new("Folio Designs"))
                                    .child(
                                        div()
                                            .text_xs()
                                            .text_color(cx.theme().muted_foreground)
                                            .child("Document design system"),
                                    ),
                            ),
                    )
                    .child(
                        div()
                            .h_flex()
                            .items_center()
                            .gap_3()
                            .child(Label::new("modern-report"))
                            .child(
                                div()
                                    .px_2()
                                    .py_1()
                                    .rounded_full()
                                    .bg(cx.theme().accent)
                                    .child(Label::new("v1.0.0")),
                            ),
                    ),
            )
            .child(
                div()
                    .h_flex()
                    .flex_1()
                    .min_h_0()
                    .child(
                        div()
                            .v_flex()
                            .w(px(265.))
                            .h_full()
                            .p_5()
                            .gap_5()
                            .border_r_1()
                            .border_color(cx.theme().border)
                            .child(
                                div()
                                    .v_flex()
                                    .gap_1()
                                    .child(Label::new("COMPONENT LIBRARY"))
                                    .child(
                                        div()
                                            .text_sm()
                                            .text_color(cx.theme().muted_foreground)
                                            .child("Choose a primitive to preview"),
                                    ),
                            )
                            .child(
                                div()
                                    .v_flex()
                                    .gap_1()
                                    .flex_1()
                                    .overflow_y_scrollbar()
                                    .children((0..COMPONENTS.len()).map(|index| {
                                        let item = &COMPONENTS[index];
                                        let active = self.selected == index;
                                        Button::new(SharedString::from(format!("nav-{index}")))
                                            .label(item.name)
                                            .when(active, |button| button.primary())
                                            .when(!active, |button| button.ghost())
                                            .on_click(cx.listener(move |this, _, _, cx| {
                                                this.selected = index;
                                                cx.notify();
                                            }))
                                    })),
                            )
                            .child(
                                div()
                                    .v_flex()
                                    .gap_1()
                                    .p_3()
                                    .rounded_lg()
                                    .bg(cx.theme().secondary)
                                    .child(Label::new("PRESET"))
                                    .child(Label::new("Modern Report"))
                                    .child(
                                        div()
                                            .text_xs()
                                            .text_color(cx.theme().muted_foreground)
                                            .child("11 components · 6 engines"),
                                    ),
                            ),
                    )
                    .child(
                        div()
                            .v_flex()
                            .gap_5()
                            .flex_1()
                            .min_w_0()
                            .p_6()
                            .overflow_y_scrollbar()
                            .child(
                                div()
                                    .v_flex()
                                    .gap_1()
                                    .child(Label::new("Component gallery"))
                                    .child(
                                        div()
                                            .text_sm()
                                            .text_color(cx.theme().muted_foreground)
                                            .child("Explore the visual language behind Folio documents."),
                                    ),
                            )
                            .child(
                                div()
                                    .h_flex()
                                    .gap_2()
                                    .children(engines.into_iter().map(|engine| {
                                        let active = self.selected_engine == engine;
                                        Button::new(SharedString::from(format!("engine-{engine}")))
                                            .label(engine)
                                            .when(active, |button| button.primary())
                                            .when(!active, |button| button.ghost())
                                            .on_click(cx.listener(move |this, _, _, cx| {
                                                this.selected_engine = engine;
                                                cx.notify();
                                            }))
                                    })),
                            )
                            .child(
                                div()
                                    .h_flex()
                                    .gap_3()
                                    .children(component_cards),
                            )
                            .child(self.preview(cx))
                            .child(
                                div()
                                    .h_flex()
                                    .justify_between()
                                    .text_xs()
                                    .text_color(cx.theme().muted_foreground)
                                    .child(format!("Selected: {}", component.kind))
                                    .child("Powered by GPUI Kit · WebAssembly"),
                            ),
                    ),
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
                selected: 0,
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
