# cwoollard/homebrew-tap

Homebrew formulas for tools by cwoollard.

```bash
brew install cwoollard/tap/aibaseline
brew install cwoollard/tap/urlinspect
```

| Formula | Description |
| --- | --- |
| [aibaseline](https://github.com/cwoollard/aibaseline) | Fast, offline security baseline scanner for AI-era codebases |
| [urlinspect](https://github.com/cwoollard/urlinspect) | Inspect HTTP headers, Content Security Policies and TLS certificates |

Formulas live in `Formula/`. aibaseline's is published by its release workflow; urlinspect's is updated by hand for each release.

`formula_renames.json` moves existing `url-inspect` installs to `urlinspect` on `brew upgrade`.
