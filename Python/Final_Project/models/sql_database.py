from models.base import AzureResource

class SQLDatabase(AzureResource):
    def __init__(self, name, location, edition):
        super().__init__(name, location)
        self.edition = edition

    def __str__(self):
        return "SQL Database [{} - Edition: {}]".format(super().__str__(), self.edition)

