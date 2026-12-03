# System or tool

A system paper contributes software that others install and use: a library, framework,
simulator, or platform. The paper's results are usually performance and capability measurements
of that software.

## Stages and artifacts

All five stages apply. Release: the software as an installable package (for example PyPI or
conda) and container image, source code, documentation site, examples, and the scripts that
produce the paper's measurements.

## Freezing results

- Tie every measurement to a tagged release and record hardware, driver, and library versions
  next to it. Re-measure after any change that touches the measured path, not only before
  submission.

## Release

- Version the first public release (for example 1.0.0) and tag the commit the paper describes;
  later releases follow semantic versioning and a changelog.
- Pin and test the install path users will take (`pip install <name>`) on every supported
  platform in CI; a package that installs only in the authors' environment fails publicly on day
  one.
- Documentation: installation, a quick start that runs as written, API reference generated from
  the code, and examples. State supported versions and platforms.
- Choose a software license that fits the dependencies' licenses; record third-party notices.
- Set up issue templates and a contribution guide before launch; users report problems on the
  first day.

## Testing the release

- From a clean machine, install from the public package index (not from source), run the quick
  start and every example, and reproduce one headline measurement.

## Announcement

- Lead with what users can do in a few lines of code; a short screen recording of the quick start
  works better than a results table.
