Inheritance and Libraries

## What I Built Today

I built two separate contracts to learn inheritance and libraries in Solidity.

**File 1: Animal.sol** - Learning inheritance with virtual and override
**File 2: MathLib.sol** - Learning libraries with a calculator contract

---

## File 1: Animal.sol (Inheritance)

### What It Does
Three contracts that show how child contracts inherit from a parent.

### The Code Structure
- **Animal** (parent) - has a speak() function marked as virtual
- **Dog** (child) - inherits from Animal and overrides speak() to return "Bark"
- **Cat** (child) - inherits from Animal and overrides speak() to return "Meow"

### Key Concepts
| Keyword | What It Means |
|---------|----------------|
| `virtual` | Parent allows child to change this function |
| `override` | Child changes the parent function |
| `is` | Connects child to parent (Dog is Animal) |

### How to Test
1. Deploy Animal contract → call speak() → returns "Some animal sound"
2. Deploy Dog contract → call speak() → returns "Bark"
3. Deploy Cat contract → call speak() → returns "Meow"

---

## File 2: MathLib.sol (Library)

### What It Does
A reusable math library and a calculator contract that uses it.

### The Code Structure
- **MathLib** - library with sub() and multiply() functions
- **Calculator** - contract that imports and uses MathLib

### Functions Available

| Function | What It Does | Example |
|----------|--------------|---------|
| `sub(a, b)` | Subtracts b from a | sub(10, 3) = 7 |
| `multiply(a, b)` | Multiplies a and b | multiply(4, 5) = 20 |

### How to Test
1. Deploy Calculator contract
2. Call subtract(10, 3) → returns 7
3. Call multiply(4, 5) → returns 20
4. Call subtract(3, 10) → gives error (can't go negative)

---

## What I Learned

### About Inheritance
- Child contracts automatically get parent functions
- virtual and override make it clear what can be changed
- Helps organize code and avoid repetition

### About Libraries
- Libraries cannot store data (no state variables)
- Functions in libraries are usually pure
- Libraries save gas because they aren't stored with contracts
- Same library can be used by many contracts
