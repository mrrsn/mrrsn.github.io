# mrrsn.github.io

Personal site and web apps for https://mrrsn.github.io.

## Editing

- Edit page content in `*.md` / `p/*.md` and site settings in `site.yaml`.
- Do not hand-edit generated `.html` files; they are built from Markdown.

## Build / preview (local)

Requires `pandoc` and `make`.

```sh
make clean && make
python3 -m http.server 8000
```

Then open http://localhost:8000/ to preview before pushing.
