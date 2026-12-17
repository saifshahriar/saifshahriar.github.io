saifshahriar.github.io
======================

Personal website. Static. Built with Hugo.

Requirements
------------

    hugo >= 0.172.3
    sass
    git

Source
------

    git clone --recursive https://github.com/saifshahriar/saifshahriar.github.io
    cd saifshahriar.github.io

If cloned without submodules:

    git submodule update --init --recursive

Usage
-----

    make serve                 serve at http://localhost:1313/
    make run                   serve and open $BROWSER
    make build                 write site to public/

Override the port with:

    make serve PORT=1414

Example browser:

    BROWSER=firefox make run

Layout
------

    config.toml                site configuration
    content/                   pages and posts
    layouts/                   template overrides
    static/                    files copied verbatim
    themes/nostyleplease/      theme submodule
    .github/workflows/         deployment

Deploy
------

Pushes to main build and deploy to GitHub Pages.
See .github/workflows/hugo.yml.

License
-------

MIT.
