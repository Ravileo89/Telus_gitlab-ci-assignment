package tests;

import org.junit.jupiter.api.*;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;
import io.github.bonigarcia.wdm.WebDriverManager;

public class RaviTest {

    private WebDriver driver;

    @BeforeEach
    public void initDriver() {
        // Automatically setup ChromeDriver
        WebDriverManager.chromedriver().setup();
        driver = new ChromeDriver();
        driver.manage().window().maximize();
    }

    @Test
    public void openPublicWebsite() {
        // Change this URL to test any public website
        String url = "https://www.telus.com/digital";

        driver.get(url);

        String pageTitle = driver.getTitle();
        Assertions.assertFalse(pageTitle.isEmpty(), "Page title should not be empty");

        System.out.println("Website opened successfully! Title: " + pageTitle);
    }

    @AfterEach
    public void closeDriver() {
        if (driver != null) {
            driver.quit();
        }
    }
}
