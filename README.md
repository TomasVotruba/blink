# blink

Coding standard tool for any PHP version, from 5.3 up. Install it into legacy projects that can't require ECS, which needs PHP 7.4+.

It runs the Rust engine of [ECS](https://github.com/ecsphp/ecs), so it does not need PHP to run. Binaries are included for Linux and macOS, on x86_64 and ARM.

## Install

The package is not on Packagist yet, so add its repository first:

```bash
composer config repositories.blink vcs https://github.com/TomasVotruba/blink
composer require --dev tomasvotruba/blink:dev-main
```

On PHP 5.3 - 7.1, use [Composer 2.2 LTS](https://getcomposer.org/download/), the last version that runs there.

## Configure

Without a config, blink runs all its non-risky rules. Some of them write PHP 7 syntax, like `??` or `public const`, so pick the rules yourself. Create `blink.json` in the project root. These rules are safe for PHP 5.3+:

```json
{
    "paths": ["src"],
    "rules": [
        {"class": "PhpCsFixer\\Fixer\\ClassNotation\\ModifierKeywordsFixer", "config": {"elements": ["method", "property"]}},
        {"class": "PhpCsFixer\\Fixer\\ArrayNotation\\NoWhitespaceBeforeCommaInArrayFixer"},
        {"class": "PhpCsFixer\\Fixer\\ArrayNotation\\WhitespaceAfterCommaInArrayFixer"},
        {"class": "PhpCsFixer\\Fixer\\Basic\\BracesPositionFixer"},
        {"class": "PhpCsFixer\\Fixer\\Basic\\NoMultipleStatementsPerLineFixer"},
        {"class": "PhpCsFixer\\Fixer\\Casing\\ConstantCaseFixer"},
        {"class": "PhpCsFixer\\Fixer\\Casing\\LowercaseKeywordsFixer"},
        {"class": "PhpCsFixer\\Fixer\\ControlStructure\\ControlStructureBracesFixer"},
        {"class": "PhpCsFixer\\Fixer\\ControlStructure\\ControlStructureContinuationPositionFixer"},
        {"class": "PhpCsFixer\\Fixer\\ControlStructure\\ElseifFixer"},
        {"class": "PhpCsFixer\\Fixer\\FunctionNotation\\FunctionDeclarationFixer"},
        {"class": "PhpCsFixer\\Fixer\\FunctionNotation\\MethodArgumentSpaceFixer"},
        {"class": "PhpCsFixer\\Fixer\\LanguageConstruct\\SingleSpaceAroundConstructFixer"},
        {"class": "PhpCsFixer\\Fixer\\Operator\\BinaryOperatorSpacesFixer"},
        {"class": "PhpCsFixer\\Fixer\\Whitespace\\IndentationTypeFixer"},
        {"class": "PhpCsFixer\\Fixer\\Whitespace\\NoTrailingWhitespaceFixer"},
        {"class": "PhpCsFixer\\Fixer\\Whitespace\\SingleBlankLineAtEofFixer"},
        {"class": "PhpCsFixer\\Fixer\\Whitespace\\SpacesInsideParenthesesFixer"},
        {"class": "PhpCsFixer\\Fixer\\Whitespace\\StatementIndentationFixer"}
    ],
    "skips": [
        {"path": "src/legacy"}
    ]
}
```

- `paths` and `skips` are relative to the directory you run blink from
- `vendor/bin/blink list-checkers` lists all rules
- `config` takes the same options as the rule in ECS, and can be left out

## Run

```bash
vendor/bin/blink --ecs-config blink.json        # check
vendor/bin/blink --ecs-config blink.json --fix  # fix
vendor/bin/blink --help
```

With `--fix`, blink runs `php -l` on each fixed file. A file that would not parse on your PHP is left unchanged and reported. It uses `php` on your `PATH`; set `BLINK_PHP` to use another one:

```bash
BLINK_PHP=/usr/bin/php5.6 vendor/bin/blink --ecs-config blink.json --fix
```

## Update binaries

```bash
build/sync-ecs.sh         # latest ECS release
build/sync-ecs.sh 13.4.0  # given version, 13.4.0 or later
```
