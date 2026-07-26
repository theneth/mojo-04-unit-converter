# Unit Converter Program in Mojo
# Demonstrates menus, submenus, reusable functions, and validation.

from std.python import Python

def get_input(prompt: String) raises -> String:
    var builtins = Python.import_module("builtins")
    return String(py=builtins.input(prompt))

def parse_float(s: String) raises -> Float64:
    var builtins = Python.import_module("builtins")
    return Float64(py=builtins.float(s))

# Length conversion functions
def meters_to_feet(m: Float64) -> Float64:
    return m * 3.28084

def feet_to_meters(ft: Float64) -> Float64:
    return ft / 3.28084

def km_to_miles(km: Float64) -> Float64:
    return km * 0.621371

def miles_to_km(mi: Float64) -> Float64:
    return mi / 0.621371

# Weight conversion functions
def kg_to_lbs(kg: Float64) -> Float64:
    return kg * 2.20462

def lbs_to_kg(lbs: Float64) -> Float64:
    return lbs / 2.20462

def main() raises:
    print("=== Mojo Unit Converter ===")
    print("1. Length Conversion")
    print("2. Weight Conversion")
    
    var category = get_input("Choose category (1-2): ")
    if category != "1" and category != "2":
        print("Error: Invalid category chosen.")
        return
        
    if category == "1":
        print("\n--- Length Submenu ---")
        print("1. Meters to Feet")
        print("2. Feet to Meters")
        print("3. Kilometers to Miles")
        print("4. Miles to Kilometers")
        var choice = get_input("Choose operation (1-4): ")
        if choice != "1" and choice != "2" and choice != "3" and choice != "4":
            print("Error: Invalid choice chosen.")
            return
            
        var value_str = get_input("Enter value to convert: ")
        try:
            var value = parse_float(value_str)
            if value < 0.0:
                print("Error: Length value cannot be negative.")
                return
            if choice == "1":
                print("Result:", meters_to_feet(value), "feet")
            elif choice == "2":
                print("Result:", feet_to_meters(value), "meters")
            elif choice == "3":
                print("Result:", km_to_miles(value), "miles")
            elif choice == "4":
                print("Result:", miles_to_km(value), "km")
        except err:
            print("Error: Invalid numeric input.")
            
    elif category == "2":
        print("\n--- Weight Submenu ---")
        print("1. Kilograms to Pounds")
        print("2. Pounds to Kilograms")
        var choice = get_input("Choose operation (1-2): ")
        if choice != "1" and choice != "2":
            print("Error: Invalid choice chosen.")
            return
            
        var value_str = get_input("Enter value to convert: ")
        try:
            var value = parse_float(value_str)
            if value < 0.0:
                print("Error: Weight value cannot be negative.")
                return
            if choice == "1":
                print("Result:", kg_to_lbs(value), "lbs")
            elif choice == "2":
                print("Result:", lbs_to_kg(value), "kg")
        except err:
            print("Error: Invalid numeric input.")
