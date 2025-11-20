package com.scm.utils;

import io.github.bonigarcia.wdm.WebDriverManager;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.chrome.ChromeOptions;
import org.openqa.selenium.edge.EdgeDriver;
import org.openqa.selenium.edge.EdgeOptions;
import org.openqa.selenium.firefox.FirefoxDriver;
import org.openqa.selenium.firefox.FirefoxOptions;
import org.openqa.selenium.remote.RemoteWebDriver;

import java.io.File;
import java.net.MalformedURLException;
import java.net.URI;
import java.net.URISyntaxException;
import java.net.URL;
import java.time.Duration;

public class DriverManager {
    private static WebDriver driver;
    private static String browserName = System.getProperty("browser", "chrome").toLowerCase();
    private static boolean attachToDebugging = Boolean.parseBoolean(System.getProperty("attachDebug", "false"));
    private static String debugPort = System.getProperty("debugPort", "9222"); // default debugging port
    private static String gridHubUrl = System.getProperty("gridHubUrl", ""); // Selenium Grid hub URL
    private static boolean useGrid = !gridHubUrl.isEmpty(); // Use Grid if hub URL is provided
    private static int pageLoadTimeoutSeconds = Integer.parseInt(System.getProperty("pageLoadTimeout", "0")); // 0 means use default logic

    public static WebDriver getDriver() {
        if (driver == null) {
            driver = createDriver();
        }
        return driver;
    }

    private static WebDriver createDriver() {
        WebDriver webDriver;

        // If Grid hub URL is provided, use remote WebDriver
        if (useGrid) {
            return createRemoteDriver();
        }

        // Otherwise, use local driver
        switch (browserName) {
            case "chrome":
                WebDriverManager.chromedriver().setup();
                ChromeOptions chromeOptions = new ChromeOptions();

                if (attachToDebugging) {
                    // Attach to an already running Chrome
                    chromeOptions.setExperimentalOption("debuggerAddress", "localhost:" + debugPort);
                    // No extra automation flags when attaching
                } else {
                    // Fresh Chrome session
                    chromeOptions.addArguments(
                        "user-data-dir=C:/Users/Abel Wondowsen/AppData/Local/Google/Chrome/User Data",
                        "profile-directory=Default",
                        "--disable-blink-features=AutomationControlled",
                        "--ignore-certificate-errors",
                        "--ignore-ssl-errors",
                        "--allow-insecure-localhost",
                        "--start-maximized"
                    );
                    chromeOptions.setExperimentalOption("excludeSwitches", new String[]{"enable-automation"});
                    chromeOptions.setExperimentalOption("useAutomationExtension", false);
                }

                chromeOptions.setAcceptInsecureCerts(true);

                webDriver = new ChromeDriver(chromeOptions);

                // Remove webdriver flag only for fresh Chrome
                if (!attachToDebugging) {
                    ((JavascriptExecutor) webDriver).executeScript(
                        "Object.defineProperty(navigator, 'webdriver', {get: () => undefined})"
                    );
                }
                break;

            case "edge":
                EdgeOptions edgeOptions = new EdgeOptions();

                if (attachToDebugging) {
                    // When attaching to debugging, use local driver to avoid download attempts
                    String localDriverPath = System.getProperty("user.dir") + File.separator + "drivers" + File.separator + "msedgedriver.exe";
                    File localDriver = new File(localDriverPath);
                    if (localDriver.exists()) {
                        System.setProperty("webdriver.edge.driver", localDriverPath);
                    } else {
                        // Fallback to WebDriverManager if local driver not found
                        WebDriverManager.edgedriver().setup();
                    }
                    // Attach to an already running Edge with remote debugging
                    edgeOptions.setExperimentalOption("debuggerAddress", "localhost:" + debugPort);
                    // No extra automation flags when attaching
                } else {
                    // Fresh Edge session - use WebDriverManager
                    WebDriverManager.edgedriver().setup();
                    edgeOptions.addArguments(
                        "user-data-dir=C:/Users/Abel Wondowsen/AppData/Local/Microsoft/Edge/User Data",
                        "profile-directory=Default",
                        "--ignore-certificate-errors",
                        "--ignore-ssl-errors",
                        "--start-maximized"
                    );
                }

                edgeOptions.setAcceptInsecureCerts(true);
                webDriver = new EdgeDriver(edgeOptions);
                break;

            case "firefox":
                WebDriverManager.firefoxdriver().setup();
                FirefoxOptions firefoxOptions = new FirefoxOptions();
                firefoxOptions.setAcceptInsecureCerts(true);
                webDriver = new FirefoxDriver(firefoxOptions);
                break;

            default:
                throw new IllegalArgumentException("Browser not supported: " + browserName);
        }

        webDriver.manage().window().maximize();
        webDriver.manage().timeouts().implicitlyWait(Duration.ofSeconds(10));
        
        // Set page load timeout - longer when attaching to debugging or if explicitly set
        int timeoutSeconds;
        if (pageLoadTimeoutSeconds > 0) {
            // Use explicitly set timeout
            timeoutSeconds = pageLoadTimeoutSeconds;
        } else if (attachToDebugging) {
            // When attaching to debugging, use longer timeout (120 seconds) due to slower CDP communication
            timeoutSeconds = 120;
        } else {
            // Default timeout for normal sessions
            timeoutSeconds = 60;
        }
        webDriver.manage().timeouts().pageLoadTimeout(Duration.ofSeconds(timeoutSeconds));
        System.out.println("Page load timeout set to: " + timeoutSeconds + " seconds");

        return webDriver;
    }

    private static WebDriver createRemoteDriver() {
        try {
            URL hubUrl = new URI(gridHubUrl).toURL();
            org.openqa.selenium.Capabilities capabilities;

            switch (browserName) {
                case "chrome":
                    ChromeOptions chromeOptions = new ChromeOptions();
                    chromeOptions.addArguments("--start-maximized");
                    chromeOptions.setAcceptInsecureCerts(true);
                    
                    // If debugging is enabled, add debugger address for Grid
                    if (attachToDebugging) {
                        chromeOptions.setExperimentalOption("debuggerAddress", "localhost:" + debugPort);
                    }
                    
                    capabilities = chromeOptions;
                    break;

                case "edge":
                    EdgeOptions edgeOptions = new EdgeOptions();
                    edgeOptions.addArguments("--start-maximized");
                    edgeOptions.setAcceptInsecureCerts(true);
                    
                    // If debugging is enabled, add debugger address for Grid
                    if (attachToDebugging) {
                        edgeOptions.setExperimentalOption("debuggerAddress", "localhost:" + debugPort);
                    }
                    
                    capabilities = edgeOptions;
                    break;

                case "firefox":
                    FirefoxOptions firefoxOptions = new FirefoxOptions();
                    firefoxOptions.setAcceptInsecureCerts(true);
                    capabilities = firefoxOptions;
                    break;

                default:
                    throw new IllegalArgumentException("Browser not supported for Grid: " + browserName);
            }

            RemoteWebDriver remoteDriver = new RemoteWebDriver(hubUrl, capabilities);
            remoteDriver.manage().window().maximize();
            remoteDriver.manage().timeouts().implicitlyWait(Duration.ofSeconds(10));
            
            // Set page load timeout - longer when attaching to debugging or if explicitly set
            int timeoutSeconds;
            if (pageLoadTimeoutSeconds > 0) {
                // Use explicitly set timeout
                timeoutSeconds = pageLoadTimeoutSeconds;
            } else if (attachToDebugging) {
                // When attaching to debugging, use longer timeout (120 seconds) due to slower CDP communication
                timeoutSeconds = 120;
            } else {
                // Default timeout for normal sessions
                timeoutSeconds = 60;
            }
            remoteDriver.manage().timeouts().pageLoadTimeout(Duration.ofSeconds(timeoutSeconds));
            System.out.println("Page load timeout set to: " + timeoutSeconds + " seconds");
            
            return remoteDriver;

        } catch (MalformedURLException | URISyntaxException e) {
            throw new IllegalArgumentException("Invalid Grid Hub URL: " + gridHubUrl, e);
        }
    }

    public static void quitDriver() {
        if (driver != null) {
            driver.quit();
            driver = null;
        }
    }

    public static void closeDriver() {
        if (driver != null) {
            driver.close();
        }
    }

    public static boolean isAttachedToDebugging() {
        return attachToDebugging;
    }

    public static boolean isUsingGrid() {
        return useGrid;
    }

    public static String getGridHubUrl() {
        return gridHubUrl;
    }
}
