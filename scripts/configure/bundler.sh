#!/usr/bin/env bash
# Global Bundler build settings. Paths come from `brew --prefix` so they work
# on both Apple Silicon (/opt/homebrew) and Intel (/usr/local) Macs.

# /usr/bin/bundle belongs to macOS's old system Ruby, so wait for a mise Ruby
if ! command -v bundle &> /dev/null || [ "$(command -v bundle)" = /usr/bin/bundle ]; then
  echo 'Skipping Bundler config until Ruby is installed with mise...'
  exit 0
fi
if ! command -v brew &> /dev/null; then
  echo 'Skipping Bundler config since brew is not installed...'
  exit 0
fi

# pg gem: build against Homebrew's libpq
PG_CONFIG="$(brew --prefix libpq)/bin/pg_config"
if [ -x "$PG_CONFIG" ]; then
  # Outside a project, Bundler also reads ~/.bundle/config as the "application"
  # config and warns that it overrides itself; point that elsewhere.
  BUNDLE_APP_CONFIG=/dev/null/none bundle config set --global build.pg "--with-pg-config=$PG_CONFIG"
  echo "Bundler builds pg with $PG_CONFIG"
else
  echo 'Missing Homebrew libpq; run `brew install libpq` before installing the pg gem'
fi
