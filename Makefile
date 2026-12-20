# Site URL comes from site.yaml so there is one place to change it.
SITE  := $(shell sed -n 's/^url:[[:space:]]*//p' site.yaml)
PAGES := $(filter-out README.md CLAUDE.md,$(wildcard *.md)) $(wildcard p/*.md)
HTML  := $(PAGES:.md=.html)

# Map an output path to its canonical URL: index.html -> SITE/, p/x.html -> SITE/p/x
canon = $(if $(filter index.html,$(1)),$(SITE)/,$(SITE)/$(1))

all: $(HTML) sitemap.xml

%.html: %.md template.html site.yaml
	pandoc $< --template=template.html --metadata-file=site.yaml --wrap=none --css=$(if $(findstring /,$@),../style.css,style.css) -V site="$(SITE)" -V canonical="$(call canon,$@)" -V mdpath="/$(@:.html=.md)" --output=$@

sitemap.xml: $(HTML)
	@echo '<?xml version="1.0" encoding="UTF-8"?>' > $@
	@echo '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">' >> $@
	@for f in $(HTML); do \
	  case "$$f" in \
	    index.html) url="$(SITE)/" ;; \
	    *) url="$(SITE)/$$f" ;; \
	  esac; \
	  lastmod=$$(date -r "$$f" +%Y-%m-%d); \
	  echo "  <url><loc>$$url</loc><lastmod>$$lastmod</lastmod></url>" >> $@; \
	done
	@echo '</urlset>' >> $@

preview: all
	@echo "Serving at http://localhost:8000/"
	python3 -m http.server 8000

clean:
	rm -f $(HTML) sitemap.xml

.PHONY: all preview clean
