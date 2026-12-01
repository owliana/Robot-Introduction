from selenium import webdriver
from selenium.webdriver.common.by import By
import math
import time
link="http://suninjuly.github.io/get_attribute.html"
try:
    browser=webdriver.Chrome()
    browser.get(link)

    chest=browser.find_element(By.ID, "treasure")
    X=chest.get_attribute("valuex")

    Y = str(math.log(abs(12*math.sin(int(X)))))

    browser.find_element(By.ID, "answer").send_keys(Y)
    browser.find_element(By.ID, "robotCheckbox").click()
    browser.find_element(By.ID, "robotsRule").click()
    browser.find_element(By.ID, "robotsRule").click()
    browser.find_element(By.CSS_SELECTOR, "[type='submit']").click()
    time.sleep(3)

    alert_text=browser.switch_to.alert.text
    print(alert_text)

finally:
    browser.quit()