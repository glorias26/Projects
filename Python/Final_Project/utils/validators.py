def validate_location(location):
    valid_locations = ["west-eu", "east-eu", "west-us", "east-us", "asia"]
    return location in valid_locations

def validate_name(name):
    valid_names = ["vm-web1", "vm-web2", "db1", "db2", "rg1", "rg2", "sta1", "sta2"]
    return name in valid_names


