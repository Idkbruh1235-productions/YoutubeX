// With app.py running:  java Open.java "https://youtu.be/VIDEO_ID"
import java.awt.Desktop;
import java.net.URI;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

public class Open {
    public static void main(String[] args) throws Exception {
        if (args.length != 1) {
            System.out.println("Usage: java Open.java \"<youtube link>\"");
            return;
        }
        String link = URLEncoder.encode(args[0], StandardCharsets.UTF_8);
        Desktop.getDesktop().browse(URI.create("http://localhost:8001/?link=" + link));
    }
}
