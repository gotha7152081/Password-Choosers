import random
import string
import time

def generate_password(length, use_uppercase, use_lowercase, use_numbers, use_symbols, use_spaces):
    pools = []
    
    if use_uppercase:
        pools.append(string.ascii_uppercase)
    if use_lowercase:
        pools.append(string.ascii_lowercase)
    if use_numbers:
        pools.append(string.digits)
    if use_symbols:
        pools.append(string.punctuation)

    if not pools and not use_spaces:
        raise ValueError("At least one character type must be selected. Restart the app to try again.")
    
    if use_spaces and not pools:
        return " " * length

    min_required = len(pools) + (1 if use_spaces else 0)
    if length < min_required:
        raise ValueError(f"Length must be at least {min_required} to include all selected character types.")

    all_other_chars = "".join(pools)

    if use_spaces:
        max_spaces = length - len(pools)
        num_spaces = random.randint(1, max_spaces)
        
        password_chars = [random.choice(pool) for pool in pools]
        password_chars += [" "] * num_spaces
        
        remaining_slots = length - len(password_chars)
        password_chars += [random.choice(all_other_chars) for _ in range(remaining_slots)]
        
        random.shuffle(password_chars)
        return ''.join(password_chars)

    password_chars = [random.choice(pool) for pool in pools]
    remaining_slots = length - len(password_chars)
    password_chars += [random.choice(all_other_chars) for _ in range(remaining_slots)]
    random.shuffle(password_chars)
    
    return ''.join(password_chars)

def get_yes_no(prompt):
    choice = input(prompt).strip().lower()
    if choice == 'y':
        return True
    if choice == 'n':
        return False
    return None

def hold_open():
    while True:
        time.sleep(60)

def main():
    print("Welcome to Password Chooser")

    try:
        length = int(input("Enter the desired password length: "))
        
        if length <= 0:
            print("Please enter a positive integer for length. Restart the app to try again.")
            hold_open()

        use_uppercase = get_yes_no("Include uppercase letters? (y/n): ")
        if use_uppercase is None:
            print("That option is invalid. Only 'y' or 'n' is allowed. Restart the app to try again.")
            hold_open()

        use_lowercase = get_yes_no("Include lowercase letters? (y/n): ")
        if use_lowercase is None:
            print("That option is invalid. Only 'y' or 'n' is allowed. Restart the app to try again.")
            hold_open()

        use_numbers = get_yes_no("Include numbers? (y/n): ")
        if use_numbers is None:
            print("That option is invalid. Only 'y' or 'n' is allowed. Restart the app to try again.")
            hold_open()

        use_symbols = get_yes_no("Include symbols? (y/n): ")
        if use_symbols is None:
            print("That option is invalid. Only 'y' or 'n' is allowed. Restart the app to try again.")
            hold_open()

        use_spaces = get_yes_no("Include spaces? (y/n): ")
        if use_spaces is None:
            print("That option is invalid. Only 'y' or 'n' is allowed. Restart the app to try again.")
            hold_open()
        
        password = generate_password(length, use_uppercase, use_lowercase, use_numbers, use_symbols, use_spaces)
        label = "Generated Password: "
        print(" " * len(label) + "_" * len(password))
        print(f"{label}{password}")
        
        time.sleep(1.25)
        print("You can close the app now.")
        hold_open()

    except ValueError as e:
        if "invalid literal" in str(e):
            print("Please enter a valid number for the length. Restart the app to try again.")
        else:
            print(e)
        hold_open()

if __name__ == "__main__":
    main()
