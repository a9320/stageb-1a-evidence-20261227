# PACKAGE_MANIFEST · 给GPT · 阶段B 1a 原始证据包 + hash 修复设计 · 2026-12-27


除本清单外共 36 个文件；每行 = 包内相对路径、SHA-256、字节数。


| 文件 | SHA-256 | 字节数 |
|---|---|---|
| `00-说明与提问.md` | `7bfd94b3ff6fd77e6b061ceb89bdc075ae89c56683b306d343a389bcd8f8cbb4` | 5918 |
| `01-外部Docker试跑-阶段B-1a前置准备报告-20261227.md` | `49a972a898ef5474eaa131fdb1d981a9796df53fa1e9f1c5604c584e4a01c875` | 10768 |
| `02-外部Docker试跑-阶段B-1a复核口径与开放阻断项-20261227.md` | `88e729c3fcd71c5569cac0981660b6254d4a1a6d44028b1f9997eea1ca51e270` | 4618 |
| `03-外部Docker试跑-阶段B-restore-guard-hash修复设计-草案-20261227.md` | `2ef6a61de0cb86d51d41bde7543fca52ce20606c0f912c6e83f59ddea10df9f0` | 6636 |
| `evidence/00_docker_state_before.txt` | `4fd86e96c95039ec2a2ad8276ad96b73ae36129c6ba12c7700c6a1aa13c62832` | 1455 |
| `evidence/00_state_before.txt` | `08d81b01276c2e1e6b0d5db31bbf0466e2a59982c31094ea8a0a401b4e9f1107` | 494 |
| `evidence/01_settings-store.before.json` | `1650491adb4cf31726e115a72075f09181fa7106b9d0488f330452a10d73dc17` | 276 |
| `evidence/02_file_identity_baseline.json` | `1ef062de9ed97132934564f8bd8a50696b2df05dd8ba7cf13a64648105b775aa` | 14792 |
| `evidence/02b_file_identity_after.json` | `3f34d9783cbcbaf5e7f8edd07afe8ff536f3e5281f7b6a0c33870a27ea92d3d0` | 14794 |
| `evidence/03_e6_disable_attempt.txt` | `d29292c12ef71fc616950a657d63bc953c39de4b69e6b30b6803b0b87983e9ad` | 1149 |
| `evidence/04_e6_verify.txt` | `63bd2061f9e028ebd1a2b9cebcd1156c54081a8f028212fe1a093130556b7db4` | 1941 |
| `evidence/04_state_after_e6.txt` | `0e0ded6dad14ff50dddf8959cf344c992e7df5a10e13a1404d596efe036603c1` | 491 |
| `evidence/05_cleanup_dryrun.txt` | `cb8e7801412dcb3b600673c9040f8f1e7cd20427495fe9eb108de368dd3851f8` | 902 |
| `evidence/06_guard_fault_during.txt` | `d8400ff399f156bf3d99e4fb8284b7aa8b9d42b5b68df766f41732d6a63f76ed` | 290 |
| `evidence/07_firewall_rules_now.json` | `c935d968f240eb3d6bfb108a5407be90b6182d57788e20150ffd37c1add5ca94` | 156893 |
| `evidence/08_final_state.txt` | `6078e4051eeb998519683fd8ea4b098bc7f4c68c894462915f5e996a28d2bde5` | 1613 |
| `evidence/08_firewall_final.json` | `2c6a0b5d9e06831adc6c24ac81715a9ca26220e9a5696860d7863532b57a5388` | 632 |
| `evidence/09_firewall_events_1a.json` | `6dfec60c6168c9b429df23eea10e62687ca2aea591b8c37f2f6e67a08757f2ca` | 1268 |
| `evidence/firewall_profiles.json` | `ce760aba1054b71898b289a771fd36ba0ef591e8a8eb209b5aefbbb08ea43abc` | 432 |
| `evidence/firewall_rules_snapshot.json` | `c935d968f240eb3d6bfb108a5407be90b6182d57788e20150ffd37c1add5ca94` | 156893 |
| `evidence/guard_fault_setup.json` | `dc46aed3af4295740d8bb7c56c20e451d4e50759511a78f9e0a12d8531c85a25` | 678 |
| `evidence/guard_fault_setup_log.txt` | `a49eeb0844a42f75cdc0b9591f963c86d73e717744ef248645706442b65ac921` | 972 |
| `evidence/guard_task.xml` | `a6cc8bc2c17848b05025fe94c5992eaca7e7c921c6affb4f2a4210dfa1759a87` | 1409 |
| `evidence/MANIFEST.sha256` | `7cc4241388a5dbeba3458b2daf4b38fb765aab22b2d8bae940f22a184c1891d3` | 2951 |
| `evidence/process_inventory.json` | `718b70c11958c2603818563957a62ff9c2f51d69360c060a64613f8905ec99b9` | 6185 |
| `evidence/restore_guard.log` | `a8f3f279ea258c033ad907d460053d993cc04476e47a12d88e45997d0d6d89b9` | 652 |
| `evidence/restore_guard_result.json` | `da1e33a752c1234598f907c215499e7ae369acb22a996c09e45de46ff5293066` | 922 |
| `evidence/scripts/guard_fault_injection_setup.ps1` | `ca1aba285bd45ffd89dc1c93f23440bff105ffc4ce776bba8f7a2b67908ad85b` | 4051 |
| `evidence/scripts/launch_system_probe_elevated.ps1` | `42fd1763c580f31b2fa89110508a32377f3624a264bd7d5d34c226cca536e9f4` | 456 |
| `evidence/scripts/restore_guard.ps1` | `88d79276544489db82be2d7ea0b4e6097d889d02ecd386e75b841126b56fdc07` | 3826 |
| `evidence/scripts/run_elevated_guard_setup.ps1` | `4512ea704aa8d8b7cd196b85264a229f7f190b664cffab3ad47fc4f73c3320b2` | 458 |
| `evidence/scripts/run_elevated_system_probe.ps1` | `bc3a2532a3af5fab69f5a9a9ab92d4bbe6c2334abdb20a75b86a76ed65e53dc7` | 2359 |
| `evidence/scripts/snapshot.ps1` | `11e64842f99f94d9e24b54615bfeb547669c03df24f22efd5868bf3aaa6266ba` | 1568 |
| `evidence/scripts/system_firewall_probe.ps1` | `0a05c6817a93d22f76caba5759fa6db052f46e8c7b6b7306440a578709f903b3` | 1214 |
| `evidence/system_probe_elevated_hash.txt` | `866fe5b26e3424b9213c5c6fd910e52441a3e3e497cf0b5658e8985dfce5732d` | 134 |
| `evidence/system_probe_output.txt` | `a051a8c716bd4eec9ff247d05189f588fdc88b71720c2ea9eca68616f747dec7` | 674 |
