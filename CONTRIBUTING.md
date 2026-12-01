# Contributing to the wren track

Firstly, thanks for helping to improve the track.

## Add a new exercise

- Get familiar with the [Building Exercism][building] docs, particularly:
    - [Add a Practice Exercise][add-practice]
    - [config.json][config]

- Use the `bin/create-exercise` script to bootstrap the new exercise.

- If the exercise has canonical data, its spec file is generated from the starter template `.meta/template.j2` (see [Test generator](#test-generator)).
  Edit the template so the tests call the solution the way you want, then run `bin/generate_tests <exercise_slug>`.
    - If any of the canonical tests don't apply for wren, update the [`.meta/tests.toml`][tests-toml] file to exclude them, and regenerate.
    - If there is no canonical data, edit the placeholder spec file by hand.

- Create the `.meta/proof.ci.wren` solution file that proves the exercise can be solved.
    - Use `scripts/ci $exercise_slug` to validate your proof.
    - Before you run that, you have to run `wrenc package.wren install` from the track root directory.
      If you don't, you'll see this:

      ```
      $ ./scripts/ci micro-blog
      Running micro-blog ...
      Could not load module 'wren-testie/testie'.
      at (script) (./micro-blog.spec.wren line 2)
      ```

      But then:
      ```
      $ wrenc package.wren install
       - installing wren-testie 0.3.0
       - [R] git clone -q https://github.com/joshgoebel/wren-testie.git wren_modules/wren-testie
       - [R] git checkout --detach 0.3.0
      HEAD is now at e6c7f7a version 0.3
       * 1 dependency(s). All good.

      $ ./scripts/ci micro-blog
      ...
      Tests:  💯 ✓ 12 passed, 12 total
      ```

- If the given instructions need to be modified, [append to the instructions][instr-append] to explain why the wren exercise deviates.

- If you decide to change the difficulty in config.json, we keep it sorted in a particular order:

    ```bash
    tmp=$(mktemp)
    jq '.exercises.practice = (
            .exercises.practice | sort_by(.difficulty, (.name | ascii_upcase))
        )
    ' config.json > "$tmp" && mv "$tmp" config.json
    ```

- Run a final validation check: `bin/configlet lint`

## Test generator

Spec files of exercises with a `.meta/template.j2` are generated from the problem-specifications canonical data,
filtered by `.meta/tests.toml`. Edit the template rather than the spec file, then regenerate.

The generator needs Python 3.11+ and [Jinja][jinja] (`pip install jinja2`).
It reads, offline, the canonical data that `bin/configlet` caches (the directory reported by `bin/configlet info -o -v d`);
if there is no cache yet, run `bin/configlet sync` once to create it.

```bash
bin/generate_tests                  # regenerate every exercise that has a template
bin/generate_tests pangram matrix   # regenerate some exercises
bin/generate_tests --check          # show differences, without writing; fails if any spec file is out of date
```

Templates import the shared macros in `bin/generator_macros.j2`, whose comments describe the options.
Most templates define a `call` macro and pass it to `macros.suite`, for example:

- `exercises/practice/pangram/.meta/template.j2`: a single assertion per test
- `exercises/practice/game-of-life/.meta/template.j2`: declares variables before the assertion
- `exercises/practice/palindrome-products/.meta/template.j2`: writes the whole test body

Track-specific tests not in the canonical data go in `.meta/additional-test-cases.json`
(`{"cases": [...]}`, with the same keys as canonical cases); they are added after the canonical tests.

When the canonical data changes, `bin/configlet sync --tests` updates `.meta/tests.toml`; then run `bin/generate_tests`.

## Other contributions?

Please [use the forum][forum] to start about a conversation about how you wish to add your efforts.


[building]: https://exercism.org/docs/building
[add-practice]: https://exercism.org/docs/building/tracks/practice-exercises/add
[config]: https://exercism.org/docs/building/tracks/practice-exercises/add
[tests-toml]: https://exercism.org/docs/building/tracks/practice-exercises#h-file-meta-tests-toml
[instr-append]: https://exercism.org/docs/building/tracks/practice-exercises#h-file-docs-instructions-append-md
[forum]: https://forum.exercism.org/c/programming/wren/123
[jinja]: https://jinja.palletsprojects.com/
