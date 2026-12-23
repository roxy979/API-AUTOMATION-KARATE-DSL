package examples.reserva;

import com.intuit.karate.junit5.Karate;

public class ReservaRunner {

    @Karate.Test
    Karate testAllFeatures() {
        return Karate.run().relativeTo(getClass());
    }

}