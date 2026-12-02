# Jetpack Compose theme code

Turn accepted DESIGN.md/MOTION.md rules into the existing theme owner; code tokens win over screenshot estimates. This complete Material 3 template uses invented Pulse seed roles. Keep your project's compatible Compose BOM/Kotlin/AGP lock versions; these APIs are from animation-core, runtime and material3.

```kotlin
import androidx.compose.animation.core.*
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp

enum class Personality(val ms: List<Int>, val k: Float, val z: Float) {
    Calm(listOf(120,200,320,450),225f,1f),
    Snappy(listOf(80,140,220,300),625f,.9f),
    Playful(listOf(120,200,320,500),400f,.65f),
    NativeIos(listOf(100,180,300,500),157.91367f,1f),
    Material3(listOf(100,200,300,500),700f,.9f);
    val entry: Easing get() = when(this) {
        Calm -> CubicBezierEasing(.2f,0f,0f,1f)
        Snappy, Playful -> CubicBezierEasing(.23f,1f,.32f,1f)
        NativeIos -> CubicBezierEasing(.32f,.72f,0f,1f)
        Material3 -> CubicBezierEasing(.1f,.7f,.1f,1f)
    }
    fun spatial(reduced: Boolean): FiniteAnimationSpec<Float> =
        if (reduced) snap() else spring(dampingRatio=z, stiffness=k)
    fun effect(reduced: Boolean): FiniteAnimationSpec<Float> =
        tween(if (reduced) 0 else ms[1], easing=entry)
}
data class Spaces(val small: androidx.compose.ui.unit.Dp = 8.dp,
    val medium: androidx.compose.ui.unit.Dp = 16.dp,
    val large: androidx.compose.ui.unit.Dp = 24.dp)
data class Radii(val control: androidx.compose.ui.unit.Dp = 12.dp,
    val sheet: androidx.compose.ui.unit.Dp = 20.dp)
val LocalSpaces = staticCompositionLocalOf { Spaces() }
val LocalRadii = staticCompositionLocalOf { Radii() }
val LocalMotion = staticCompositionLocalOf { Personality.Snappy }
private val Light = lightColorScheme(primary=Color(0xff436850),
    background=Color(0xfff5f6f0), surface=Color.White,
    onPrimary=Color.White, onBackground=Color(0xff1b211b), onSurface=Color(0xff1b211b))
private val Dark = darkColorScheme(primary=Color(0xffaacfb2),
    background=Color(0xff151c17), surface=Color(0xff202a22),
    onPrimary=Color(0xff163822), onBackground=Color(0xffeef3e9), onSurface=Color(0xffeef3e9))
@Composable
fun PulseTheme(dark: Boolean = isSystemInDarkTheme(),
    motion: Personality = Personality.Snappy, content: @Composable () -> Unit) {
    CompositionLocalProvider(LocalSpaces provides Spaces(), LocalRadii provides Radii(),
        LocalMotion provides motion) {
        MaterialTheme(colorScheme=if(dark) Dark else Light,
            typography=Typography(), content=content)
    }
}
```

Replace `Typography()` with the DESIGN.md type scale and a bundled `FontFamily(Font(R.font.inter_regular,...),...)` when the app has fonts. Fill every used colour role; dynamic colour is an explicit project choice, not a silent override of accepted branding. Read `LocalSpaces.current.large` and `LocalRadii.current.sheet` in shared components. Use `animateFloatAsState(targetValue=..., animationSpec=LocalMotion.current.spatial(reduced), label="...")` for spatial values and `effect` for alpha.

The micro/short/medium/long arrays and mass-normalized k/z map all five [research profiles](../research/motion-interaction-notes.md). NativeIos is a derived physical feel only; use Android navigation on Android. Material3 prefers the installed MaterialTheme motion scheme and native ModalBottomSheet; custom compatibility open/close is 400/200 ms emphasized decelerate/accelerate. Its standard spatial spring is k=700,z=.9, effects k=1600,z=1. Compose `tween()` defaults differ, so set easing explicitly. See [animation specs](https://developer.android.com/develop/ui/compose/animation/customize).

Honor system animator duration scale and the app's reduced-motion preference; for custom code pass `reduced=true`, remove spatial travel/stagger and keep static status, optionally fade 80 ms snappy /100 ms others. Test runtime setting changes and interruptions on device. **Untested here**: Kotlin compilation, Android rendering, motion and hardware feedback. Follow [verification](verify-compose.md).
