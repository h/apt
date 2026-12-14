# apt

Debian packages by h, as a signed apt repository served by GitHub Pages.

| Package | Source |
| --- | --- |
| `headset-autoswitch` | https://github.com/h/headset-autoswitch |

## Use it

    sudo wget -qO /etc/apt/keyrings/h-apt.asc https://h.github.io/apt/key.asc
    sudo wget -qO /etc/apt/sources.list.d/h-apt.sources https://h.github.io/apt/repo.sources
    sudo apt update

Then install packages as usual, e.g. `sudo apt install headset-autoswitch`.

## Publish a package

    ./publish.sh path/to/package_1.0_all.deb

It copies the package here, regenerates and signs the index with the key in
`key.asc`, then commits and pushes.
