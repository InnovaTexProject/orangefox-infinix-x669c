# OrangeFox R12.0 Device Tree & CI Builder — Infinix HOT 30i (`X669C`)

Automated GitHub Actions builder for **OrangeFox Recovery R12.0 (`fox_12.1`)** targeting **Infinix HOT 30i (`X669C` / MediaTek Helio G37 `mt6765` / `CY-X669C-H6127`)**.

## Hardware & Partition Spec
- **SoC:** MediaTek Helio G37 (`mt6765`), `arm64-v8a`
- **Boot Image:** Header v2, Page Size `2048`, `recovery-as-boot` (A/B), Partition Limit `32 MB` (`33,554,432` bytes)
- **Kernel & DTB:** Stock `4.19.191` (`CONFIG_RD_GZIP=y`)
- **Maintainer:** `InnovaTex`
- **Base Tree Credit:** `sandrou555/Device_tree-X669C` (Massatrio16) & `SebaUbuntu/twrpdtgen`
