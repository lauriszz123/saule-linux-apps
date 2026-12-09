# Contributing to saule-linux-apps

Bug reports, ideas and pull requests are welcome. For anything large,
open an issue first, so nobody spends time on a change that does not fit.

saule-linux-apps is one of the three repositories Saule Linux is built
from. The whole guide, for all three (reporting a bug, building and
testing, what a pull request shows), is saule-linux's
[CONTRIBUTING.md](https://github.com/lauriszz123/saule-linux/blob/main/CONTRIBUTING.md).
What it comes to here:

- `saule check` is clean in every app the change touches, and in
  `lib/fileskit` when it changed.
- It was tried inside the window manager (`saule build`, then
  `saule run . /path/to/app` in saule-wm, as the README's
  [Running one](README.md#running-one) says), and in QEMU as a tablet for
  anything shown on one. The pull request says what was done and what
  was seen.
- A new app is a folder of its own, with a row in the README's table.
- Pull requests go against `main`.

## Signing off

Every commit is signed off under the
[Developer Certificate of Origin](https://developercertificate.org/): a
`Signed-off-by:` line with the author's name and email, which
`git commit -s` adds. It says the author wrote the change, or has the
right to hand it in, and that it goes in under this project's license.
A pull request with a commit that is not signed off is not merged.

## License

A contribution is licensed under the
[GNU General Public License, version 3](LICENSE), as the rest of the
project is. Everyone taking part is expected to follow the
[Code of Conduct](https://github.com/lauriszz123/saule/blob/main/CODE_OF_CONDUCT.md)
of the Saule project.
