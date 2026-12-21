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
        i =1
        cards = self.driver.get_webelements("css:h4.card-title")
        for card in cards:
            card_name = card.text
            if card_name in items:
                self.driver.click_button("xpath:(//div[@class='card-footer']/button)["+str(i)+"]")

        i += 1