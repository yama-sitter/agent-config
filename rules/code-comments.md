---
paths:
  - "**/*.ts"
  - "**/*.tsx"
  - "**/*.mts"
  - "**/*.cts"
  - "**/*.js"
  - "**/*.jsx"
  - "**/*.mjs"
  - "**/*.cjs"
  - "**/*.sh"
  - "**/*.bash"
  - "**/*.zsh"
  - "**/*.rb"
  - "**/*.rake"
  - "**/*.erb"
  - "**/*.gemspec"
  - "**/Rakefile"
  - "**/Gemfile"
---

# Code Comments

## Principle

A comment is written for a reader who has not seen this conversation or the task behind the change. It tells that reader what the code cannot: what the thing is for (its intent) and why it exists. The code already shows what it does and how.

## Rules

- NEVER write a comment that only restates what or how the code does. The reader learns nothing new, and the comment goes stale when the code changes.
- ALWAYS ask before writing one: "Can someone who has none of this context learn the intent and background from this text alone?" If not, rewrite it until they can, or delete it.
- NEVER keep a comment whose reason for existing you cannot state in one line. No comment is better than a comment of unclear purpose.
- ALWAYS write the reason a suppression (`eslint-disable`, `@ts-expect-error`, etc.) is needed, not which rule it silences.
- Prefer a better name or a smaller function over a comment when that carries the intent.
- Write the background in terms of this module's own inputs and behavior. If the reason can only be explained by naming a caller or sibling module, do not write the comment; treat it as a sign in `module-coupling.md` and redesign the boundary.

## Examples

### Restates the code → state the intent, or delete

❌

```ts
// Find the element in the list.
if (list.includes(element)) process(element);
```

✅

```ts
// Process the element unless an earlier batch already handled it.
if (!handledIds.has(element.id)) process(element);
```

### Excuses an unclear name → rename

❌

```ts
const n = pickBest(items); // best candidate so far
```

✅

```ts
const bestCandidate = pickBest(items);
```

### Code that looks redundant → say why it is needed

❌ (no comment; a reader will "simplify" it)

```ts
if (value === null || isNullLike(value)) return;
```

✅

```ts
// The parser can return an object that equals null without being null, so both checks are needed.
if (value === null || isNullLike(value)) return;
```

### External quirk or bug fix → record the background

❌

```ts
// remove the user from the list
removeUser(list, user);
```

✅

```ts
// The billing API rejects a list that still contains a deleted user, so remove the user before sending.
removeUser(list, user);
```

### Suppression → say why the code needs it

❌

```ts
// eslint-disable-next-line react-hooks/exhaustive-deps
```

✅

```ts
// This effect must run once when loading ends; re-running on later prop changes would overwrite the user's edits.
// eslint-disable-next-line react-hooks/exhaustive-deps
```

### State whose meaning is not visible from the code → say what it means and why it exists

❌

```ts
// NOTE: becomes true after the template is applied with reset
const [isOfferInfoApplied, setIsOfferInfoApplied] = useState(false);
```

✅

```ts
// Whether the fetched template is reflected in the form values.
// Right after loading ends, reset has not run yet and the form still holds its initial values,
// so "loading finished" alone does not mean "the template is in the form".
const [isOfferInfoApplied, setIsOfferInfoApplied] = useState(false);
```
