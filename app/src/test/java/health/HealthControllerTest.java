package health;

import org.junit.jupiter.api.Test;
import java.util.Map;
import static org.junit.jupiter.api.Assertions.assertEquals;

class HealthControllerTest {
    @Test
    void healthReturnsUp() {
        assertEquals(Map.of("status", "UP"), new HealthController().health());
    }
}
