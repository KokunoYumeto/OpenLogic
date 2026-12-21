# Token agreement with the zref-clever language interface

Model: GPT-6 Astra, ChatGPT Pro mode, OLP_WHOLE_FINISH_3. Documentation: CC BY 4.0. Code: MIT.

The branch implementation is `upstream_patch_tokens_zref/`. The complete checkpoint-33 implementation, patches, design, checks and events are preserved at `on_26.12/`. This design gives the exact map from the new public declarations to the previously tested token storage and phrase operations.

## Shared language declarations and keys

The supplied zref-clever 0.5.1 declares a language's `gender` and `variants` once. Its setup keys include `type`, `gender`, `variant`, `name-sg`, `name-pl`, `Name-sg` and `Name-pl`. Its `case` setup key is an alias for `variant`; its declaration accepts `declension` as an alias for `variants`. The token interface uses the same keys, including capitalization. The source witnesses are the attached `texmf_zref/zref-clever.sty`, its French/Spanish language files, and `zref/*/LANGUAGE.json` for each delivered edition's declaration.

French and Spanish are already declared by zref-clever. A translator can write:

```tex
\zcLanguageSetup{french}{
  type=problem,gender=m,
  name-sg=exercice,name-pl=exercices,
  Name-sg=Exercice,Name-pl=Exercices
}
\olLanguageSetup{french}{
  type=formula,gender=f,onset=consonant,class=noun,
  name-sg=formule,name-pl=formules,
  Name-sg=Formule,Name-pl=Formules
}
```

Both commands consume the gender inventory already owned by zref-clever. The token package reads its actual gender and variant sequences, including zref-clever's language aliases. An undeclared gender or case produces a TeX error. The version-specific sequence-name accessor is isolated in `sty/open-logic-agreement-zref.sty`, and the package checks that the required accessor exists. A changed upstream accessor produces an explicit compatibility error.

New languages can use `\zcDeclareLanguage` directly. `\olDeclareLanguage` forwards gender, variants and allcaps to it and additionally accepts `numbers` for token number forms. `\olDeclareNumbers{language}{du}` adds a named dual form without repeating gender/case declarations; `sg` and `pl` remain available. The native interface fixture declares one language once, then uses its genders and cases in both a reference entry and a token entry.

## Exact storage correspondence

| Public setup key | Existing token slot | Agreement number |
|---|---|---|
| `name-sg` | `TOK@s@token` | `s` |
| `name-pl` | `TOK@p@token` | `p` |
| `Name-sg` | `TOK@S@token` | `s` |
| `Name-pl` | `TOK@P@token` | `p` |
| `article` | `TOK@a@token` | explicit retained article |
| `Article` | `TOK@A@token` | explicit retained initial article |
| `gender`, `onset`, `class` | `OLG@feature@token` | exact retained feature value |

The four name keys and gender are zref-clever's keys. Article, onset and class are token extensions. Each text value receives the same `edef` expansion and the same non-long macro flag as `\definetoken`. Protected French selectors retain their original definitions. Actual TeX `\ifx` comparisons check all four slot meanings under every engine. The article keys preserve the original star/nonstar article slots, followed by any existing localized `\definetoken{a}`/`\definetoken{A}` overrides.

The shorthand `!!`, `!!^`, `!!a` and the trailing plural `s` reads those same slots. The agreement accessors read the same form/feature slots. Token identifiers retain their literal spaces. Native controls define different values for `finite witness` and `finitewitness` and recover both values separately through `\csname`. Source names may wrap across a line: the delivered 82 raw-name patterns have explicit native equality witnesses for the resulting single-space/endline token map on pdfTeX, XeTeX and LuaHBTeX. The Python tool retains each written name alongside its historical internal index, refuses distinct-name collisions and requires the resulting literal name before expansion or editing. The 312 delivered declarations map injectively to 70 distinct literal names. Blank-line paragraphs, control-sequence expansion and altered category codes have no inferred mapping in this helper. `reports/finish3/exact-token-name-map.json` records every witnessed pattern and all 2,037 unchanged complete French/Spanish perturbed span expansions.

The sentinel `common` retains the previous package's unspecified-gender value. Empty gender selects that same sentinel. Grammatical gender values continue to be checked against the shared declaration, and the sentinel leaves zref-clever's gender inventory unchanged.

## Cases, numbers and capitals

`variant=...` and `case=...` select the same declared case. The first declared variant is the default, following zref-clever's sequence order. Default-case forms populate the slots above; other variants populate selectors such as `gen-p`, with their number mapping explicitly recorded.

This is the actual executable interface fixture, whose words and case labels are fixture data:

```tex
\olDeclareLanguage[gender={m,f},variants={nom,gen},
  numbers={sg,pl,du},allcaps]{sharedfixture}
\olLanguageSetup{sharedfixture}{
  type=caseword,gender=m,
  variant=nom,
    name-sg=nominal,name-pl=nominals,
    Name-sg=Nominal,Name-pl=Nominals,
  case=gen,
    name-sg=genitive,name-pl=genitives,
    Name-sg=Genitive,Name-pl=Genitives,
  number=du,name=dual,Name=Dual
}
```

The expandable accessor takes four explicit arguments:

```tex
\olToken{french}{}{name-sg}{formula}
\olToken{sharedfixture}{gen}{name-pl}{caseword}
\olToken{sharedfixture}{gen}{name-du}{caseword}
```

The empty second argument selects the variant used by a language without variants. The accessor remains expandable in headings, contents, PDF bookmarks, `\MakeUppercase` and mathematical `\text`. `\oltokenid{formula}` supplies a stable label identifier. Actual fixtures check these contexts and their auxiliary label values.

The additional `name`/`Name` keys store the currently selected named number. Full forms are supplied explicitly. Missing forms, undeclared cases and undeclared numbers stop compilation with their own diagnostics. No unregistered suffix, stem alternation, classifier, elision or capitalized spelling is generated.

## Agreement operations

The fully enumerated French/Spanish tables retain their previously tested entries. Prefix and modifier coordinates are language, construction, grammatical number, gender and onset. The head noun supplies its features once. A modifier before a noun supplies the next pronounced sound for article selection while the noun supplies agreement features.

```tex
\olphrase{fr}{def}{s}{formula}              % la formule
\olphrase{fr}{a-def}{p}{formula}            % aux formules
\oladjphrase{en}{ind}{closed}{s}{expression}
\oladjphrase{en}{ind}{open}{s}{formula}
```

The English examples print *a closed expression* and *an open formula*. Tables hold complete article/contraction, demonstrative, adjective and participle forms. French vowel/mute-h elision, aspirated-h blocking, preposed nouvel/bel, Spanish stressed-a articles, and Spanish y/e and o/u have explicit lookup rows. The same row defines its join: retained source whitespace or no gap. Migrated contexts retain their explicit spaces and nonbreaking spaces.

`\olprefix` and its explicit-onset/join variants provide the prefix alongside a separately formatted head. `\olword` selects an agreeing modifier. `\olaffix` joins an explicitly selected full form to a suffix or postposition. The family helpers expose registered forms for all requested editions. Complete inflection tables for new words are supplied by the translator.

## Language requirements and corpus evidence

The following inventory covers every `langid` in the supplied `EDITIONS.tsv`, and the separately requested classical Arabic localization. The source passages are all in `content/propositional-logic/syntax-and-semantics/formulas.tex` unless another path is given. Source offsets and hashes are recorded in `language_examples.tsv`. The table identifies the forms the interface must preserve; it does not certify complete automatic grammar for these editions.

| Edition | Observed construction or registered term | Representation supplied |
|---|---|---|
| French `fr` | *formule*, *énoncé*, articles and contractions adjacent to tokens; source `model_fr/` | Gender and onset on the entry; `def`, `ind`, `de-def`, `a-def`, `de`, demonstratives, quantifiers, possessives; named adjective and participle forms. |
| Spanish `es` | *fórmula*, *oración*, *símbolo de constante*; source release locale | Gender on the head noun; `el/la`, `un/una`, `del/al`, demonstratives and explicit modifier forms. A stressed initial *a* is a separate onset value. |
| Turkish `tr` | `formül/formüller`; the source introduces formulas as the objects built from initial expressions | Full named case forms retain harmony and stem alternations in the term entry. The case accessor and suffix join operate on the selected form. |
| Indonesian `id` | The registry writes `formula/formula`; the source uses *Himpunan … dari* before a plural token | Explicit number forms preserve the registry's unchanged plural. A count construction can use a registered classifier phrase. |
| Javanese `jv` | *Himpunan … saka* before plural `formula` | Registered number and classifier forms; the accessor adds no compulsory reduplication. |
| Chinese `zh` | `公式/公式`; the source sentence begins `命题逻辑的!!{formula}` | Classifier form belongs to the entry. `\olzhcount` joins count, registered classifier and noun without inserting spaces. |
| Hindi `hi` | `सूत्र/सूत्रों`; the source has the set *का समुच्चय* of plural formulas | Distinct direct and oblique forms, and explicit postposition joining. Modifier tables can select gender and grammatical number from the controller. |
| Gujarati `gu` | The set phrase contains `!!{formula}s` followed by `નો ગણ` | A named noun form is selected before the postposition; complete agreeing forms can be registered for the possessed head. |
| Marathi `mr` | The set phrase contains `!!{formula}s` followed by `चा संच` | Registered direct/oblique forms and postpositions; agreement controller is explicit. |
| Bengali `bn` | The source attaches `-এর` to the plural token in the set phrase | A named complete case form records its spelling. Number/classifier constructions use registered forms rather than an English `s`. |
| Telugu `te` | The source already supplies `\tetoken{సూత్రాల}{!!{formula}s}` | The attested form can become `genitive.pl` in one registry entry. The source no longer needs to encode that form as a per-occurrence replacement once its migration is performed. |
| Tamil `ta` | Registry `வாய்பாடு/வாய்பாடுகள்`; the set phrase uses a plural token | Named number and case forms carry the complete spelling, including the edition's sandhi choices. |
| Arabic `ar` | Registry `صيغة/صيغ`; the source introduces the collection of formulas | Singular, dual and plural case forms; `ال`, `بال`, `لل`, `كال` joins; per-form agreement features for the registered controller. Broken plurals are full entries. |
| Classical Arabic `ar-classical` | The same unit exists as a distinct edition with its own raw and presentation sources | Uses the Arabic form interface while retaining a separate registry and the edition's own formula direction. The agreement code introduces no direction change. |
| Persian `fa` | Registry `فرمول/فرمول‌ها`; content writes the words out | The remarks tool finds exact written-out occurrences. A named construct form carries the written ezafe, its vowel mark or join, and `\olfaconstruct` appends the dependent phrase. |
| Punjabi Shahmukhi `pnb` | `pnb-morphology.sty` has `عنصراں` as an oblique plural and `فارمولا/فارمولے` | The oblique form is named in the entry. A possessive word takes the possessed head as its agreement controller. |
| Pashto `ps` | The set phrase begins `د بياني منطق د` before plural formula text | Registered inflected forms and an explicit `د` genitive prefix. Adjectives use an explicitly selected controller and registered form. |

The earlier findings also mention Portuguese, Italian and German. Their requirements fit the same representation: Portuguese contractions such as *do/da* and *ao/à* are prefix rows; Italian article and preposition combinations require onset-sensitive rows; German article and adjective rows also select a named case. Those three language tables are not part of the French/Spanish implementation, and no completion claim is made for them.


## French and Spanish branch migrations

`prepare_zref.py` applies the accepted checkpoint-33 token patch to its exact source copy. It evaluates the reference-command map on both preimage and token postimage. Their resulting difference is the branch token delta. A further current Part 5 change is retained through an explicit three-input merge, with all three hashes recorded. A merge conflict stops before the output patch is written.

`fr_manifest.tsv` and `es_manifest.tsv` record each current preimage/postimage, legacy preimage/postimage, reference-mapped preimage/postimage and merge method. `fr_changes.tsv` and `es_changes.tsv` record every resulting changed hunk. The new configuration declarations have one row per token in `fr_zref_definitions.tsv` and `es_zref_definitions.tsv`: 60 French and 70 Spanish declarations.

The body migrations retain the earlier phrase/accessor choices. The definitions change to the shared keys. Native whole-reader text comparison, two-token perturbation and complete context coverage remain separate current checks in `CHECKS.tsv` and `reports/finish3/`.

Some supplied baseline phrases combine incompatible literal and token articles. Existing `\olsetlegacyprofile`/`\ollegacycontext` records retain the exact attested baseline rendering. A profile compares the full stored form, gender, onset and number with its frozen source witness. The same comparison selects the reviewed grammatical rendering after a relevant term change. The new interface preserves the exact non-long macro definitions this comparison consumes. Historical source defects and their editorial alternatives remain under `on_26.12/` with their original dispositions.

## English and the remarks tool

English source definitions remain unchanged. The new tokenizer loads zref-clever before enabling Babel's active exclamation mark, capturing zref's Boolean-expression tokens with their intended category codes. On the branch, `open-logic.sty` has already loaded zref-clever, so this extra load is idempotent. The first standalone agreement fixture exposed the late-load label-hook error. Its failed receipt is retained beside the repaired loading-order repetition.

`en_places.tsv`, `en_article_inventory.tsv` and `en_adjective_places.tsv` retain the complete source/configuration inventory and each proposed agreement repair. The explicit adjective API selects the article from the adjective's sound and agreement from the noun. Every original English macro path continues to address the same token slots.

`olp_terms.py token` reads both setters and shared-key declarations. It changes the explicit form/feature values in one configuration line, preserving every other character, brace, accent and line ending. It writes the patch and all affected sentence spans before optional `--apply`. An exact `--variant` chooses a case when several declarations exist. Multiple unresolved declarations cause refusal before writing.

`olp_terms.py word` lists exact written-out occurrences and English source windows. Accepted candidate IDs include the source hash. A stale accepted candidate is rejected before any source write. The French/Spanish one-line edits, Persian written-out path, shared-key parser, braced commas, exact source spans, case selection and concurrent-change refusal have executable tests.

## Validation and decisions

`tests/test_agreement.py` checks the existing agreement phrases and old/new English shorthand text under pdfLaTeX, XeLaTeX and LuaLaTeX. `tests/test_zref_api.py` checks a shared language declaration, its reference and token cases, the four exact macro meanings, moving arguments and four rejected invalid inputs on all three engines. `tests/test_legacy_context.py` checks every compared legacy-profile feature and nested profiles. `tests/test_terms.py` and `tests/test_zref_terms.py` exercise the editing tool.

The declaration layer maps the existing tested runtime slots to the maintainer's requested keys. Explicit complete forms preserve attested spellings and permit revision of irregular forms in one place. Native slot comparisons establish this finite correspondence; whole-reader comparisons establish each complete-book result separately. The earlier positional setters remain implemented for compatibility and for the generated agreement tables.

The original design considered positional declarations alone and automatic suffix generation. The chosen interface retains the tested lookup operations while exposing the shared language/key model. Every current check has its own status/evidence. Historical failed attempts keep their actual outcome and name a later accepted resolution where one exists. The checkpoint-33 token checks remain unchanged under `on_26.12/`.
