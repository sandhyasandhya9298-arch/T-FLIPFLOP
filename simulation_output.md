# T Flip-Flop Simulation Output

## Simulation Environment

- HDL: Verilog
- Simulator: Vivado Simulator
- Clock period: 10 ns
- Reset: Active High

## Test Cases

### Test Case 1: Reset

Reset is initially set to 1.

Expected:

Q = 0
Qbar = 1

### Test Case 2: T = 0

When T = 0, the flip-flop holds its previous state.

Expected:

Q(next) = Q

### Test Case 3: T = 1

When T = 1, the output toggles at every positive clock edge.

Expected:

Q(next) = ~Q

## Expected Simulation

| Time | Reset | T | Q | Qbar | Operation |
|---:|---:|---:|---:|---:|---|
| 0 ns | 1 | 0 | 0 | 1 | Reset |
| 10 ns | 0 | 0 | 0 | 1 | Hold |
| 20 ns | 0 | 0 | 0 | 1 | Hold |
| 30 ns | 0 | 1 | 1 | 0 | Toggle |
| 40 ns | 0 | 1 | 0 | 1 | Toggle |
| 50 ns | 0 | 1 | 1 | 0 | Toggle |
| 60 ns | 0 | 1 | 0 | 1 | Toggle |
| ... | ... | ... | ... | ... | ... |

The actual waveform should be generated using Vivado Simulator and saved as a screenshot in the repository.

Recommended filename:

simulation/waveform.png