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

Without a config, blink runs all its non-risky rules. Some of them write PHP 7 syntax, like `??` or `public const`, so pick the rules yourself. Create `blink.toml` in the project root. These rules are safe for PHP 5.3+:

```toml
[ecs]
paths = ["src"]
skip = ["src/legacy"]

rules = [
    'PhpCsFixer\Fixer\ArrayNotation\NoWhitespaceBeforeCommaInArrayFixer',
    'PhpCsFixer\Fixer\ArrayNotation\WhitespaceAfterCommaInArrayFixer',
    'PhpCsFixer\Fixer\Basic\BracesPositionFixer',
    'PhpCsFixer\Fixer\Basic\NoMultipleStatementsPerLineFixer',
    'PhpCsFixer\Fixer\Casing\ConstantCaseFixer',
    'PhpCsFixer\Fixer\Casing\LowercaseKeywordsFixer',
    'PhpCsFixer\Fixer\ControlStructure\ControlStructureBracesFixer',
    'PhpCsFixer\Fixer\ControlStructure\ControlStructureContinuationPositionFixer',
    'PhpCsFixer\Fixer\ControlStructure\ElseifFixer',
    'PhpCsFixer\Fixer\FunctionNotation\FunctionDeclarationFixer',
    'PhpCsFixer\Fixer\FunctionNotation\MethodArgumentSpaceFixer',
    'PhpCsFixer\Fixer\LanguageConstruct\SingleSpaceAroundConstructFixer',
    'PhpCsFixer\Fixer\Operator\BinaryOperatorSpacesFixer',
    'PhpCsFixer\Fixer\Whitespace\IndentationTypeFixer',
    'PhpCsFixer\Fixer\Whitespace\NoTrailingWhitespaceFixer',
    'PhpCsFixer\Fixer\Whitespace\SingleBlankLineAtEofFixer',
    'PhpCsFixer\Fixer\Whitespace\SpacesInsideParenthesesFixer',
    'PhpCsFixer\Fixer\Whitespace\StatementIndentationFixer',
]

# not on constants, "public const" needs PHP 7.1
[ecs.configured-rules.'PhpCsFixer\Fixer\ClassNotation\ModifierKeywordsFixer']
elements = ["method", "property"]
```

- Keep class names in single quotes, so `\` needs no escaping
- `vendor/bin/blink list-checkers` lists all rules
- `[ecs.configured-rules.'...']` takes the same options as the rule in ECS
- Add `indent = "\t"` under `[ecs]` if the project uses tabs

## Run

```bash
vendor/bin/blink        # check
vendor/bin/blink --fix  # fix
vendor/bin/blink --help
```

With `--fix`, blink runs `php -l` on each fixed file. A file that would not parse on your PHP is left unchanged and reported. It uses `php` on your `PATH`; set `BLINK_PHP` to use another one:

```bash
BLINK_PHP=/usr/bin/php5.6 vendor/bin/blink --fix
```

## Update binaries

```bash
build/sync-ecs.sh         # latest ECS release
build/sync-ecs.sh 13.4.0  # given version, 13.4.0 or later
```
