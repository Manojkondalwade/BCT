import hashlib

def hash_data(data):
    return hashlib.sha256(data.encode()).hexdigest()

def merkle_root(transactions):
    # Step 1: hash every transaction (these are the leaves)
    level = [hash_data(tx) for tx in transactions]
    print("Leaf hashes:")
    for h in level:
        print("  ", h[:20] + "...")

    # Step 2: combine pairs until only one hash is left
    while len(level) > 1:
        if len(level) % 2 == 1:        # odd number? repeat the last hash
            level.append(level[-1])

        next_level = []
        for i in range(0, len(level), 2):
            next_level.append(hash_data(level[i] + level[i + 1]))
        level = next_level

        print("\nNext level:")
        for h in level:
            print("  ", h[:20] + "...")

    return level[0]

# Original transactions
transactions = ["A pays B 5", "B pays C 3", "C pays D 2", "D pays E 1"]
root1 = merkle_root(transactions)
print("\nOriginal Merkle Root:", root1)

# Tampered transaction (3rd one changed)
print("\n----- After tampering -----")
transactions[2] = "C pays D 200"
root2 = merkle_root(transactions)
print("\nNew Merkle Root     :", root2)

# Verification
if root1 == root2:
    print("\nResult: Transactions are SAFE (roots match)")
else:
    print("\nResult: Data TAMPERED (roots do not match)")