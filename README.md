Histomorphometric Analysis Fiji Macro
An automated Fiji/ImageJ macro for standardized histomorphometric analysis of osteocyte viability and bone necrosis. This script streamlines the workflow of grid generation, intersection analysis, and quantification, enhancing reproducibility and efficiency in MRONJ (Medication-Related Osteonecrosis of the Jaw) research.

This macro was developed for the study:

"Preventive effect of the sclerostin antibody to the development of the medication-related osteonecrosis of jaw (MRONJ) in a rat tooth extraction model" Submitted to International Journal of Oral Science (IJOS)

🚀 Key Features
Automated Grid Sampling: Generates a systematic random grid (customizable tile size) over the bone area to ensure unbiased sampling.

Reproducibility: Supports a Random Seed setting, allowing users to replicate the exact same grid positions across different sessions.

Intersection Analysis: Automatically identifies bone regions within grid tiles and excludes non-bone areas (marrow, vessels).

Osteocyte Quantification: Counts 'Empty' vs. 'Filled' lacunae based on user-provided Cell Counter data.

Necrosis Classification: Classifies each grid tile as "Vital" or "Necrosis" based on customizable thresholds (e.g., empty lacunae count or ratio).

Visual Output: Generates a color-coded preview image outlining vital (blue) and necrotic (red) areas, with overlay of lacunae points.

Detailed Statistics: Produces a results table with per-tile data and a Total Summary (Necrotic Area %) for the entire ROI.

🛠 Prerequisites
Fiji (ImageJ): Download and install from fiji.sc.

Requires ImageJ version 1.53 or later.

Input Data:

A histological image (e.g., H&E stained section).

Bone ROI: A manually drawn polygon selection of the total bone area added to the ROI Manager.

Cell Counter XML: An .xml file containing marker coordinates for empty and filled lacunae (exported from the Cell Counter plugin).

📖 Usage Instructions
1. Manual Pre-processing
Before running the macro, prepare your image:

Define Bone ROI: Open the image, use the Polygon Tool to outline the bone area (excluding marrow/vessels), and add it to the ROI Manager (Press t).

Note: This must be the first ROI in the list.

Mark Lacunae: Use Plugins > Analyze > Cell Counter.

Type 1: Empty Lacunae

Type 2: Filled Lacunae

Mark all lacunae and click Save Markers to export the .xml file.

Set Scale: Ensure the image is spatially calibrated (Analyze > Set Scale) in micrometers (µm).

2. Running the Macro
Open Fiji.

Drag and drop the Supplementary_Software_1_Unified_Analysis.ijm file into the Fiji toolbar to open the script editor.

Click Run.

3. Parameter Configuration
A dialog box will appear. Adjust settings as needed:

Grid Tile Size: Size of each sampling square (default: 200 µm).

Random Seed: Set to 0 for random generation, or enter a specific number to reproduce a previous analysis.

Thresholds: Define criteria for necrosis (e.g., Empty Count ≥ 7 OR Ratio ≥ 60%).

Visualization: Customize colors and stroke widths for the result overlay.

4. Select Data
When prompted, select the .xml file created in step 1.

📊 Outputs
Upon completion, the macro generates:

Preview Image:

Vital Bone: Outlined in Blue (default).

Necrotic Bone: Outlined in Red (default).

Dots: Empty (Red) and Filled (Blue) lacunae overlaid on the image.

Results Table:

Quantitative data for each grid tile (Count, Ratio, Area).

TOTAL SUMMARY row at the bottom (Total Area, Necrotic Area, Necrotic %).

ROI Manager:

List of all analyzed grid tiles.

Names are updated with stats: e.g., Grid_1 | NECROSIS | E:8 F:12 R:40%.

📝 Citation
/// to be continued..

📄 License
This project is licensed under the MIT License - see the LICENSE file for details.
