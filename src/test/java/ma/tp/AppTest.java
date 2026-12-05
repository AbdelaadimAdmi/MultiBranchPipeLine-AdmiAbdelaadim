package ma.tp;

public final class AppTest {
    public static void main(String[] args) {
        String expected = "Bonjour, Jenkins Multibranch !";
        String actual = App.message();
        if (!expected.equals(actual)) {
            throw new AssertionError("Expected '" + expected + "' but got '" + actual + "'");
        }
        System.out.println("AppTest passed");
    }
}
