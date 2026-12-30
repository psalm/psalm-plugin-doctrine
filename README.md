[![Build Status](https://travis-ci.com/weirdan/doctrine-psalm-plugin.svg?branch=master)](https://travis-ci.com/weirdan/doctrine-psalm-plugin)
# doctrine-psalm-plugin

A Doctrine plugin for [Psalm](https://github.com/vimeo/psalm) (requires Psalm v4|v5).

Installation:

```console
$ composer require --dev weirdan/doctrine-psalm-plugin
$ vendor/bin/psalm-plugin enable weirdan/doctrine-psalm-plugin
```

Testing

```
composer test
```

Ecosystem diff

A pull request that changes `src/`, `stubs/`, `composer.json` or the workflow of the check runs [psalm/ecosystem-diff](https://github.com/psalm/ecosystem-diff): Psalm analyses the real projects of the `default` group in `tests/ecosystem/apps.yml` with the plugin of the base and of the head. One comment sums up the issues that were added, removed and changed, for a pull request from a fork the job summary does. A difference never fails the pull request, so read samples and decide whether each change is intended.

A member, owner or collaborator can run more projects with a comment: `/ecosystem-diff` also adds the projects that fit the changed files, `/ecosystem-diff dbal ilios` adds the group `dbal` and the project `ilios` instead, and `/ecosystem-diff help` lists all names.

The same check runs on your machine. It needs git, PHP, Composer and [yq](https://github.com/mikefarah/yq) 4, and it measures committed changes only:

```
tests/ecosystem/run --apps default <branch>  # the selection of the automatic run
tests/ecosystem/run --self-check <ref>       # one commit as both sides, exit code 0 without a difference
```
