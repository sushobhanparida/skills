# React Native theme code

Generate into the existing token owner from DESIGN.md and MOTION.md. Code wins when gallery and implemented roles disagree. This complete `theme.ts` starter uses invented Pulse colours. Requires `react-native-reanimated` 4.x in an app configured for its matching React Native/Worklets versions; retain the app's lockfile. [withSpring](https://docs.swmansion.com/react-native-reanimated/docs/animations/withSpring/) and [withTiming](https://docs.swmansion.com/react-native-reanimated/docs/animations/withTiming/) document these APIs.

```ts
import {Easing, ReduceMotion, withSpring, withTiming} from 'react-native-reanimated';

export type Personality = 'calm' | 'snappy' | 'playful' | 'native-ios' | 'material-3';
const profiles = {
  calm: {ms: [120,200,320,450], k: 225, z: 1, bezier: [0.2,0,0,1]},
  snappy: {ms: [80,140,220,300], k: 625, z: .9, bezier: [.23,1,.32,1]},
  playful: {ms: [120,200,320,500], k: 400, z: .65, bezier: [.23,1,.32,1]},
  'native-ios': {ms: [100,180,300,500], k: 4*Math.PI*Math.PI/.25, z: 1, bezier: [.32,.72,0,1]},
  'material-3': {ms: [100,200,300,500], k: 700, z: .9, bezier: [.1,.7,.1,1]},
} as const;

export function makeTheme(dark = false, personality: Personality = 'snappy') {
  const p = profiles[personality];
  return {
    colors: dark
      ? {canvas: '#151c17', surface: '#202a22', text: '#eef3e9', muted: '#bbcbbb', accent: '#aacfb2'}
      : {canvas: '#f5f6f0', surface: '#ffffff', text: '#1b211b', muted: '#566356', accent: '#436850'},
    spacing: {xs: 4, sm: 8, md: 16, lg: 24, xl: 32},
    radii: {control: 12, sheet: 20},
    type: {title: {fontFamily: 'Inter-SemiBold', fontSize: 24, lineHeight: 30},
      body: {fontFamily: 'Inter-Regular', fontSize: 14, lineHeight: 21}},
    motion: {personality, ms: p.ms,
      spring: {mass: 1, stiffness: p.k, damping: 2*p.z*Math.sqrt(p.k),
        reduceMotion: ReduceMotion.System},
      timing: {duration: p.ms[2], easing: Easing.bezier(p.bezier[0], p.bezier[1], p.bezier[2], p.bezier[3]),
        reduceMotion: ReduceMotion.System}},
  };
}
export type Theme = ReturnType<typeof makeTheme>;
export type Motion = Theme['motion'];
// Call in a worklet, e.g. inside a gesture handler / animated reaction.
export function settle(value: number, motion: Motion, velocity = 0) {
  'worklet';
  return withSpring(value, {...motion.spring, velocity});
}
export function reveal(value: number, motion: Motion) {
  'worklet';
  return withTiming(value, motion.timing);
}
```

Pass the configuration selected by the app's theme context, rather than creating a second default theme inside a helper. For example, inside a component using the app's `useTheme()` hook and an existing shared `offset` value:

```ts
const {motion} = useTheme(); // context holds makeTheme(dark, selectedPersonality)
const drag = Gesture.Pan().onEnd(event => {
  offset.value = settle(0, motion, event.velocityY); // same coordinate units
});
// In another worklet, e.g. an animated reaction:
// opacity.value = reveal(1, motion);
```

Use `useColorScheme()` and a context to select light/dark once; register the actual font files on both OSes and verify font names. Space/radius/type roles must match the document and production components, not only stories. Do not use spring travel for opacity: use a clamped timing transition. Pass explicit gesture velocity to withSpring when settling; do not combine duration-based and physical config keys.

The arrays are micro/short/medium/long milliseconds. Physics uses mass=1 and damping=2*z*sqrt(k); these are deliberate [research](../research/motion-interaction-notes.md) overrides, not Reanimated defaults. Native-ios should delegate to native navigation/sheets, using the table only for custom surfaces. Material uses standard spatial k=700,z=.9; effects should use k=1600,z=1 or a nonovershooting tween; custom sheet fallback is 400 ms entry/200 ms exit. Respect `useReducedMotion`/AccessibilityInfo too: remove layout travel and stagger in custom code and preserve static status. Snappy's optional reduced fade is 80 ms; others 100 ms. Verify changed preference handling against the installed version. Reanimated does not provide haptics.

Template and device behavior **untested here** on Windows. Render using [the RN recipe](verify-react-native.md), then fix and recapture before accepting the theme.
