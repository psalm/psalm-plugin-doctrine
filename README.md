<p align="center">
  <a href="https://psalm.dev"><img src="https://raw.githubusercontent.com/psalm/psalm.dev/master/assets/images/logo.svg" alt="Psalm" height="64" align="middle"></a>
  &nbsp;&nbsp;&nbsp;
  <a href="https://www.doctrine-project.org"><img src="https://www.doctrine-project.org/logos/doctrine-logo.svg" alt="Doctrine" height="64" align="middle"></a>
</p>

<h1 align="center">Doctrine plugin for Psalm</h1>

<p align="center">
  <a href="https://packagist.org/packages/weirdan/doctrine-psalm-plugin"><img src="https://img.shields.io/packagist/v/weirdan/doctrine-psalm-plugin.svg" alt="Packagist version"></a>
  <a href="https://packagist.org/packages/weirdan/doctrine-psalm-plugin"><img src="https://img.shields.io/packagist/dt/weirdan/doctrine-psalm-plugin.svg" alt="Packagist downloads"></a>
  <a href="https://shepherd.dev/github/psalm/psalm-plugin-doctrine"><img src="https://shepherd.dev/github/psalm/psalm-plugin-doctrine/coverage.svg" alt="Type coverage"></a>
  <a href="https://github.com/psalm/psalm-plugin-doctrine/actions/workflows/ci.yml?query=branch%3A2.x"><img src="https://github.com/psalm/psalm-plugin-doctrine/actions/workflows/ci.yml/badge.svg?branch=2.x" alt="CI"></a>
</p>

A Doctrine plugin for [Psalm](https://github.com/vimeo/psalm) (requires Psalm 7.13 or newer and PHP 8.2 or newer).

## Installation

**Psalm 7.11 and newer:** nothing to install. The plugin ships with Psalm and is enabled automatically when your `composer.json` requires `doctrine/orm`, `doctrine/dbal`, `doctrine/collections` or `doctrine/persistence` (see [`loadLibraryPlugins`](https://psalm.dev/docs/running_psalm/configuration/#loadlibraryplugins)).

**Psalm 7.10 and older:** Composer picks an older release of the plugin.

```console
$ composer require --dev weirdan/doctrine-psalm-plugin
$ vendor/bin/psalm-plugin enable weirdan/doctrine-psalm-plugin
```

## Testing

```
composer test
```

## Ecosystem diff

A pull request that changes `src/`, `stubs/`, `composer.json` or the workflow of the check runs [psalm/ecosystem-diff](https://github.com/psalm/ecosystem-diff): Psalm analyses the real projects of the `default` group in `tests/ecosystem/apps.yml` with the plugin of the base and of the head. One comment sums up the issues that were added, removed and changed. A difference never fails the pull request, so read samples and decide whether each change is intended.

A member, owner or collaborator can run more projects with a comment: `/ecosystem-diff` also adds the projects that fit the changed files, `/ecosystem-diff dbal ilios` adds the group `dbal` and the project `ilios` instead, and `/ecosystem-diff help` lists all names.

The same check runs on your machine. It needs git, PHP, Composer and [yq](https://github.com/mikefarah/yq) 4, and it measures committed changes only:

```
tests/ecosystem/run --apps default <branch>  # the selection of the automatic run
tests/ecosystem/run --self-check <ref>       # one commit as both sides, exit code 0 without a difference
```
