from robot.api.deco import keyword, library
from robot.libraries.BuiltIn import BuiltIn


@library
class Shop:

    def __init__(self):
        self.driver = BuiltIn().get_library_instance("SeleniumLibrary")

    @keyword
    def hello_world(self):
        print("Hello World")

    @keyword
    def add_items_to_cart_and_checkout(self,items):
        cards = self.driver.get_webelements("css:h4.card-title")
        selected_count = 0
        for i, card in enumerate(cards, start=1):
            card_name = card.text
            if card_name in items:
                self.driver.click_button("xpath:(//div[@class='card-footer']/button)["+str(i)+"]")
                selected_count += 1
                self.driver.wait_until_element_contains("css:a.btn-primary", str(selected_count))


        self.driver.click_element("css:a.btn-primary");