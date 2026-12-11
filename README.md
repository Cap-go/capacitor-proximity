# @capgo/capacitor-proximity

Blank or dim the screen when the phone is held to the ear, like the native phone app, for calls and voice messages in your Capacitor app.

<a href="https://capgo.app/?ref=plugin_proximity"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-proximity" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_proximity">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_proximity) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-proximity` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-proximity to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_proximity) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_proximity)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-proximity/main/assets/github-social-preview.png" alt="@capgo/capacitor-proximity for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Enable**: `enable()` starts proximity monitoring.
- **Disable**: `disable()` stops it.
- **Status**: `getStatus()` returns sensor availability and the enabled state.
- **Native sensors**: `UIDevice` proximity monitoring on iOS. On Android, the proximity sensor dims the screen to its lowest brightness while something is close.
- **Platforms**: iOS and Android. Not available on web.

## Why this plugin

This plugin wraps the native proximity APIs used by iOS and Android so a Capacitor app can:

- Enable proximity monitoring when a screen should react to the user's face or hand.
- Disable it cleanly when the flow ends.
- Check whether the current device supports the sensor.
- Read the plugin version from native code.

On iOS, the plugin forwards directly to `UIDevice.isProximityMonitoringEnabled`.
On Android, it listens to the device proximity sensor and dims the active app window while the sensor is covered.

## Platform support

| Platform | Support |
|----------|---------|
| iOS      | ✅ Uses native proximity monitoring |
| Android  | ✅ Uses `Sensor.TYPE_PROXIMITY` and dims the current app window |
| Web      | ❌ Not available |

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.*.* | v9.*.* | ✅ |
| v8.*.* | v8.*.* | On demand |
| v7.*.*         | v7.*.*                  | On demand  |
| v6.*.*         | v6.*.*                  | ❌         |
| v5.*.*         | v5.*.*                  | ❌         |

> The plugin major version follows the Capacitor major version.

## Migrating from v8 to v9

v9 of `@capgo/capacitor-proximity` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-proximity@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

## Install

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-proximity` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
bun add @capgo/capacitor-proximity
bunx cap sync
```

## Usage

```ts
import { CapacitorProximity } from '@capgo/capacitor-proximity';

const status = await CapacitorProximity.getStatus();

if (status.available) {
  await CapacitorProximity.enable();

  // ...run your near-ear or face-down flow...

  await CapacitorProximity.disable();
}
```

## Notes

- Test on a real device. Simulators and most desktop browsers do not expose a proximity sensor.
- On Android, the plugin only affects the current app window. It does not control the full system display outside your app.
- On iOS, Apple controls the exact screen-off behavior once proximity monitoring is enabled.

## Example app

The `example-app/` folder contains a small Vite demo for checking status, enabling the plugin, disabling it, and reading the native version.

<!-- capgo-related-plugins:start -->
## Related Capgo Plugins

### Need more features? Full-suite Capgo plugins

This plugin is a focused, lightweight package. If you need a broader native feature set in one plugin:

- [`@capgo/capacitor-device-info`](https://github.com/Cap-go/capacitor-device-info) ([docs](https://capgo.app/docs/plugins/device-info/)) — Need more than Reading device proximity sensor status? `@capgo/capacitor-device-info` includes this plus Full hardware telemetry (CPU, memory, GPU, storage, thermal, barometer, light, humidity).

<!-- capgo-related-plugins:end -->

## API

<docgen-index>

* [`enable()`](#enable)
* [`disable()`](#disable)
* [`getStatus()`](#getstatus)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)

</docgen-index>
<!-- test-->
<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Capacitor plugin for enabling proximity monitoring in mobile apps.

### enable()

```typescript
enable() => Promise<void>
```

Enable proximity monitoring.

On iOS this enables `UIDevice.isProximityMonitoringEnabled`.
On Android this starts listening to `TYPE_PROXIMITY` and dims the current
app window while the sensor is covered.

**Since:** 0.0.1

--------------------


### disable()

```typescript
disable() => Promise<void>
```

Disable proximity monitoring.

This restores the default app window behavior and stops sensor monitoring.

**Since:** 0.0.1

--------------------


### getStatus()

```typescript
getStatus() => Promise<ProximityStatusResult>
```

Get the current sensor availability and plugin enabled state.

**Returns:** <code>Promise&lt;<a href="#proximitystatusresult">ProximityStatusResult</a>&gt;</code>

**Since:** 0.0.1

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<PluginVersionResult>
```

Get the current native plugin version.

**Returns:** <code>Promise&lt;<a href="#pluginversionresult">PluginVersionResult</a>&gt;</code>

**Since:** 0.0.1

--------------------


### Interfaces


#### ProximityStatusResult

Result returned by `getStatus()`.

| Prop            | Type                                     | Description                                                      | Since |
| --------------- | ---------------------------------------- | ---------------------------------------------------------------- | ----- |
| **`available`** | <code>boolean</code>                     | Whether the current device exposes a usable proximity sensor.    | 0.0.1 |
| **`enabled`**   | <code>boolean</code>                     | Whether proximity monitoring is currently enabled by the plugin. | 0.0.1 |
| **`platform`**  | <code>'ios' \| 'android' \| 'web'</code> | Platform label returned by the native or web implementation.     | 0.0.1 |


#### PluginVersionResult

Result returned when requesting the plugin version.

| Prop          | Type                | Description                   | Since |
| ------------- | ------------------- | ----------------------------- | ----- |
| **`version`** | <code>string</code> | Native plugin version string. | 0.0.1 |

</docgen-api>
