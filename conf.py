"""Declarative Sphinx configuration shared by the CLI and Read the Docs."""

project = "Fornvyr"
language = "sv"
extensions = ["myst_parser"]
source_suffix = {".md": "markdown", ".rst": "restructuredtext"}
root_doc = "index"
exclude_patterns = ["_build", "tmp", ".*", "**/.*", "**/node_modules", "README.md", "**/README.md"]
myst_heading_anchors = 6
nitpicky = True

html_theme = "alabaster"
html_title = "Fornvyr"
html_show_sourcelink = False
templates_path = ["engineering/documentation/templates"]
html_static_path = ["engineering/documentation/static"]
html_sidebars = {"**": ["fornvyr-navigation.html"]}
html_theme_options = {
    "description": "Ett rollspel i Mundor · 1280",
    "base_bg": "#171512",
    "body_bg": "#211e19",
    "body_text": "#e8ddc5",
    "link": "#dfbd78",
    "link_hover": "#fff0ca",
    "page_width": "1280px",
    "sidebar_width": "260px",
}
pygments_style = "monokai"
# Preserve SVG fragment navigation at the same relative paths as in the source.
html_extra_path = ["engineering/documentation/assets"]
