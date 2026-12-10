# Evidence for difficult claims

Match evidence to the claimed behavior and supported conditions. Separate reproducible evidence from runtime enforcement; a recorded input version does not imply repeated hashing.

| Claim | Useful evidence when relevant |
| --- | --- |
| UI behavior | Actual action and resulting state; screenshot/video supports but does not replace the state assertion. |
| API/CLI | Actual request or command and outcome; persisted readback only when persistence is promised. |
| Geometry/simulation | Reproducible input, quantitative invariants, independent result evaluation when consequential. |
| Algorithm/model | Deterministic fixture or controlled seed, meaningful property and tolerance. |
| Concurrency/lifecycle | Relevant transitions or reproduction; formal reasoning/fault injection if warranted. |
| Performance | Comparable workload, hardware and method; repeated measurements when variability matters. |

Record the version, relevant inputs, observed result and limits needed to reproduce the claim. Reuse existing evidence. Stop when sufficient.

If no reliable project-local verification surface exists and the need recurs, propose a small executable verification tool with the actual entrypoint, inputs, observable result and cleanup of owned resources. Do not create a parallel harness for an ordinary task.
