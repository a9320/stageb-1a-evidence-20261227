# CHUNKS_MANIFEST · givegpt.rar · base64 分块（12 块）

**目标文件**：`givegpt.rar`，68451 字节，SHA-256 `a74879e5f917c5d31864608394398d396d8a23e0d48a81cf4ebab5d764748111`。
**拼法**：按 part01 → part12 顺序，把每个 `chunks/partNN.txt` 的全部文本原样（无换行、无空白）依次拼接，
得到 91268 个字符的 base64 串；`base64.b64decode(...)` 后应为 68451 字节且 sha256 一致。
每块长度是 4 的倍数，可单独解码。

| 块 | 字符数 | 文本 sha256 | 解码字节数 | 解码后 sha256 |
|---|---|---|---|---|
| `part01.txt` | 8000 | `b8ff821055ff2d034f1a9b06b9cbba1c15b92a524cb7565b3721ea24c831225c` | 6000 | `2b7e7be1ccd7826202bd6c0df16a3ca2b72a3bf6b4724adde68e00eceb206695` |
| `part02.txt` | 8000 | `304d83c2392b85e19355acda33e8c1cf43139da5d34a09524a499c38d87b4ac6` | 6000 | `66f15c63c1fa0d5be563f401533b679940d211a10d26c8bfd8565f03ab14ae4c` |
| `part03.txt` | 8000 | `ecc80695ac2410ed1a5820c551a0e160b62754fc5f695247768e98fbaadaf4ea` | 6000 | `310271c43feb3a9e312a4853ebb8825eac71b5ab33b1e31461eef9030c1f2ba2` |
| `part04.txt` | 8000 | `a8104694dc9efea9797f494ee34229b5604ecb2a423c8b2549cb53ae50b3aed3` | 6000 | `6c96d89aedd8e168e73f6405f15faea528a1f742afa4959b29d2cbb300efe465` |
| `part05.txt` | 8000 | `c2d661a2e2c479b079a9e038da25bd0a1eb7b4a1dc2be2e547e8dcee1fb45849` | 6000 | `6e5abb2cf5737d571170ae30ab4a67c07ff6267b566d711f18b64fd99a54d8fc` |
| `part06.txt` | 8000 | `b6d7a0fcefff3fbffee3673e1d6abdd00f81cd3ef2a8b4626c7f4f5a79a5e61d` | 6000 | `2cecf797a1f6b198bf3e95956785c666868145cdb21dd1f62cc3d2eaece75878` |
| `part07.txt` | 8000 | `08f35a2222804324f8f328e4884b5defc2c2679bef7f91a3948b2c1a75b19e68` | 6000 | `f27dd3276b648e03d902415fcd5728fd4e7766630a3741eebfa28bd99f4ed509` |
| `part08.txt` | 8000 | `6e4083ede76d73f712517555716265f17a5efc6ad7819ee50e7f6776cb3944ef` | 6000 | `6ddc0f75336abbdb3b89083a8a7a783c831615910a9ad311a8947b40b07f0c29` |
| `part09.txt` | 8000 | `7b757fff4c5f4e9a1486d03355aa879b1cd59b031d69a840003ca299fdf6b21d` | 6000 | `51a74d2dd3de8138712a032f654154e4b5fcf2f97f810749b4940249e4367cce` |
| `part10.txt` | 8000 | `1a7961348074bdff0fc94d48378965fbf2363f81941ae6404d338fcc11ed95b0` | 6000 | `cdc72c60594f3d17e7846dde183e84af4f37d77d93f18533a41e328ed25482b4` |
| `part11.txt` | 8000 | `d0181106c4c25a0d87df3a063ca328da19ed11b85e2ef95e0ddf5fa0f4c669bf` | 6000 | `42def72356e6a95671f8292c97ef52a00e599e7c10ba719ba41918a8c90746c7` |
| `part12.txt` | 3268 | `ab8f0fc704793014ad2a2134a23f3632808a41901a5156d206fe2cf50adfb9b3` | 2451 | `4e5915603bc5e594d6f8e54748a4efcd6ae1a1ea44467cce61a68f1c161dbb84` |

## 机器可读清单（JSON；顺序即拼接顺序）

```json
[{"part": "part01.txt", "chars": 8000, "text_sha256": "b8ff821055ff2d034f1a9b06b9cbba1c15b92a524cb7565b3721ea24c831225c", "decoded_bytes": 6000, "decoded_sha256": "2b7e7be1ccd7826202bd6c0df16a3ca2b72a3bf6b4724adde68e00eceb206695"}, {"part": "part02.txt", "chars": 8000, "text_sha256": "304d83c2392b85e19355acda33e8c1cf43139da5d34a09524a499c38d87b4ac6", "decoded_bytes": 6000, "decoded_sha256": "66f15c63c1fa0d5be563f401533b679940d211a10d26c8bfd8565f03ab14ae4c"}, {"part": "part03.txt", "chars": 8000, "text_sha256": "ecc80695ac2410ed1a5820c551a0e160b62754fc5f695247768e98fbaadaf4ea", "decoded_bytes": 6000, "decoded_sha256": "310271c43feb3a9e312a4853ebb8825eac71b5ab33b1e31461eef9030c1f2ba2"}, {"part": "part04.txt", "chars": 8000, "text_sha256": "a8104694dc9efea9797f494ee34229b5604ecb2a423c8b2549cb53ae50b3aed3", "decoded_bytes": 6000, "decoded_sha256": "6c96d89aedd8e168e73f6405f15faea528a1f742afa4959b29d2cbb300efe465"}, {"part": "part05.txt", "chars": 8000, "text_sha256": "c2d661a2e2c479b079a9e038da25bd0a1eb7b4a1dc2be2e547e8dcee1fb45849", "decoded_bytes": 6000, "decoded_sha256": "6e5abb2cf5737d571170ae30ab4a67c07ff6267b566d711f18b64fd99a54d8fc"}, {"part": "part06.txt", "chars": 8000, "text_sha256": "b6d7a0fcefff3fbffee3673e1d6abdd00f81cd3ef2a8b4626c7f4f5a79a5e61d", "decoded_bytes": 6000, "decoded_sha256": "2cecf797a1f6b198bf3e95956785c666868145cdb21dd1f62cc3d2eaece75878"}, {"part": "part07.txt", "chars": 8000, "text_sha256": "08f35a2222804324f8f328e4884b5defc2c2679bef7f91a3948b2c1a75b19e68", "decoded_bytes": 6000, "decoded_sha256": "f27dd3276b648e03d902415fcd5728fd4e7766630a3741eebfa28bd99f4ed509"}, {"part": "part08.txt", "chars": 8000, "text_sha256": "6e4083ede76d73f712517555716265f17a5efc6ad7819ee50e7f6776cb3944ef", "decoded_bytes": 6000, "decoded_sha256": "6ddc0f75336abbdb3b89083a8a7a783c831615910a9ad311a8947b40b07f0c29"}, {"part": "part09.txt", "chars": 8000, "text_sha256": "7b757fff4c5f4e9a1486d03355aa879b1cd59b031d69a840003ca299fdf6b21d", "decoded_bytes": 6000, "decoded_sha256": "51a74d2dd3de8138712a032f654154e4b5fcf2f97f810749b4940249e4367cce"}, {"part": "part10.txt", "chars": 8000, "text_sha256": "1a7961348074bdff0fc94d48378965fbf2363f81941ae6404d338fcc11ed95b0", "decoded_bytes": 6000, "decoded_sha256": "cdc72c60594f3d17e7846dde183e84af4f37d77d93f18533a41e328ed25482b4"}, {"part": "part11.txt", "chars": 8000, "text_sha256": "d0181106c4c25a0d87df3a063ca328da19ed11b85e2ef95e0ddf5fa0f4c669bf", "decoded_bytes": 6000, "decoded_sha256": "42def72356e6a95671f8292c97ef52a00e599e7c10ba719ba41918a8c90746c7"}, {"part": "part12.txt", "chars": 3268, "text_sha256": "ab8f0fc704793014ad2a2134a23f3632808a41901a5156d206fe2cf50adfb9b3", "decoded_bytes": 2451, "decoded_sha256": "4e5915603bc5e594d6f8e54748a4efcd6ae1a1ea44467cce61a68f1c161dbb84"}]
```

