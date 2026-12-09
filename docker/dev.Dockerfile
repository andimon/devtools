# Image with the tools for working on this repo: shellcheck for linting the scripts and
# LaTeX for building docs/devtools.pdf. Ubuntu packages only. Used by compose.yaml.
FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
# LaTeX packages: keep in step with LATEX_PACKAGES in ../devtools (lmodern is only a
# recommended package there, so it is named here because of --no-install-recommends).
RUN apt-get update -qq \
    && apt-get install -y --no-install-recommends \
        shellcheck \
        texlive-latex-base texlive-latex-recommended texlive-latex-extra texlive-fonts-recommended lmodern latexmk \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /repo
