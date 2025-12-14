/*
 * Macro Name: Grid Generation with Random Offset
 * Description: 
 * This macro generates a standardized grid of Regions of Interest (ROIs) 
 * over the entire image area. It uses a random offset to ensure unbiased 
 * systematic sampling. Tiles at the image boundaries are automatically 
 * cropped to fit the image dimensions.
 *
 * Requirements:
 * - The image must be spatially calibrated (e.g., in µm).
 */

// ============================================================
// 1. Parameters
// ============================================================
// Define the grid size in microns (µm)
tile_um = 200; 

// ============================================================
// 2. Scale Validation and Setup
// ============================================================
// Retrieve pixel size and unit from the current image
getPixelSize(unit, pw, ph, pd); 

// Verify if the unit is microns
// (In IJM, 'newArray' and 'toLowerCase' are standard functions)
allowedUnits = newArray("um", "µm", "micron", "microns", "micrometre", "micrometers");
isMicron = false;
for (k = 0; k < lengthOf(allowedUnits); k++) {
    if (toLowerCase(unit) == allowedUnits[k]) {
        isMicron = true;
    }
}

if (!isMicron) {
    // 'exit' stops the macro execution with a message
    exit("Scale Error: Current unit is '" + unit + "'. Please calibrate the image to microns (µm) using Analyze > Set Scale...");
}

pix_um = pw; // Pixel width in microns

// Apply scale settings globally to ensure consistency
run("Set Scale...", "distance=1 known=" + pix_um + " unit=" + unit + " global");

// ============================================================
// 3. Calculation of Grid Dimensions
// ============================================================
getDimensions(W, H, C, Z, T);

// Calculate tile size in pixels (ensure at least 1 pixel)
// Math.max, Math.min, floor, round, random are supported in IJM
tile_px = Math.max(1, round(tile_um / pix_um)); 

// Generate random offset (0 to tile_px - 1) for unbiased sampling
seedX = floor(random() * tile_px);
seedY = floor(random() * tile_px);

// ============================================================
// 4. Grid Generation Loop
// ============================================================
roiManager("Reset"); // Clear existing ROIs
gridCount = 0;

// Loop to cover the entire image including edges (starting from negative coordinates due to offset)
for (yy = -seedY; yy < H; yy += tile_px) {
    for (xx = -seedX; xx < W; xx += tile_px) {

        // Calculate actual coordinates handling image boundaries
        // Use Math.max to clamp negative coordinates to 0
        x = Math.max(0, xx);
        y = Math.max(0, yy);

        // Calculate crop amount if the tile starts outside the image
        cutL = 0;
        if (xx < 0) cutL = -xx;
        
        cutT = 0;
        if (yy < 0) cutT = -yy;

        // Calculate width and height clipped to image borders
        // Use Math.min to ensure ROI does not exceed image size
        w = Math.min(tile_px - cutL, W - x);
        h = Math.min(tile_px - cutT, H - y);

        // Create ROI if valid dimensions exist
        if (w > 0 && h > 0) {
            makeRectangle(x, y, w, h);
            roiManager("Add");

            // Rename ROI for identification
            gridCount++;
            lastIndex = roiManager("Count") - 1;
            roiManager("Select", lastIndex);
            roiManager("Rename", "Grid_(" + gridCount + ")");
        }
    }
}

// Clear selection to avoid accidental modification
run("Select None");

// ============================================================
// 5. Output Summary
// ============================================================
print("\\Clear"); // Clear Log window
print("--------------------------------------------------");
print("Grid Generation Completed");
print("--------------------------------------------------");
print("Total Tiles Created : " + roiManager("Count"));
print("Tile Size           : " + d2s(tile_um, 0) + " µm (" + tile_px + " px)");
print("Random Offset       : X=" + seedX + " px, Y=" + seedY + " px");
print("--------------------------------------------------");