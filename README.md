# Histomorphometric_Fiji_Macro

# Fiji Macros for Histomorphometric Analysis of Osteocyte Viability

This repository contains the custom Fiji/ImageJ macros used in the study:
**"Preventive effect of the sclerostin antibody..."** (Manuscript Title)

These scripts automate the quantification of osteocyte viability (filled vs. empty lacunae) and the classification of necrotic bone areas.

## 📂 Repository Contents

1. **`Module1_Grid_Generation.ijm`**: Generates a standardized random grid over the ROI.
2. **`Module2_Intersection_Analysis.ijm`**: Creates intersection regions between the bone ROI and the grid.
3. **`Module3_Lacunae_Analysis.ijm`**: Counts filled/empty lacunae and classifies bone vitality based on thresholds.

## 🚀 Usage Instructions

### Prerequisites
- **ImageJ/Fiji** (v1.53 or later)
- **Cell Counter Plugin** (Built-in)

### Workflow
1. **Pre-processing:**
   - Define the **Bone ROI** manually.
   - Mark lacunae using the **Cell Counter** plugin (Type 1: Empty, Type 2: Filled) and save as `.xml`.
   - Calibrate the image scale (µm).

2. **Analysis Steps:**
   - **Step 1:** Run `Module1` to create grid tiles. Save as `.zip`.
   - **Step 2:** Load Bone ROI + Grid ROI zip. Run `Module2`. Save intersection ROIs as `.zip`.
   - **Step 3:** Load Intersection ROI zip. Run `Module3`, select parameters, and load the `.xml` marker file.

## 📄 Citation


## 📝 License
This project is licensed under the MIT License - see the LICENSE file for details.
