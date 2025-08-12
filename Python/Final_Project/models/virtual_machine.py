from models.base import AzureResource

class VirtualMachine(AzureResource):
    def __init__(self, name, location, size):
        super().__init__(name, location)
        self.size = size

    def __str__(self):
        return "Virtual Machine [{} - Size: {}]".format(super().__str__(), self.size)
