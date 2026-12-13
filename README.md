# AshBackendDrivenOptimisticUi

Your app shows a change the moment the user taps, before the server
answers.

<video src="assets/before-after.mp4" controls autoplay muted loop playsinline width="400"></video>

## Quick introduction

```elixir
optimistic_ui do
  optimistic :create do
    insert at: :end
  end
end
```

That is the whole rule: a new todo is at the end of the list at once.

![You tap add. The row appears at once. About a second later the server confirms.](documentation/topics/assets/the-idea.svg)

- **No waiting.** The change is on screen before the server answers.
- **Written once.** The rules live on the server. Change an action and
  every app gets the new rule, without an app release.
- **The server has the last word.** If the save fails, the app shows the
  server's data.

## Install

```bash
mix igniter.install ash_backend_driven_optimistic_ui
```

Then follow [Get started](documentation/topics/getting-started.md).

No client library is published yet.
[On the wire](documentation/topics/on-the-wire.md) says what one has to do.

## Learn more

- [Get started](documentation/topics/getting-started.md): install, write
  a rule, send the rules to the client.
- [How it works](documentation/topics/how-it-works.md): what happens
  between the tap and the server's answer.
- [Examples](documentation/topics/examples.md): rules for common
  features.
- [How to test](documentation/topics/testing.md): check that a rule
  matches what the action really does.
- [DSL reference](documentation/dsls/DSL-AshBackendDrivenOptimisticUi.Resource.md):
  every option.
- For AI assistants: `usage-rules.md`, in the library folder next to this
  README.

MIT license. See the `LICENSE` file in the library folder.
