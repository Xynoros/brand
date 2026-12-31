# Xynoros brand

The [mark](src/mark.svg) is the source for the website icons and the
GitHub organization avatar. The artwork and generator moved here from
[xynolog/brand](https://github.com/xynolog/brand/tree/0a60ebda3c5d488bea7c4b16cecc0f7b10844bdb).
The wordmark typeface stayed with Xynolog.

| Path | Use |
| --- | --- |
| [src/mark.svg](src/mark.svg) | Edit this drawing to change the mark. Its title supplies the name in the web manifest. |
| [favicons/](favicons/) | The website pins this repository as a submodule. It uses the SVG, ICO, Apple touch icon and web manifest with Android icons. |
| [avatar/avatar.png](avatar/avatar.png) | Upload this 1024 × 1024 PNG as the GitHub organization picture. The tile fills the square so GitHub can crop it. |

## Regenerate the artwork

Clone with `--recurse-submodules` or run `git submodule update --init`.
Start Apple Container, Docker or Podman and run `./generate.sh`. The
renderer uses a pinned Debian image and snapshot so CI can compare the
generated files byte for byte. Commit the outputs with the drawing, then
advance the website's `brand` pin.

Keep the SVG's 64 × 64 viewBox and the rounded `rect` with ID `tile` and
a six-digit hex fill. The generator removes the rounding for the Apple
touch icon and avatar, following the [Recontextualize avatar convention](https://github.com/recontextualize/app-tools/blob/main/artwork.py).

The mark and icons are all rights reserved. See [LICENSE](LICENSE).
