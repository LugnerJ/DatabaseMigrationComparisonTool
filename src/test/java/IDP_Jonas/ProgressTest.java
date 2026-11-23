package IDP_Jonas;

import org.junit.jupiter.api.Test;

import java.time.Duration;
import java.util.stream.Stream;

import static org.assertj.core.api.Assertions.assertThat;

class ProgressTest {

    @Test
    void countsOutcomesAndRunningCases() {
        Progress progress = new Progress("test");
        assertThat(progress.track(Stream.of("a", "b", "c")).toList()).containsExactly("a", "b", "c");

        progress.start("a");
        progress.start("b");
        progress.finish("a", "DONE", "1 -> 1 statements");

        assertThat(progress.summary())
                .startsWith("1/3 finished, 1 running | DONE 1 | elapsed ")
                .contains("ETA ~");

        progress.finish("b", "FLAKY", "");
        progress.start("c");
        progress.finish("c", "DONE", "");
        assertThat(progress.summary()).startsWith("3/3 finished, 0 running | DONE 2, FLAKY 1 | elapsed ")
                .doesNotContain("ETA");
    }

    @Test
    void formatsDurations() {
        assertThat(Progress.format(Duration.ofSeconds(42))).isEqualTo("42s");
        assertThat(Progress.format(Duration.ofSeconds(125))).isEqualTo("2m05s");
        assertThat(Progress.format(Duration.ofMinutes(185))).isEqualTo("3h05m");
    }

    @Test
    void firstLineIsShort() {
        assertThat(Progress.firstLine("first\nsecond")).isEqualTo("first");
        assertThat(Progress.firstLine("x".repeat(300))).hasSize(160).endsWith("...");
        assertThat(Progress.firstLine(null)).isEmpty();
    }
}
