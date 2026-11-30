# Histomorphometric Analysis Fiji Macro

A semi-automated Fiji/ImageJ macro for grid-based histomorphometric quantification of **osteocyte viability** (empty vs. filled lacunae) and **necrotic bone area** in histological sections. It was developed for rodent models of medication-related osteonecrosis of the jaw (MRONJ) and combines grid generation, bone–grid intersection, lacunar counting, and tile-level necrosis classification in a single run.

> This repository is the source of **Supplementary Code S1** of the article below.

## 📄 Associated publication

Shin KS, Lee HS, Park HL, Jo HK, Yu HY, Seok H. **Comparative effects of the sclerostin antibody romosozumab and antiresorptive agents on extraction socket healing and medication-related osteonecrosis of the jaw (MRONJ) in a rat model.** *Med Oral Patol Oral Cir Bucal.* 2026. doi: [10.4317/medoral.28409](https://dx.doi.org/10.4317/medoral.28409) *(Ahead of print)*

In that study, the macro was used to quantify empty lacunar density (the principal histomorphometric outcome), the proportion of empty lacunae, and grid-derived necrotic bone area in rat extraction sockets 5 weeks after tooth extraction.

## 📂 Repository contents

| File / folder | Description |
|---|---|
| `Supplementary Code S1 Histomorphometric Analysis.txt` | **Main macro (v2.3)**, *Supplementary Code S1* of the article (ImageJ macro language, IJ1). See [Version history](#-version-history). |
| `Legacy/` | Earlier three-module version (grid generation → intersection → lacunae analysis) with example data. Kept for reference only; use the main macro for new analyses. |
| `LICENSE` | MIT License. |

## 🛠 Requirements

- **Fiji** (ImageJ distribution), ImageJ **1.53 or later** — <https://fiji.sc>
- **Cell Counter** plugin (included in Fiji)
- Input for each image:
  - a histological image (e.g., H&E-stained section), spatially calibrated in µm
  - a **Bone ROI** (polygon of the total bone area, marrow spaces excluded) as the first entry in the ROI Manager
  - a **Cell Counter `.xml`** file with markers for empty and filled lacunae

## 📖 Workflow

### 1. Manual pre-processing (operator-dependent)

1. **Define the Bone ROI** – Open the image, outline the total bone area with the *Polygon* tool (exclude marrow spaces and vessels), and add it to the ROI Manager (`t`). It must be the **first** ROI.
2. **Mark lacunae** – *Plugins › Analyze › Cell Counter*. Use **Type 1 = empty lacunae** (no nuclear material) and **Type 2 = filled lacunae** (nucleus present). Mark all lacunae within the Bone ROI and export with **Save Markers** (`.xml`).
3. **Set scale** – *Analyze › Set Scale*, using the image scale bar, so that units are µm. The macro warns you if the image is uncalibrated.

### 2. Automated analysis

1. With the image open and the Bone ROI loaded, drag and drop `Supplementary Code S1 Histomorphometric Analysis.txt` onto the Fiji toolbar.
2. In the script editor, choose *Language › IJ1 Macro* and click **Run**.
3. Set the parameters in the dialog (see below) and click **OK**.
4. When prompted, select the Cell Counter `.xml` file.

If extra ROIs are already in the ROI Manager, the macro offers to keep only the first (Bone ROI) and reset the Results and Log windows before running.

## ⚙️ Parameters

| Parameter | Default (used in the article) | Description |
|---|---|---|
| Grid Tile Size (µm) | **200** | Edge length of each square tile (200 × 200 µm = 0.04 mm²). |
| Random Seed | 0 | `0` = random grid offset; any other value reproduces the same grid. The seed used is printed in the Log. |
| Empty / Filled Lacunae Type ID | 1 / 2 | Cell Counter marker types. |
| Necrosis: Min Empty Count (≥) | **7** | A tile is classified as necrotic if it contains ≥ 7 empty lacunae (≈ ≥ 175 empty lacunae/mm² at tile level). |
| Necrosis: Min Empty Ratio % (≥) | **60** | …or if empty lacunae account for ≥ 60% of all lacunae in the tile (auxiliary rule for partially occupied tiles). |
| Visualization options | blue / red outlines, point radius 5 | Colors and stroke widths for the preview overlay. |

**About the thresholds.** Necrotic bone in rodent MRONJ models is conventionally identified by about 5–10 confluent empty lacunae. The ≥ 7 criterion is the midpoint of that range and is an **operational, tile-level cut-off for the area estimate**, not a universal diagnostic definition of osteonecrosis. In the article, the between-group results were unchanged at thresholds of 5, 7 and 10 (Supplementary Table S1). Empty lacunar density and the proportion of empty lacunae do not depend on these thresholds.

## 📊 Outputs

- **Preview image** (`Analysis_Preview`): vital tiles outlined in blue, necrotic tiles in red, with empty (red) and filled (blue) lacunae as dots.
- **ROI Manager**: one ROI per analyzed bone–grid intersection, renamed with its statistics, e.g. `Grid_1 | NECROSIS | E:8 F:12 R:40%`.
- **Results table**: per-tile `Status`, `Empty`, `Filled`, `Empty %`, `Area`, plus a final **`TOTAL`** row with total empty/filled counts, overall `Empty %`, total bone `Area`, `Necrotic Area`, and `Necrotic %`.

Areas are reported in calibrated units (µm²). The indices used in the article can be derived from the `TOTAL` row:

| Index | Formula |
|---|---|
| Empty lacunae (%) | Empty / (Empty + Filled) × 100 |
| Empty lacunar density (mm⁻²) | Empty / (Area [µm²] ÷ 10⁶) |
| Necrotic bone area (mm²) | Necrotic Area [µm²] ÷ 10⁶ |
| Necrotic bone area (%) | Necrotic Area / Area × 100 |

## ⚠️ Notes and limitations

- The analysis is **semi-automated**, not observer-independent: Bone ROI delineation and the classification of each lacuna as empty or filled are operator decisions. Blinded assessment is recommended.
- The grid-derived necrotic area is an operational measure. Interpret it together with threshold-independent lacunar indices (empty lacunar density, proportion of empty lacunae).
- Thresholds were chosen for rat extraction-socket sections at the resolution used in the article. Validate them for other species, sites, or staining protocols.

## 🕑 Version history

- **v2.3** – File renamed to match *Supplementary Code S1* of the article (previously `Supplementary_Data_Histomorphometric_Analysis.txt`). Code clean-up (comments, redundant checks and variables). The original image's calibration is now restored after the run; previously, only the preview image got its scale back. Tile classification and all reported values are identical to v2.2.
- **v2.2** – Version used for the analyses in the article (fixed image scaling and marker coordinate handling).
- **Legacy** – Three separate modules (`Legacy/`), superseded by the single unified macro.

## 📝 Citation

If you use this macro, please cite the article above:

```bibtex
@article{Shin2026Romosozumab,
  author  = {Shin, Kyung Su and Lee, Hyun Sup and Park, Hae Lim and Jo, Hyeong Kyu and Yu, Hwa Young and Seok, Hyun},
  title   = {Comparative effects of the sclerostin antibody romosozumab and antiresorptive agents on extraction socket healing and medication-related osteonecrosis of the jaw ({MRONJ}) in a rat model},
  journal = {Medicina Oral, Patolog{\'i}a Oral y Cirug{\'i}a Bucal},
  year    = {2026},
  doi     = {10.4317/medoral.28409},
  note    = {Ahead of print}
}
```

## 📄 License

Released under the [MIT License](LICENSE).
