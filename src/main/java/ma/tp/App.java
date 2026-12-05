package ma.tp;

public final class App {
    private App() {}

    public static String message() {
        return "Bonjour, Jenkins Multibranch !";
    }

    public static void main(String[] args) {
        System.out.println(message());
    }
}
