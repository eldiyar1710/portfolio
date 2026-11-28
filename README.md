# Eldiyar Rakhmatullaev — portfolio

Flutter portfolio application and a standalone web showcase for mobile development projects in Kazakhstan.

## Web showcase

The current website is in `showcase/`. It includes Russian and English content, project case studies, a StreamLab screen gallery, responsive layouts and a procedural Three.js robot. The Three.js runtime is bundled locally.

Open `showcase/index.html` directly, or serve it locally:

```sh
python3 -m http.server 4173 --directory showcase
```

Then open http://localhost:4173. No build step, account, backend or environment variables are required. The site uses a Google Fonts stylesheet with a system-font fallback.

Project images are supplied portfolio materials. Interface numbers are not business performance claims. The site distinguishes application features, component designs and planned work.

## Flutter application

```sh
flutter pub get
flutter run -d chrome
```

The Flutter source remains in `lib/`; its language resources include the education and employment details supplied by the owner.

## Validation

The web showcase was checked in a browser at desktop, 768px, 390px and 320px widths. Project filters, gallery navigation, language switching, preserved case-study state, animation pause and email copying were verified. JavaScript files pass `node --check`.

## Third-party software

Three.js is distributed under the MIT license; see `showcase/vendor/THREE-LICENSE.txt`.

## GitHub Pages deployment

The public portfolio at `https://eldiyar1710.github.io/portfolio/` is published automatically from `docs/` on every push to `main`. Edit files in `docs/` to change the live site. `cinematic-portfolio/` is the matching source snapshot; original project imagery also lives in `showcase/assets/`. The older Netlify Flutter workflow is available for manual runs only.
