from models.base import AzureResource

class StorageAccount(AzureResource):
    def __init__(self, name, location, tier):
        super().__init__(name, location)
        self.tier = tier

    def __str__(self):
        return "Storage Account [{} - Tier: {}]".format(super().__str__(), self.tier)
