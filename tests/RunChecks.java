import java.nio.file.*;
import java.net.*;
import java.util.*;
import javax.tools.ToolProvider;

/** Compile all production sources, then run the isolated SQL Server regression suite. */
public class RunChecks {
    public static void main(String[] args) throws Exception {
        Path output = Files.createTempDirectory("shoe-flow-check-");
        List<String> options = new ArrayList<>(List.of("-encoding", "UTF-8", "--release", "17",
                "-classpath", System.getProperty("java.class.path"), "-d", output.toString()));
        try (var paths = Files.walk(Path.of("src/java"))) {
            paths.filter(p -> p.toString().endsWith(".java")).forEach(p -> options.add(p.toString()));
        }
        options.add("tests/control/FlowRegressionTest.java");
        if (ToolProvider.getSystemJavaCompiler().run(null, System.out, System.err, options.toArray(String[]::new)) != 0) {
            throw new AssertionError("Compilation failed");
        }
        System.out.println("PASS: all production Java sources compile");
        try (URLClassLoader loader = new URLClassLoader(new URL[]{output.toUri().toURL()}, ClassLoader.getSystemClassLoader())) {
            loader.loadClass("control.FlowRegressionTest").getMethod("main", String[].class).invoke(null, (Object) new String[0]);
        } finally {
            try (var paths = Files.walk(output)) {
                for (Path path : paths.sorted(Comparator.reverseOrder()).toList()) Files.delete(path);
            }
        }
    }
}
