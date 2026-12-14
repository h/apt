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

Tag the release in the package's source repository, then start the `release`
workflow here with that tag:

    gh workflow run release.yml --repo h/apt -f repo=headset-autoswitch -f ref=v1.1

It builds the package from the tag and regenerates the index, then waits for
approval at https://github.com/h/apt/actions. Check the source commit and
package checksum in the run summary before approving. Once approved, it signs
the index with the key in `key.asc` and publishes.
