# IDVault website

[IDVault](https://idvault.app) is a static website generated with Swift 6.3 or later.
Run these commands from the repository root.

```sh
swift run website build   # Recreate dist/ and validate local links and anchors
swift run website check   # Same checks in .build/check/ without changing dist/
swift run website serve   # Build and preview at http://127.0.0.1:4173/
```

Preview uses Python 3's HTTP server. Run build in a second terminal and refresh
the browser after editing. The generated pages use native HTML navigation and CSS without JavaScript. The copyright year is set at build time.

## Editing the site

- `content/` contains the FAQ, highlights, privacy facts and policy sections.
  Use a level-three heading for each card, blank lines between paragraphs and
  **bold** markup for emphasis. Policy sections use
  `## [Navigation label](#stable-id) Full title` to generate both the table of
  contents and the section. Keep existing IDs stable for incoming links.
- `Sources/Website/Layout.swift` defines routes, metadata and shared navigation.
- `Sources/Website/Pages.swift` defines page layouts, artwork, App Store URL and email.
- `public/` is copied into the output, including CSS, images and CNAME.

## Deployment

The Pages workflow builds and publishes dist/ on pushes to main or master.
Select GitHub Actions as the Pages source, configure idvault.app as the custom
domain in Pages settings and enable HTTPS. The generated dist/ is ignored.
