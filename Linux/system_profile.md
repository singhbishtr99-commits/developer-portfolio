# System Profile

## Hardware and OS Specifications

Fill each value from your own terminal output (`lscpu`, `free -h`, `lsblk`, `uname -a`, `cat /etc/os-release`).

| Component | Specification |
|-----------|---------------|
| CPU Model Name | <from `lscpu`, "Model name"> |
| CPU Cores | <from `lscpu`, "CPU(s)"> |
| Total RAM | <from `free -h`, Mem total> |
| Available RAM | <from `free -h`, Mem available> |
| Primary Storage Size | <from `lsblk`, e.g. 512G> |
| Storage Type | <SSD or HDD; `lsblk -d -o name,rota` shows 0 = SSD, 1 = HDD> |
| Operating System | <from `/etc/os-release`, e.g. Ubuntu 22.04 LTS> |
| Kernel Version | <from `uname -r`> |

## Binary Number Representation

### Decimal 75 to Binary (repeated division by 2)

| Step | Division | Quotient | Remainder |
|------|----------|----------|-----------|
| 1 | 75 ÷ 2 | 37 | 1 |
| 2 | 37 ÷ 2 | 18 | 1 |
| 3 | 18 ÷ 2 | 9 | 0 |
| 4 | 9 ÷ 2 | 4 | 1 |
| 5 | 4 ÷ 2 | 2 | 0 |
| 6 | 2 ÷ 2 | 1 | 0 |
| 7 | 1 ÷ 2 | 0 | 1 |

Reading the remainders from bottom to top: **75 (decimal) = 1001011 (binary)**.

Check: 64 + 8 + 2 + 1 = 75.

### Binary 110101 to Decimal (positional weights)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|-----|---|---|---|---|---|---|
| Weight | 2⁵ = 32 | 2⁴ = 16 | 2³ = 8 | 2² = 4 | 2¹ = 2 | 2⁰ = 1 |
| Value | 32 | 16 | 0 | 4 | 0 | 1 |

Sum: 32 + 16 + 0 + 4 + 0 + 1 = **53**. So **110101 (binary) = 53 (decimal)**.

### Why Binary?

Computers use binary because their electronic circuits have two reliable states (on/off, high/low voltage), which makes hardware simple, fast and resistant to noise.
