# Compose verification with Paparazzi

**Untested here**: Gradle/Kotlin compilation, Android layoutlib rendering and screenshots. [Paparazzi releases](https://github.com/cashapp/paparazzi/releases) checked 2026-12-02: latest listed is **2.0.0-alpha05.1** (prerelease); stable **1.3.5** is the conservative recipe below. Pin `app.cash.paparazzi` plugin **1.3.5** and its `app.cash.paparazzi:paparazzi:1.3.5` artifact resolved by the plugin, plus `junit:junit:4.13.2`. Check compatibility with your existing AGP/Gradle/JDK before adopting; do not silently upgrade the production toolchain to an alpha.

In the Android library/app module's build.gradle.kts, retain existing Android/Compose plugins:

```kotlin
plugins { id("app.cash.paparazzi") version "1.3.5" }
dependencies { testImplementation("junit:junit:4.13.2") }
```

Put this test under `src/test/java/.../HabitSnapshotTest.kt`, replacing the illustrative Row with the actual production component and wrapping in the generated app theme:

```kotlin
import app.cash.paparazzi.Paparazzi
import app.cash.paparazzi.DeviceConfig
import org.junit.Rule
import org.junit.Test
import androidx.compose.foundation.layout.*
import androidx.compose.material3.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp

class HabitSnapshotTest {
    @get:Rule val paparazzi = Paparazzi(deviceConfig = DeviceConfig.PIXEL_5)
    @Test fun row() {
        paparazzi.snapshot {
            MaterialTheme {
                Surface { Row(Modifier.fillMaxWidth().padding(24.dp)) {
                    Column {
                        Text("Drink water", style = MaterialTheme.typography.titleMedium)
                        Text("A small step, every day", style = MaterialTheme.typography.bodyMedium)
                    }
                } }
            }
        }
    }
}
```

Run `./gradlew :app:recordPaparazziDebug` for a new baseline, open the PNG under `app/src/test/snapshots/images/`, then `./gradlew :app:verifyPaparazziDebug` for regression checks. Windows uses `gradlew.bat`. [Upstream tasks](https://github.com/cashapp/paparazzi#tasks) produce an HTML report under `app/build/reports/paparazzi/` and failures under `app/build/paparazzi/failures/`. Report actual absolute paths. Only record after review; do not overwrite a baseline to suppress a failure. Paparazzi needs an installed Android SDK/layoutlib-compatible setup but no emulator for these captures.

Match the closest existing twin's device config, density, locale, theme, font scale, layout direction and fixture state. Use actual bundled fonts. For bottom sheets capture the production host in the presented state, including scrim, rather than only the sheet's Column. Some dialog/window/platform content needs emulator integration screenshots; mark that capture unverified when layoutlib cannot render it.

Open twin and candidate side by side/overlay. Check header style, row height, paddings, radii, orphan wraps, clipped text, invented elements and hierarchy; also type weight, icon set, surfaces and primary action. For every deviation record the DESIGN.md rule, owning component/token and correction. Fix that owner, rerender and reopen. Repeat dark theme, enlarged text, long labels and relevant empty/filled/loading/error/selected states. Accepted pixel tolerance is a project decision; no generic threshold establishes good design.

This is endpoint verification. Separately record transitions and test interruption/reversal, system reduced motion, back/drag, focus and haptics on emulator/hardware. Report twin/candidate paths, compared environment, remaining mismatches and all unverified checks.
