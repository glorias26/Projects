from models.virtual_machine import VirtualMachine
from models.storage_account import StorageAccount
from models.sql_database import SQLDatabase
from models.resource_group import ResourceGroup
from utils.file_handler import save_resources, load_resources, log_data
from utils.formatter import print_banner, divider
from utils.validators import validate_location, validate_name

def main():

    resources = []

    while True:
        print_banner("\nWelcome to Azure Resource Manager")
        print("1. Create Virtual Machine")
        print("2. Create Storage Account")
        print("3. Create SQL Database")
        print("4. Create Resource Group")
        print("5. List Resources")
        print("6. Save to File")
        print("7. Load from File")
        print("8. Search Resource by Name")
        print("9. Delete Resource by Name")
        print("10. Exit")

        divider()
        option = input("Choose an option: ")
        divider()

        if option == "1":
            name = input("Enter VM name: ")
            location = input("Enter location: ")
            size = input("Enter VM size: ")

            if validate_name(name) and validate_location(location) and size:
                vm = VirtualMachine(name, location, size)
                resources.append(vm)
                log_data("Created resource: {}".format(vm))
                print("Virtual Machine created.")
            else:
                print("Invalid input. Please check the name or location.")

        elif option == "2":
            name = input("Enter Storage Account name: ")
            location = input("Enter location: ")
            tier = input("Enter Tier(Standard/Premium): ")

            if validate_name(name) and validate_location(location) and tier in ["Standard", "Premium"]:
                sa = StorageAccount(name, location, tier)
                resources.append(sa)
                log_data("Created resource: {}".format(sa))
                print("Storage Account created.")
            else:
                print("Invalid input. Please check the name, location, or tier.")

        elif option == "3":
            name = input("Enter SQL Database name: ")
            location = input("Enter location: ")
            edition = input("Enter (Basic/Standard): ")

            if validate_name(name) and validate_location(location) and edition in ["Basic", "Standard"]:
                db = SQLDatabase(name, location, edition)
                resources.append(db)
                log_data("Created resource: {}".format(db))
                print("SQL Database created.")
            else:
                print("Invalid input. Please check the name, location, or edition.")

        elif option == "4":
            name = input("Enter Resource Group name: ")
            location = input("Enter location: ")

            if validate_name(name) and validate_location(location):
                rg = ResourceGroup(name, location)
                for item in resources:
                    rg.add_resource(item)
                resources.append(rg)
                log_data("Created resource group: {}".format(rg))
                print("Resource Group created.")
            else:
                print("Invalid name or location.")

        elif option == "5":
            if not resources:
                print("No resources created yet.")
            else:
                for r in resources:
                    print(r)

        elif option == "6":
            save_resources(resources, "data/resources.json")
            print("Resources are saved to file.")

        elif option == "7":
            loaded = load_resources("data/resources.json")
            print("Resources are loaded from file: {}".format(loaded))

        elif option == "8":
            search = input("Enter resource name to search: ")
            found = False
            for r in resources:
                if search.lower() in str(r).lower():
                    print("Found: {}".format(r))
                    found = True
            if not found:
                print("No matching resource found.")

        elif option == "9":
            delete_name = input("Enter resource name to delete: ")
            for r in resources:
                if hasattr(r, 'name') and r.name == delete_name:
                    resources.remove(r)
                    print("Deleted resource: {}".format(r))
                    break
            else:
                print("Resource not found.")

        elif option == "10":
            print("Exiting program. Goodbye! ")
            break

        else:
            print("Invalid choice. Please select a valid option.")

        divider()

if __name__ == "__main__":
    main()

