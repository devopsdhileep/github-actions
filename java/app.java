public class Main {
    public static void main(String[] args) {
        System.out.println("Java infinite loop started...");

        while (true) {
            System.out.println("Container is running...");

            try {
                Thread.sleep(5000); // Wait 5 seconds
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                break;
            }
        }
    }
}
