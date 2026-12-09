import sys
for line in sys.stdin: 
    parts = line.split()
    alice_count = int(parts[0].split(":")[1])
    total_count = int(parts[1])
    proportion = alice_count / total_count
    print(parts[2], proportion)
