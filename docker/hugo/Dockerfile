FROM docker.io/floryn90/hugo:0.172.4-ext-ubuntu

# Dart Sass 2.x removed @import and the global color functions (red(), ...),
# which Docsy 0.15 and Bootstrap 5.3 still use => Dart Sass 1.x replaces the version of the base image.
# Renovate allows only versions below 2 (renovate.json), see doc/website.adoc
# renovate: datasource=github-releases depName=sass/dart-sass
ARG DART_SASS_VERSION=1.109.0
USER root
RUN set -eux; \
    arch="$(dpkg --print-architecture)"; \
    if [ "${arch}" = "amd64" ]; then arch=x64; fi; \
    wget -qO- "https://github.com/sass/dart-sass/releases/download/${DART_SASS_VERSION}/dart-sass-${DART_SASS_VERSION}-linux-${arch}.tar.gz" \
      | tar -xz -C /tmp; \
    rm -rf /usr/local/lib/dart-sass; \
    mv /tmp/dart-sass /usr/local/lib/dart-sass; \
    sass --version
USER hugo

# ENV HUGO_SOURCE=/src/website
# hugo for the website in website/ - used by website/Taskfile.yml
