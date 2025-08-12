from models.base import AzureResource

class ResourceGroup(AzureResource):

    resources = []  
    
    def __init__(self, name, location):
        super().__init__(name, location)

    def add_resource(self, res):
        self.resources.append(res)
        print("Added: {} to group: {}".format(res, self.name))

    def __str__(self):
        output = f"Resource Group [{super().__str__()} - Resources: "
        for item in self.resources:
            output += str(item) + " "
        return output.strip() + "]"