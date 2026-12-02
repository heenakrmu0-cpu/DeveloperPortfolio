# System Profile

| Component | Specification |
| --- | --- |
| CPU Model Name and Cores | <Your CPU Model, e.g., Intel Core i5 ..., X cores> |
| Total RAM and Available RAM | <Total RAM, e.g., X GB total / Y GB available> |
| Primary Storage (Size & Type) | <Storage size and type, e.g., 512 GB SSD> |
| Operating System & Kernel Version | <OS name and kernel version from uname -a> |

## Binary Number Representation

### Decimal 75 to Binary (Step-by-Step Division by 2)
* 75 ÷ 2 = 37, remainder **1**
* 37 ÷ 2 = 18, remainder **1**
* 18 ÷ 2 = 9, remainder **0**
* 9 ÷ 2 = 4, remainder **1**
* 4 ÷ 2 = 2, remainder **0**
* 2 ÷ 2 = 1, remainder **0**
* 1 ÷ 2 = 0, remainder **1**

Reading the remainders from bottom to top gives **1001011** (or `01001011` in 8-bit).

### Binary 110101 to Decimal (Positional Weight Method)
* (1 × 2⁵) + (1 × 2⁴) + (0 × 2³) + (1 × 2²) + (0 × 2¹) + (1 × 2⁰)
* = (1 × 32) + (1 × 16) + (0 × 8) + (1 × 4) + (0 × 2) + (1 × 1)
* = 32 + 16 + 0 + 4 + 0 + 1 = **53**

### Why Computers Use Binary Internally
Computers use binary internally because digital circuits can reliably distinguish two voltage states (such as high/on as `1` and low/off as `0`) even when electrical noise is present.
