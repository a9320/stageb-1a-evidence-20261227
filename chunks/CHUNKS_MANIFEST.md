# CHUNKS_MANIFEST · givegpt.rar · base64 分块（12 块）

**目标文件**：`givegpt.rar`，68477 字节，SHA-256 `49e4ab657198d97f1919d666969e0d72cd5c213032aa8d40cf64510854c9fc0e`。
**拼法**：按 part01 → part12 顺序，把每个 `chunks/partNN.txt` 的全部文本原样（无换行、无空白）依次拼接，
得到 91304 个字符的 base64 串；`base64.b64decode(...)` 后应为 68477 字节且 sha256 一致。
每块长度是 4 的倍数，可单独解码。

| 块 | 字符数 | 文本 sha256 | 解码字节数 | 解码后 sha256 |
|---|---|---|---|---|
| `part01.txt` | 8000 | `72ea8ac6d5093abb2d14155c5e11b71c9ef8cc5203ca6a1bd327acd0e2cd5f7c` | 6000 | `47cb1099cd595d0b1893dc65efc46ecd4aacc4628577b24de9dc4670304c9979` |
| `part02.txt` | 8000 | `c5de2ba18bddac9c819420df0e03c7b8890033b4bb2ed722d4837026dce705b8` | 6000 | `6bb01fa5fb8644b402a5c244424befac1506eb628c7e2837959c24fde2bd0a11` |
| `part03.txt` | 8000 | `0c84838b278eb027f65e57654d59a9cd7de70158df55b2f4e00b92953126cb30` | 6000 | `3035f12a5ec18a04b801f9e703aee5f33c42efde00ea1fc45d6fa1003d8e864e` |
| `part04.txt` | 8000 | `f8324ee83f843578b12eceddd38c185ee618993b56b4d0a9352ec55175eca190` | 6000 | `15a825c4edb59958354034b62e02cf4d4fa4a9645a5edd808a3eb85b1906bc09` |
| `part05.txt` | 8000 | `456907037b54eaa797e4b17152541f7503af2854440f5d4ff58b808b5dc46a21` | 6000 | `1860805dd03126b0097a29513d8cdff22e634771670b523ffc6eb0e12568f5af` |
| `part06.txt` | 8000 | `0231db892bd621d52efe0539b0127d9bbbf6f6d2d901d0bcc52f233536875177` | 6000 | `f98224da2171c8fdd98a6c356eda6c8093e5ef58db4230e3351a275190622bb0` |
| `part07.txt` | 8000 | `b1aa2c72e39c1de6e7d1019667a6a2cd98e31182f3cf816ec5af8a6f95f4c7e9` | 6000 | `e21c9478e7833f5423a7fd77bf61cf271a5258f76bea9d0fed01d97bb516ff7f` |
| `part08.txt` | 8000 | `0fecba76060d5b0b40a8e1abd9fea5447d01d6b0b0cc6063bee0b3f90d2fa6c0` | 6000 | `31bd2cb506583a6f16c8dce2e8d44713aec0722cb25bf0cbd75ab76e00d00e79` |
| `part09.txt` | 8000 | `caa04131c0482fa21a3dd96f28e425ef263dce506c4c2310d2c56f9e33c27915` | 6000 | `af71fabb2ce54530ee75a90fa2926e462b8686f5f8b2523774e92a8deea15473` |
| `part10.txt` | 8000 | `8020e01d4c677a7cb31333b5e514ac35456aca9dfe45fab50355a339d3c6691c` | 6000 | `08b2204b58e3bc25ef14a8ac8ebbc8360e7a349e9c82ebb0e2b6e069e9ff9355` |
| `part11.txt` | 8000 | `2a8e8b24156894a3b8c3a8b9443cf00a5eb21c73a7beaedca94402303e9d49f4` | 6000 | `056547d6b1a2462be9f10f14b14724fb830a5497982b70a5b76623d0f024d50f` |
| `part12.txt` | 3304 | `4dc0aef9509577f0c9c3cf501f091f7f2c5dc0045263dbee653f40fba04a0a3e` | 2477 | `68d8cb8d60a3bfcea5533ce859ab01ddde4d680f3bd7433ad3221478364f3642` |

## 机器可读清单（JSON；顺序即拼接顺序）

```json
[{"part": "part01.txt", "chars": 8000, "text_sha256": "72ea8ac6d5093abb2d14155c5e11b71c9ef8cc5203ca6a1bd327acd0e2cd5f7c", "decoded_bytes": 6000, "decoded_sha256": "47cb1099cd595d0b1893dc65efc46ecd4aacc4628577b24de9dc4670304c9979"}, {"part": "part02.txt", "chars": 8000, "text_sha256": "c5de2ba18bddac9c819420df0e03c7b8890033b4bb2ed722d4837026dce705b8", "decoded_bytes": 6000, "decoded_sha256": "6bb01fa5fb8644b402a5c244424befac1506eb628c7e2837959c24fde2bd0a11"}, {"part": "part03.txt", "chars": 8000, "text_sha256": "0c84838b278eb027f65e57654d59a9cd7de70158df55b2f4e00b92953126cb30", "decoded_bytes": 6000, "decoded_sha256": "3035f12a5ec18a04b801f9e703aee5f33c42efde00ea1fc45d6fa1003d8e864e"}, {"part": "part04.txt", "chars": 8000, "text_sha256": "f8324ee83f843578b12eceddd38c185ee618993b56b4d0a9352ec55175eca190", "decoded_bytes": 6000, "decoded_sha256": "15a825c4edb59958354034b62e02cf4d4fa4a9645a5edd808a3eb85b1906bc09"}, {"part": "part05.txt", "chars": 8000, "text_sha256": "456907037b54eaa797e4b17152541f7503af2854440f5d4ff58b808b5dc46a21", "decoded_bytes": 6000, "decoded_sha256": "1860805dd03126b0097a29513d8cdff22e634771670b523ffc6eb0e12568f5af"}, {"part": "part06.txt", "chars": 8000, "text_sha256": "0231db892bd621d52efe0539b0127d9bbbf6f6d2d901d0bcc52f233536875177", "decoded_bytes": 6000, "decoded_sha256": "f98224da2171c8fdd98a6c356eda6c8093e5ef58db4230e3351a275190622bb0"}, {"part": "part07.txt", "chars": 8000, "text_sha256": "b1aa2c72e39c1de6e7d1019667a6a2cd98e31182f3cf816ec5af8a6f95f4c7e9", "decoded_bytes": 6000, "decoded_sha256": "e21c9478e7833f5423a7fd77bf61cf271a5258f76bea9d0fed01d97bb516ff7f"}, {"part": "part08.txt", "chars": 8000, "text_sha256": "0fecba76060d5b0b40a8e1abd9fea5447d01d6b0b0cc6063bee0b3f90d2fa6c0", "decoded_bytes": 6000, "decoded_sha256": "31bd2cb506583a6f16c8dce2e8d44713aec0722cb25bf0cbd75ab76e00d00e79"}, {"part": "part09.txt", "chars": 8000, "text_sha256": "caa04131c0482fa21a3dd96f28e425ef263dce506c4c2310d2c56f9e33c27915", "decoded_bytes": 6000, "decoded_sha256": "af71fabb2ce54530ee75a90fa2926e462b8686f5f8b2523774e92a8deea15473"}, {"part": "part10.txt", "chars": 8000, "text_sha256": "8020e01d4c677a7cb31333b5e514ac35456aca9dfe45fab50355a339d3c6691c", "decoded_bytes": 6000, "decoded_sha256": "08b2204b58e3bc25ef14a8ac8ebbc8360e7a349e9c82ebb0e2b6e069e9ff9355"}, {"part": "part11.txt", "chars": 8000, "text_sha256": "2a8e8b24156894a3b8c3a8b9443cf00a5eb21c73a7beaedca94402303e9d49f4", "decoded_bytes": 6000, "decoded_sha256": "056547d6b1a2462be9f10f14b14724fb830a5497982b70a5b76623d0f024d50f"}, {"part": "part12.txt", "chars": 3304, "text_sha256": "4dc0aef9509577f0c9c3cf501f091f7f2c5dc0045263dbee653f40fba04a0a3e", "decoded_bytes": 2477, "decoded_sha256": "68d8cb8d60a3bfcea5533ce859ab01ddde4d680f3bd7433ad3221478364f3642"}]
```

