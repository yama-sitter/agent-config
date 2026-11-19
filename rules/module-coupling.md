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

# Module Coupling

## Principle

A module knows only what it receives (arguments, props, inputs) and the modules it depends on that do not know about it (utilities, libraries, shared types). It must not import from or mention its callers or sibling modules (e.g. another hook used by the same page).

## Signs of a wrong design

- An import from a caller or sibling module, including type-only imports
- A comment that names a module this one does not import, or describes how a caller behaves (e.g. "the caller passes a new function on every render")
- A function received from the caller that the module invokes on its own timing (e.g. from an effect), so that a lint-disable or a comment about the function's identity becomes necessary
- A lint-disable that exists only to cope with caller behavior
- A flag that tells the module which situation the caller is in (e.g. `enabled`, `isControl`, `isExperiment`) so that it behaves differently. The caller decides whether to use the module or which values to pass; the module does not branch on the caller's situation

## When a sign appears

- NEVER remove the signs one at a time. Removing the import but keeping the comment, or removing the comment but keeping the lint-disable, leaves the same dependency.
- Redesign the boundary instead: change what the module receives or returns so it no longer needs to know the caller.
- Present the redesign to the user before implementing it.

❌ The hook calls the caller's function from an effect

```tsx
// useIndividualSubmit
useEffect(() => {
  if (isDone) onAllSubmitted();
  // eslint-disable-next-line react-hooks/exhaustive-deps -- the page passes a new function on every render
}, [isDone]);
```

✅ The hook returns derived state; the caller decides what to do

```tsx
// useIndividualSubmit
return { isAllSubmitted };

// UserReviewPage
const navigateToNext = useEffectEvent(() => router.push(nextUrl));
useEffect(() => {
  if (isAllSubmitted) navigateToNext();
}, [isAllSubmitted]);
```
