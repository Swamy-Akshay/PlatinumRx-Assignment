# PlatinumRx Assignment
# Convert minutes to human readable format

def convert_minutes(minutes):
    # Input validation
    if not isinstance(minutes, int):
        raise ValueError("Input must be an integer")

    if minutes < 0:
        raise ValueError("Minutes cannot be negative")

    hours = minutes // 60
    remaining = minutes % 60

    if hours > 0 and remaining > 0:
        return f"{hours} hrs {remaining} minutes"
    elif hours > 0:
        return f"{hours} hrs"
    else:
        return f"{remaining} minutes"


# Test Cases
print(convert_minutes(130))   # 2 hrs 10 minutes
print(convert_minutes(60))    # 1 hrs
print(convert_minutes(45))    # 45 minutes
print(convert_minutes(0))     # 0 minutes

# Edge cases
#print(convert_minutes(-10))  # Error
#print(convert_minutes("90")) # Error