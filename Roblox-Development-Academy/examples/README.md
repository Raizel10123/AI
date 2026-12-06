# Practical Luau Example

This folder contains small, original patterns to study and adapt.

## RequestTrainingStance.server.luau

Put the script in `ServerScriptService`. It creates `ReplicatedStorage.RequestTrainingStance` and handles requests from a `LocalScript` with a string stance: `"Guard"` or `"Focus"`.

The server rejects invalid types, unsupported values, and overly frequent requests. This is a teaching example, not a complete combat or inventory system.

**Client-side example:**

```lua
game:GetService("ReplicatedStorage")
    :WaitForChild("RequestTrainingStance")
    :FireServer("Guard")
```

**Review exercise:** Add a server-side player-state check. Then add an automated or manual test that floods the event with invalid strings and observes whether the server stays responsive.
