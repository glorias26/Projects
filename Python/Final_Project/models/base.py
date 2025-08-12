class AzureResource:
    def __init__(self, name, location):
        self.name = name
        self.location = location

    def __str__(self):
        return f"{self.__class__.__name__} - Name: {self.name}, Location: {self.location}"

    def __repr__(self):
        return f"AzureResource(name={self.name!r}, location={self.location!r})"
    
    