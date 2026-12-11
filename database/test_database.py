from db_helper import (
    create_case,
    add_evidence,
    get_evidence,
    get_case_evidence,
    update_verification_status
)

# Create case
create_case(
    "C002",
    "Office Investigation",
    "Staged office scene",
    "INV002"
)

# Add evidence
add_evidence(
    "E003",
    "C002",
    "Laptop",
    "Laptop found on office table",
    "office.jpg",
    "uploads/office.jpg",
    "INV002"
)

# Retrieve evidence
result = get_evidence("E003")

print("Evidence details:")
print(result)

# Retrieve all evidence for a case
print(get_case_evidence("C002"))

# Update status
update_verification_status("E003", "Verified")
