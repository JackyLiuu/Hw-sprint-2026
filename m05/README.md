# M05 - Testbench for 8bit ALU 

## Expected Outcome

ADD 3+4=7          SUB 10-3=7        AND F0&3C=30     OR F0|3C=FC
XOR F0^3C=CC       NOT ~0F=F0        SHL 81<<1=02     SHR 81>>1=40
ADD 255+1=0 carry=1 zero=1
ADD 100+100=C8 overflow=1
SUB 5-5=0 zero=1
reset clears result/carry/overflow

How it works:
- `` `timescale 1ns/1ps `` — 1 ns delay unit, 1 ps precision
- `always #5 clk = ~clk;` — fake 100 MHz clock, rising edge every 10 ns
- Reset held for the first edge: flip-flops power up as X (unknown), reset forces a known 0 before testing (also verifies reset works)
- `@(posedge clk); #1;` — wait for the edge where the ALU stores its answer, +1 ns settle so the check doesn't read the stale value
- `task check(op, a, b, exp, exp_carry, exp_ovf)` — reusable check routine (task, not function, because it contains delays): set inputs, wait a tick, compare with `===` so X/Z count as failures, update pass/fail counters


## Testing 
Test cases (11): ADD 3+4=7, SUB 10−3=7, AND 0xF0&0x3C=0x30, OR 0xF0|0x3C=0xFC, XOR 0xF0^0x3C=0xCC, NOT ~0x0F=0xF0, SHL 0x81<<1=0x02, SHR 0x81>>1=0x40, ADD 255+1=0 (carry=1, zero=1), ADD 100+100=0xC8 (overflow=1), SUB 5−5=0 (zero=1).

Result: `pass=11 fail=0`

### Bug hunt
Deliberately swapped AND/OR in the ALU and re-ran:
```
FAIL op=010 a=240 b=60 got=252 carry=0 ovf=0 exp=48
FAIL op=011 a=240 b=60 got=48  carry=0 ovf=0 exp=252
pass=9 fail=2
```
Exactly the two mutated cases failed — testbench catches real bugs and localizes them. Bug reverted, back to pass=11 fail=0.

Limitations: directed tests only (no randomization), SHIFTL doesn't set carry in this design, SUB borrow & overflow untested.

