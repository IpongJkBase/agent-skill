# Ola

## Source and install

- Install `ola` from https://github.com/franciscop/ola with `npm install ola`. The library is MIT licensed.

- Load it from a CDN with `<script src="https://cdn.jsdelivr.net/npm/ola"></script>` when no bundler is involved.

- Use Ola when a value changes often and must glide to its new value instead of jumping, such as live positions, gauges, or sensor readings.

## Create an instance

- Call `Ola(initial, time = 300)` where `time` is the transition length in milliseconds and defaults to 300.

- Pass a single number, an object of numbers, or an array of numbers as the initial value.

```js
import Ola from "ola";

const heater = Ola(20);
const motor = Ola({ angle: 180 }, 1000);
const position = Ola({ x: 0, y: 0 }, 100);
const heights = Ola([0, 0, 0, 0]);
```

- Treat a single number as an alias for `{ value: number }`, so read and write it through the `value` property.

- Keep values reasonable, under `Number.MAX_VALUE / 10`.

## Update the value

- Update with `.set()` or by assigning the property directly. The change is async and smooth, never instant.

```js
heater.value = 25;
motor.angle = 90;
position.set({ x: 100, y: 100 });
heights[1] = 120;
```

- Pass a new duration with `.set()` to change the transition length for later updates, as in `pos.set({ x: 100 }, 3000)`.

- Expect a mid-transition update to stay smooth. Ola re-interpolates from the current value instead of snapping, so repeated updates never produce harsh corners.

## Read the value

- Read the value as a plain property or with `.get()` at any moment. Ola computes the current value lazily, only when read.

```js
console.log(heater.value);
console.log(motor.angle);
console.log(position.get("x"));
console.log(heights[1]);
```

- Poll inside `setInterval` or `requestAnimationFrame` and paint from the read value. There is no tick or update call to run first.

```js
const pos = Ola({ x: 0, y: 0 });
window.addEventListener("click", (e) => {
  pos.set({ x: e.pageX, y: e.pageY });
});

setInterval(() => {
  ball.style.left = `${pos.x}px`;
  ball.style.top = `${pos.y}px`;
}, 10);
```

## Inspect an in-flight transition

- Read `._value` for the transition details, such as `{ to: 25, from: 20 }`, and `.$value` for the value the transition will end at.

```js
console.log(heater._value);
console.log(heater.$value);
```

- Create many independent instances freely. Each one tracks its own value, so one thousand instances update without interfering with each other.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Websites

- [Ola on GitHub](https://github.com/franciscop/ola) for the README, the source, and the live demos linked from it.

## Alternatives for better results

- Use Ola for smooth realtime interpolation of numbers and use a full tweening library when the task needs timelines, easing curves, or playback control.
