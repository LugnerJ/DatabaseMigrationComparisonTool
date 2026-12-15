package IDP_Jonas;

public final class Flags {

    private Flags() {
    }

    public static boolean onUnlessFalse(String property) {
        return !"false".equalsIgnoreCase(System.getProperty(property));
    }
}
