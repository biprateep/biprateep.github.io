# al-folio Blog & Tutorial Reference Guide

> **Note:** This directory (`docs/`) is listed under `exclude:` in `_config.yml`, so this reference file is for local authoring only and is not published to the built site.

This site runs **al-folio** (February 2024 snapshot; Jekyll + Kramdown/GFM + Rouge + Bootstrap 4 / MDB + MathJax 3). The 26 original demo posts were removed in commit `f62a983`, and unused template assets were cleaned out of `assets/`. This guide preserves every native blog, tutorial, and embed feature available in this version of the theme, along with exact `git show` commands to recover any original demo post from commit `f62a983~1`.

---

## Quick Feature Support Matrix (This al-folio Version)

| Feature | Supported Natively? | Activation / Syntax |
| :--- | :--- | :--- |
| Standard post (`layout: post`) | Yes | `_layouts/post.liquid` |
| Distill technical article (`layout: distill`) | Yes | `_layouts/distill.liquid` |
| Beginning TOC (`toc.beginning`) | Yes | `jekyll-toc` (`{% toc %}`) |
| Sidebar TOC (`toc.sidebar: left \| right`) | Yes | `bootstrap-toc` |
| MathJax 3 equations & AMS numbering | Yes | `enable_math: true` (already enabled) |
| Rouge syntax highlighting + copy button | Yes | Fenced blocks / `{% highlight lang linenos %}` |
| Responsive WebP + zoomable figures | Yes | `{% include figure.liquid zoomable=true %}` |
| Image carousel (`images.slider`) | Yes | Swiper (`<swiper-container>`) |
| Image before/after (`images.compare`) | Yes | `img-comparison-slider` |
| Image lightbox (`images.spotlight`) | **No** | Not installed in this al-folio version |
| Tabbed panels (`tabs` / `jekyll-tabs`) | **No** | Not installed in this al-folio version (use `{% details %}` instead) |
| Audio & Video (`audio.liquid`, `video.liquid`) | Yes | Local files or YouTube/Vimeo embeds |
| Jupyter Notebook embed | Yes | `jekyll-jupyter-notebook` (`{% jupyter_notebook %}`) |
| Bootstrap Table (`pretty_table: true`) | Yes | `bootstrap-table` (do not combine with `code_diff`) |
| Callout blockquotes (tip/warning/danger) | Yes | `{: .block-tip }`, `{: .block-warning }`, `{: .block-danger }` |
| Collapsible details box | Yes | `{% details Caption %}...{% enddetails %}` (`_plugins/details.rb`) |
| BibTeX citations in posts | Yes | `jekyll-scholar` (`{% cite %}`) + `related_publications: true` |
| Chart.js / ECharts / Vega-Lite | Yes | `chart.chartjs` / `chart.echarts` / `chart.vega_lite` |
| Plotly interactive plots | Via `<iframe>` | Export HTML with `fig.write_html(...)` (no fenced `plotly` block) |
| Mermaid diagrams (optional D3 zoom) | Yes | `mermaid.enabled: true`, `mermaid.zoomable: true` |
| Leaflet / GeoJSON interactive maps | Yes | `map: true` + `geojson` fenced block |
| Diff2html code diffs | Yes | `code_diff: true` + `diff2html` fenced block |
| TikZJax LaTeX diagrams | Yes | `tikzjax: true` + `<script type="text/tikz">` |
| Pseudocode (`pseudocode.js`) | **No** | Not installed in this al-folio version |
| Giscus / Disqus comments | **Disabled** | Intentionally turned off in `_config.yml` & CI |

---

## 1. Standard Post Frontmatter & Features (`layout: post`)

Create posts in `_posts/` using the filename format `YYYY-MM-DD-url-slug.md`. Permalinks resolve to `/blog/:year/:title/` (configured in `_config.yml`).

### Complete Copy-Pasteable Frontmatter Template

```yaml
---
layout: post
title: Your Post Title
date: 2026-09-01 10:00:00-0400
description: One-sentence summary shown on the /blog/ index and meta tags.
tags: astrophysics machine-learning        # space-separated string or YAML list
categories: tutorials                      # space-separated string or YAML list
author: Biprateep Dey                      # optional; shown in post-meta
meta: Optional extra metadata              # optional; shown after author
thumbnail: assets/img/posts/my-thumb.png   # optional; 3-col preview on /blog/
featured: false                            # true pins post to featured cards on /blog/
related_posts: true                        # defaults to true; set false to hide related posts
related_publications: false                # true renders References from {% cite %} tags
pretty_table: false                        # true loads Bootstrap Table (avoid with code_diff)
giscus_comments: false                     # keep false (Giscus is disabled on this site)
toc:
  beginning: false                         # true inserts inline TOC at top of article
  # sidebar: left                          # or "right" (use EITHER beginning OR sidebar)
images:
  slider: false                            # true loads Swiper carousel
  compare: false                           # true loads img-comparison-slider
chart:
  chartjs: false
  echarts: false
  vega_lite: false
mermaid:
  enabled: false
  zoomable: false
map: false                                 # true loads Leaflet for geojson blocks
code_diff: false                           # true loads diff2html (avoid with pretty_table)
tikzjax: false                             # true loads TikZJax for <script type="text/tikz">
# redirect: https://example.com/external   # or /assets/pdf/file.pdf
# _styles: >                               # optional post-scoped CSS injected into <style>
#   .my-custom-class { font-size: 0.95rem; }
---
```

### Key Frontmatter Features Explained

- **Table of Contents (`toc`)**:
  - **Beginning TOC**: set `toc: { beginning: true }`. `_layouts/post.liquid` renders `{% toc %}` (via `jekyll-toc`) above the article body with a horizontal rule.
  - **Sidebar TOC**: set `toc: { sidebar: left }` or `toc: { sidebar: right }`. `_layouts/default.liquid` wraps the page in a 3/9 Bootstrap grid with a sticky `#toc-sidebar` populated by `bootstrap-toc`. To shorten a long heading's label in the sidebar, place `{:data-toc-text="Short Label"}` immediately after the heading:
    ```markdown
    ## A Very Long Section Title for the Article
    {:data-toc-text="Short Title"}
    ```
- **Tags & Categories (`tags`, `categories`)**:
  - `jekyll-archives` automatically generates archive pages at `/blog/:year/`, `/blog/tag/:name/`, and `/blog/category/:name/`.
  - To highlight specific tags or categories in the pill bar at the top of `/blog/`, populate `display_tags` and/or `display_categories` in `_config.yml`.
- **Thumbnails & Featured Posts (`thumbnail`, `featured`)**:
  - `thumbnail: assets/img/...` displays a right-aligned card image beside the post entry on `/blog/`.
  - `featured: true` pins the post into the 2- or 3-column card grid above the main chronological post list on `/blog/`.
- **Redirects (`redirect`)**:
  - Set `redirect: /assets/pdf/slides.pdf` (internal asset) or `redirect: https://example.com/post` (external URL). On `/blog/` and the homepage `latest_posts` list, the post title links directly to the target (with an external-link icon for URLs containing `://`); visiting the post URL triggers a 3-second `<meta http-equiv="refresh">`.
  - External RSS feeds can also be pulled automatically via `external_sources` in `_config.yml` (`_plugins/external-posts.rb`).
- **Related Publications (`related_publications: true`)**:
  - Appends a `## References` section rendered via `{% bibliography --cited_in_order %}` for all `{% cite %}` keys used in the post (drawn from `_bibliography/papers.bib`).
- **Bootstrap Tables (`pretty_table: true`)**:
  - Loads Bootstrap Table CSS/JS for sortable, searchable, paginated HTML tables (including JSON-backed tables via `data-toggle="table"` and `data-url="..."`).
  - **Caveat:** Bootstrap Table conflicts with `diff2html` (`code_diff: true`); do not enable both on the same post.
- **Image Sliders & Comparisons (`images.slider`, `images.compare`)**:
  - See [Section 3.5](#35-advanced-image-components-slider--comparison).
  - *Note on `images.spotlight` and `tabs`:* Spotlight.js image galleries (`images.spotlight`) and `jekyll-tabs` (`tabs: true`) were added in later al-folio releases and are **not** present in this repository's `Gemfile`, `_includes/head.liquid`, or `_includes/scripts/`. For expandable/grouped content, use the built-in `{% details %}` block (Section 3.8).
- **Comments (`giscus_comments`, `disqus_comments`)**:
  - **Disabled on this site.** The `giscus:` block was removed from `_config.yml`, the CI injection step was removed from `.github/workflows/deploy.yml`, and `disqus_shortname` is empty. Keep `giscus_comments: false` (or omit it).

---

## 2. Distill-Style Technical Article / Tutorial (`layout: distill`)

Use `layout: distill` (`_layouts/distill.liquid`) for long-form interactive scientific essays and tutorials modeled after [Distill.pub](https://distill.pub/)—with author bylines, hoverable citations, margin footnotes, and wide figure layouts.

### Copy-Pasteable Distill Template

```yaml
---
layout: distill
title: Interactive Tutorial Title
description: Concise subtitle displayed under the main Distill title banner.
date: 2026-09-01
tags: tutorial astrophysics
featured: false
giscus_comments: false

authors:
  - name: Biprateep Dey
    url: "https://biprateep.github.io"
    affiliations:
      name: University of Pittsburgh
      url: "https://www.physicsandastronomy.pitt.edu/"

# Place BibTeX file at assets/bibliography/<filename>
bibliography: 2026-09-01-my-tutorial.bib

# Manual TOC: each name MUST match the heading text (slugified for #anchors)
toc:
  - name: Introduction
  - name: Mathematical Formulation
    subsections:
      - name: Prior Specification
      - name: Posterior Inference
  - name: Interactive Exploration

# Optional page-specific CSS
_styles: >
  .highlight-box {
    padding: 1rem;
    border-radius: 4px;
  }
---
```

### Distill-Specific Markup & Layouts

1. **Citations (`<d-cite>`)**:
   - Store references in `assets/bibliography/<name>.bib` and set `bibliography: <name>.bib` in frontmatter.
   - Cite inline with `<d-cite key="gregor2015draw"></d-cite>` or multiple keys separated by commas `<d-cite key="key1,key2"></d-cite>`. Hovering displays the full reference, and `<d-appendix>` automatically populates `<d-citation-list>`.
2. **Footnotes (`<d-footnote>`)**:
   - Insert inline anywhere: `Some claim.<d-footnote>Hoverable margin note and appendix footnote.</d-footnote>`
   - Automatically numbered and collected in `<d-footnote-list>` inside `<d-appendix>`.
3. **Code Blocks in Distill**:
   - Distill supports `<d-code language="python">x = 1</d-code>` and `<d-code block language="python">...</d-code>`, **but `<d-code>` does not adapt well to dark mode**. Prefer standard fenced code blocks or `{% highlight python %}...{% endhighlight %}`.
4. **Width / Column Layout Classes**:
   Wrap figures, iframes, or divs in Distill grid classes to control width:
   - `.l-body` — standard main text column (default)
   - `.l-body-outset` — slightly wider than text column
   - `.l-page` — wider page-level width (ideal for plots and multi-panel figures)
   - `.l-page-outset` — slightly wider than `.l-page`
   - `.l-screen` — full viewport width
   - `.l-screen-inset` — full viewport width with small horizontal margin
   - `.l-gutter` — side margin / aside column (collapses inline on mobile)

   ```html
   <div class="l-page">
     {% include figure.liquid path="assets/img/posts/wide-plot.png" class="img-fluid rounded z-depth-1" zoomable=true caption="Wide figure spanning .l-page." %}
   </div>
   ```

> **Important Distill Caveat:** `_layouts/distill.liquid` does **not** load `_layouts/default.liquid` or the chart/diagram script includes (`chartjs`, `echarts`, `vega`, `mermaid`, `leaflet`, `diff2html`, `tikzjax`, `swiper`, `bootstrap-table`). Distill posts natively load **MathJax 3**, **Medium Zoom**, **jQuery**, **Distill JS**, `{% include figure.liquid %}`, `{% details %}`, and **Plotly `<iframe>`** embeds. If you need Chart.js/Mermaid/Vega-Lite/etc., use `layout: post`.

---

## 3. Rich Content Embeds (Natively Supported)

### 3.1 Jupyter Notebooks (`jekyll-jupyter-notebook`)

Requires `jupyter nbconvert` during the Jekyll build (installed in the GitHub Actions deploy environment). Wrap the Liquid call in Kramdown's `{::nomarkdown}` block and guard with the `_plugins/file-exists.rb` tag to prevent broken embeds if the `.ipynb` is missing:

```liquid
{::nomarkdown}
{% assign jupyter_path = 'assets/jupyter/my_tutorial.ipynb' | relative_url %}
{% capture notebook_exists %}{% file_exists assets/jupyter/my_tutorial.ipynb %}{% endcapture %}
{% if notebook_exists == 'true' %}
  {% jupyter_notebook jupyter_path %}
{% else %}
  <p>Sorry, the notebook you are looking for does not exist.</p>
{% endif %}
{:/nomarkdown}
```

Supports both light and dark themes (`assets/css/jupyter*.css`) and opens external notebook links in new tabs (`assets/js/jupyter_new_tab.js`).

### 3.2 Code Blocks & Syntax Highlighting (Rouge)

Standard GFM fenced code blocks support 100+ languages and automatically get a copy-to-clipboard button (`assets/js/copy_code.js`) plus light/dark Pygments themes:

````markdown
```python
import numpy as np

def redshift_to_scale_factor(z: float) -> float:
    return 1.0 / (1.0 + z)
```
````

- **Line numbers for a single block**:
  ```liquid
  {% highlight python linenos %}
  for i in range(5):
      print(i)
  {% endhighlight %}
  ```
- **Code inside nested Markdown lists**: Kramdown requires indenting the fenced block by `3 * indent_level` spaces (aligned with the first non-space character after the list marker).

### 3.3 MathJax 3 Equations

`enable_math: true` is active globally (`_includes/scripts/mathjax.liquid`, MathJax `3.2.0` with `tex.tags: 'ams'`).

- **Inline math**: surround with `$$ ... $$` inside a paragraph, e.g. `The energy is $$ E = mc^2 $$.`
- **Display math (unnumbered)**: surround with `$$ ... $$` as its own paragraph:
  ```latex
  $$
  \sum_{k=1}^\infty |\langle x, e_k \rangle|^2 \leq \|x\|^2
  $$
  ```
- **Numbered equations & cross-references**:
  ```latex
  \begin{equation}
  \label{eq:bayes}
  p(\theta \mid D) = \frac{p(D \mid \theta)\, p(\theta)}{p(D)}
  \end{equation}

  As shown in Equation \eqref{eq:bayes}, ...
  ```

### 3.4 Responsive Zoomable Figures & Multi-Column Image Grids

Use `_includes/figure.liquid`. When `path` is a local image under `assets/img/`, `jekyll-imagemagick` automatically serves responsive `.webp` variants (`480w`, `800w`, `1400w`), with lazy loading enabled by default (`lazy_loading_images: true` in `_config.yml`).

**Single zoomable figure with caption:**

```liquid
{% include figure.liquid
   loading="eager"
   path="assets/img/posts/my_figure.png"
   class="img-fluid rounded z-depth-1"
   alt="Descriptive alt text"
   title="Hover tooltip"
   caption="Figure 1: Caption rendered in figcaption."
   zoomable=true
%}
```

Supported `figure.liquid` parameters: `path`, `class`, `width`, `height`, `min-width`, `min-height`, `max-width`, `max-height`, `sizes` (default `95vw`), `alt`, `title`, `caption`, `zoomable` (`true`), `loading` (`"eager"` / `"lazy"`), `slot` (for `img-comparison-slider`), `cache_bust` (`true`).

**Multi-column image grid (2 or 3 columns):**

```html
<div class="row mt-3">
  <div class="col-sm mt-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/posts/fig1.png" class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/posts/fig2.png" class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
</div>
<div class="caption">
  Shared caption beneath the row of figures.
</div>
```

### 3.5 Advanced Image Components (Slider & Comparison)

Enable in frontmatter:

```yaml
images:
  slider: true
  compare: true
```

**Image Carousel (Swiper):**

```html
<swiper-container keyboard="true" navigation="true" pagination="true" pagination-clickable="true" pagination-dynamic-bullets="true" rewind="true">
  <swiper-slide>{% include figure.liquid loading="eager" path="assets/img/posts/slide1.png" class="img-fluid rounded z-depth-1" %}</swiper-slide>
  <swiper-slide>{% include figure.liquid loading="eager" path="assets/img/posts/slide2.png" class="img-fluid rounded z-depth-1" %}</swiper-slide>
</swiper-container>
```

**Before / After Comparison Slider (`img-comparison-slider`):**

```html
<img-comparison-slider>
  {% include figure.liquid path="assets/img/posts/before.png" class="img-fluid rounded z-depth-1" slot="first" %}
  {% include figure.liquid path="assets/img/posts/after.png" class="img-fluid rounded z-depth-1" slot="second" %}
</img-comparison-slider>
```

### 3.6 Audio & Video Includes

**Audio (`_includes/audio.liquid`)** — supports local audio files and remote URLs (`controls`, `autoplay`, `loop`, `muted`, `caption`, `class`, `title`, `alt`, `cache_bust`):

```liquid
{% include audio.liquid path="assets/audio/clip.mp3" controls=true caption="Audio clip description." %}
```

**Video (`_includes/video.liquid`)** — automatically renders `<video>` for `.mp4`/`.webm`/`.ogg` files (with optional `poster`, `controls`, `autoplay`, `loop`, `muted`, `width`, `height`, `caption`) and `<iframe>` for YouTube/Vimeo embed URLs:

```liquid
<!-- Local MP4 -->
{% include video.liquid path="assets/video/simulation.mp4" class="img-fluid rounded z-depth-1" controls=true autoplay=false muted=true %}

<!-- YouTube or Vimeo embed -->
{% include video.liquid path="https://www.youtube.com/embed/VIDEO_ID" class="img-fluid rounded z-depth-1" width="100%" height="400px" %}
```

### 3.7 Charts, Diagrams, Maps, Diffs & TikZ

#### Interactive Plotly (via Standalone HTML + `<iframe>`)

Export your figure from Python with `fig.write_html("assets/plotly/my_plot.html")` (using `include_plotlyjs="cdn"` keeps the HTML file small) and embed it via `<iframe>` (works in both `layout: post` and `layout: distill`):

```html
<div class="l-page">
  <iframe src="{{ '/assets/plotly/my_plot.html' | relative_url }}" frameborder="0" scrolling="no" height="500px" width="100%"></iframe>
</div>
```

#### Chart.js (`chart.chartjs: true`)

````markdown
```chartjs
{
  "type": "line",
  "data": {
    "labels": ["Jan", "Feb", "Mar"],
    "datasets": [{ "label": "Metric", "data": [10, 25, 18], "borderColor": "rgba(75,192,192,1)" }]
  },
  "options": {}
}
```
````

#### Apache ECharts (`chart.echarts: true`) — Light & Dark Mode

````markdown
```echarts
{
  "title": { "text": "Example Bar Chart" },
  "tooltip": {},
  "xAxis": { "data": ["A", "B", "C"] },
  "yAxis": {},
  "series": [{ "name": "Value", "type": "bar", "data": [5, 20, 36] }]
}
```
````

#### Vega-Lite (`chart.vega_lite: true`) — Light & Dark Mode

````markdown
```vega_lite
{
  "$schema": "https://vega.github.io/schema/vega-lite/v5.json",
  "data": { "values": [{"x": 1, "y": 2}, {"x": 2, "y": 5}, {"x": 3, "y": 3}] },
  "mark": "line",
  "encoding": {
    "x": { "field": "x", "type": "quantitative" },
    "y": { "field": "y", "type": "quantitative" }
  }
}
```
````

#### Mermaid Diagrams (`mermaid.enabled: true`, `mermaid.zoomable: true`)

````markdown
```mermaid
flowchart LR
    A[Raw Spectra] --> B[Neural Estimator]
    B --> C[Calibrated PDFs]
```
````

Set `mermaid.zoomable: true` to attach D3 pan/zoom to the rendered SVG.

#### Leaflet / GeoJSON Maps (`map: true`)

````markdown
```geojson
{
  "type": "FeatureCollection",
  "features": [
    {
      "type": "Feature",
      "properties": {},
      "geometry": { "type": "Point", "coordinates": [-79.9533, 40.4443] }
    }
  ]
}
```
````

#### Diff2html Code Diffs (`code_diff: true`)

````markdown
```diff2html
diff --git a/model.py b/model.py
--- a/model.py
+++ b/model.py
@@ -1 +1 @@
-lr = 1e-2
+lr = 1e-3
```
````

#### TikZJax (`tikzjax: true`)

```html
<script type="text/tikz">
\begin{tikzpicture}
  \draw[blue, thick] (0,0) circle [radius=1.5];
  \draw[->] (-2,0) -- (2,0);
\end{tikzpicture}
</script>
```

#### Bootstrap Table (`pretty_table: true`)

```html
<table
  data-toggle="table"
  data-search="true"
  data-pagination="true"
  data-url="{{ '/assets/json/my_table.json' | relative_url }}"
>
  <thead>
    <tr>
      <th data-field="id" data-sortable="true">ID</th>
      <th data-field="name" data-sortable="true">Name</th>
      <th data-field="value" data-align="right" data-sortable="true">Value</th>
    </tr>
  </thead>
</table>
```

#### Note on Pseudocode

`pseudocode.js` is **not** installed in this al-folio version. For algorithm listings, use a fenced code block (e.g. ```` ```text ```` or ```` ```python ````) or a MathJax `\begin{array}` block.

### 3.8 Callout Blocks & Collapsible Details

Styled in `_sass/_base.scss` and `_sass/_themes.scss` via Kramdown Inline Attribute Lists (IAL):

```markdown
> ##### TIP
>
> Use `.block-tip` for helpful advice or best practices.
{: .block-tip }

> ##### WARNING
>
> Use `.block-warning` for caveats or gotchas.
{: .block-warning }

> ##### DANGER
>
> Use `.block-danger` for destructive actions or critical warnings.
{: .block-danger }
```

**Collapsible Details Box (`_plugins/details.rb`)** — supports Markdown, inline code, and MathJax inside:

```liquid
{% details Click to expand derivation %}
Here is an inline equation $$ 2x - 1 = 0 $$ and `code`.
{% enddetails %}
```

### 3.9 BibTeX Citations in Standard Posts (`jekyll-scholar`)

With `related_publications: true` in frontmatter, cite entries from `_bibliography/papers.bib` using `jekyll-scholar` Liquid tags:

```liquid
Single citation: {% cite dey2022 %}
Multiple citations: {% cite dey2022 otherkey2024 %}
Full inline reference: {% reference dey2022 %}

{% quote dey2022 %}
Block quote attributed directly to the BibTeX entry.
{% endquote %}
```

All cited keys are automatically listed in order under `## References` at the end of the post.

### 3.10 Other Built-In Plugins

- **Emoji (`jemoji`)**: GitHub-style shortcodes such as `:rocket:`, `:sparkles:`, `:telescope:`.
- **Twitter/X embeds (`jekyll-twitter-plugin`)**: `{% twitter https://twitter.com/user/status/ID %}` (subject to X/Twitter oEmbed availability).

---

## 4. Complete Index of the 26 Original al-folio Demo Posts (`f62a983~1`)

Every original demo post remains permanently in git history at commit `f62a983~1`. To view any template in your terminal, run the corresponding `git show` command; to start a new post from one, redirect it:

```bash
git show f62a983~1:_posts/2018-12-22-distill.md > _posts/2026-09-01-my-article.md
```

| # | Original Filename | Layout | Key Features Demonstrated | Recovery Command |
| :-: | :--- | :--- | :--- | :--- |
| 1 | `2015-03-15-formatting-and-links.md` | `post` | Basic Markdown, checklists, links, `<hr>`, blockquotes | `git show f62a983~1:_posts/2015-03-15-formatting-and-links.md` |
| 2 | `2015-05-15-images.md` | `post` | `thumbnail`, `figure.liquid`, `zoomable=true`, 2/3-col image grids | `git show f62a983~1:_posts/2015-05-15-images.md` |
| 3 | `2015-07-15-code.md` | `post` | `featured: true`, Rouge fenced code, nested list code, `{% highlight linenos %}` | `git show f62a983~1:_posts/2015-07-15-code.md` |
| 4 | `2015-10-20-disqus-comments.md` | `post` | `disqus_comments: true`, `related_posts: false` (deprecated) | `git show f62a983~1:_posts/2015-10-20-disqus-comments.md` |
| 5 | `2015-10-20-math.md` | `post` | MathJax 3 inline/display `$$`, `\begin{equation}`, `\label`, `\eqref` | `git show f62a983~1:_posts/2015-10-20-math.md` |
| 6 | `2018-12-22-distill.md` | `distill` | Full Distill article: `authors`, `bibliography`, `toc`, `<d-cite>`, `<d-footnote>`, Plotly `<iframe>`, `{% details %}`, `.l-*` layouts | `git show f62a983~1:_posts/2018-12-22-distill.md` |
| 7 | `2020-09-28-github-metadata.md` | `post` | Accessing `site.github.*` repository metadata | `git show f62a983~1:_posts/2020-09-28-github-metadata.md` |
| 8 | `2020-09-28-twitter.md` | `post` | `{% twitter ... %}` tweet & timeline embeds | `git show f62a983~1:_posts/2020-09-28-twitter.md` |
| 9 | `2021-07-04-diagrams.md` | `post` | `mermaid.enabled`, `mermaid.zoomable`, fenced `mermaid` diagrams | `git show f62a983~1:_posts/2021-07-04-diagrams.md` |
| 10 | `2022-02-01-redirect.md` | `post` | `redirect` frontmatter to a PDF asset or external URL | `git show f62a983~1:_posts/2022-02-01-redirect.md` |
| 11 | `2022-12-10-giscus-comments.md` | `post` | `giscus_comments: true` example (disabled on this site) | `git show f62a983~1:_posts/2022-12-10-giscus-comments.md` |
| 12 | `2023-03-20-table-of-contents.md` | `post` | `toc.beginning: true` inline table of contents | `git show f62a983~1:_posts/2023-03-20-table-of-contents.md` |
| 13 | `2023-03-21-tables.md` | `post` | `pretty_table: true`, Markdown tables & JSON-backed Bootstrap Tables | `git show f62a983~1:_posts/2023-03-21-tables.md` |
| 14 | `2023-04-24-videos.md` | `post` | `video.liquid` for local MP4s, YouTube, and Vimeo embeds | `git show f62a983~1:_posts/2023-04-24-videos.md` |
| 15 | `2023-04-25-audios.md` | `post` | `audio.liquid` for local and remote MP3 files | `git show f62a983~1:_posts/2023-04-25-audios.md` |
| 16 | `2023-04-25-sidebar-table-of-contents.md` | `post` | `toc.sidebar: left` (or `right`) + `{:data-toc-text="..."}` | `git show f62a983~1:_posts/2023-04-25-sidebar-table-of-contents.md` |
| 17 | `2023-05-12-custom-blockquotes.md` | `post` | Callout blocks: `{: .block-tip }`, `{: .block-warning }`, `{: .block-danger }` | `git show f62a983~1:_posts/2023-05-12-custom-blockquotes.md` |
| 18 | `2023-07-04-jupyter-notebook.md` | `post` | `{::nomarkdown}` + `{% file_exists %}` + `{% jupyter_notebook %}` | `git show f62a983~1:_posts/2023-07-04-jupyter-notebook.md` |
| 19 | `2023-07-12-post-bibliography.md` | `post` | `related_publications: true`, `{% cite %}`, `{% reference %}`, `{% quote %}` | `git show f62a983~1:_posts/2023-07-12-post-bibliography.md` |
| 20 | `2023-12-12-tikzjax.md` | `post` | `tikzjax: true` + `<script type="text/tikz">` LaTeX vector graphics | `git show f62a983~1:_posts/2023-12-12-tikzjax.md` |
| 21 | `2024-01-26-chartjs.md` | `post` | `chart.chartjs: true` + fenced `chartjs` JSON plots | `git show f62a983~1:_posts/2024-01-26-chartjs.md` |
| 22 | `2024-01-26-echarts.md` | `post` | `chart.echarts: true` + fenced `echarts` JSON plots (light/dark) | `git show f62a983~1:_posts/2024-01-26-echarts.md` |
| 23 | `2024-01-26-geojson-map.md` | `post` | `map: true` + Leaflet fenced `geojson` interactive maps | `git show f62a983~1:_posts/2024-01-26-geojson-map.md` |
| 24 | `2024-01-27-advanced-images.md` | `post` | `images.slider: true` (Swiper) & `images.compare: true` (`img-comparison-slider`) | `git show f62a983~1:_posts/2024-01-27-advanced-images.md` |
| 25 | `2024-01-27-code-diff.md` | `post` | `code_diff: true` + fenced `diff2html` interactive git diffs | `git show f62a983~1:_posts/2024-01-27-code-diff.md` |
| 26 | `2024-01-27-vega-lite.md` | `post` | `chart.vega_lite: true` + fenced `vega_lite` JSON charts (light/dark) | `git show f62a983~1:_posts/2024-01-27-vega-lite.md` |

---

## 5. Inventory of `_pages/templates/` & Reusable Page Templates

The `_pages/templates/` directory is excluded from Jekyll builds (`exclude:` in `_config.yml`). To activate any of these templates, copy it into `_pages/` and customize its frontmatter:

| File | Layout | Purpose |
| :--- | :--- | :--- |
| `_pages/templates/about_einstein.md` | *(partial)* | Sample Markdown biography fragment referenced by `profiles.md` (`content: about_einstein.md`). |
| `_pages/templates/dropdown.md` | `page` | Navbar dropdown menu (`dropdown: true` with `children:` links and `title: divider` entries). |
| `_pages/templates/profiles.md` | `profiles` | Multi-person / lab group page (`/people/`) with alternating left/right profile photos (`_layouts/profiles.liquid`). |
| `_pages/templates/teaching.md` | `page` | Static `/teaching/` page template (can also be converted into a Jekyll collection like `_projects/`). |

Other reusable page layouts available in `_layouts/`:
- `page.liquid` — standard top-level page with title, description, optional `related_publications: true`.
- `about.liquid` — homepage layout with profile photo, `news`, `latest_posts`, `selected_papers`, and `social` toggles.
- `cv.liquid` — structured CV layout driven by `_data/cv.yml` (or JSON Resume if `jekyll_get_json` is enabled); currently inactive on this site because CV links point directly to the live GitHub-hosted PDF.
- `archive-year.liquid`, `archive-tag.liquid`, `archive-category.liquid` — automatic blog archive pages powered by `jekyll-archives`.
