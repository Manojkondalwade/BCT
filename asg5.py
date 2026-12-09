import hashlib

def sha256(text: str) -> str:
    return hashlib.sha256(text.encode()).hexdigest()

def bit_diff(h1: str, h2: str) -> int:
    b1 = bin(int(h1, 16))[2:].zfill(256)
    b2 = bin(int(h2, 16))[2:].zfill(256)
    return sum(a != b for a, b in zip(b1, b2))

msg1 = "Blockchain is secure"
msg2 = "Blockchain is secure."   # only one character added
msg3 = "blockchain is secure"    # only case changed

h1, h2, h3 = sha256(msg1), sha256(msg2), sha256(msg3)

print("Input 1:", msg1, "\nSHA-256:", h1, "\n")
print("Input 2:", msg2, "\nSHA-256:", h2, "\n")
print("Input 3:", msg3, "\nSHA-256:", h3, "\n")

print("Bits changed (1 vs 2):", bit_diff(h1, h2), "/ 256")
print("Bits changed (1 vs 3):", bit_diff(h1, h3), "/ 256")

# Properties
print("\nSame input, same hash?", sha256(msg1) == sha256(msg1))
print("Output length (hex chars):", len(h1), "= 256 bits")

# Chain-style demo: changing block data breaks the next hash
prev = "0" * 64
for i, data in enumerate(["Tx A->B 5", "Tx B->C 2", "Tx C->D 1"], 1):
    prev = sha256(prev + data)
    print(f"Block {i} hash: {prev}")