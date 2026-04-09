# PlatinumRx Assignment
# Remove duplicate characters from string using loop

def remove_duplicates(s):
    # Input validation
    if not isinstance(s, str):
        raise ValueError("Input must be a string")

    result = ""
    seen = set()

    for char in s:
        if char not in seen:
            result += char
            seen.add(char)

    return result


# Test Cases
print(remove_duplicates("programming"))  # progamin
print(remove_duplicates("aabbcc"))      # abc
print(remove_duplicates("abc"))         # abc
print(remove_duplicates(""))            # ""

# Edge cases
print(remove_duplicates("Aa"))          # Aa (case-sensitive)
# print(remove_duplicates(123))         # Error