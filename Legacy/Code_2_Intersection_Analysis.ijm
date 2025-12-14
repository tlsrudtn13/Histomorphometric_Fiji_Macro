/*
 * Macro Name: Intersection Analysis (Bone x Grid)
 * Description: 
 * This macro identifies the intersection between a defined 'Bone ROI' and 
 * multiple 'Grid/Tile ROIs'. It automatically generates new ROIs representing 
 * the specific bone areas within each grid tile for subsequent counting.
 *
 * Logic:
 * 1. Detects the 'Bone ROI' by name (keyword: "bone").
 * 2. Identifies 'Grid ROIs' (keyword: "grid" or "tile").
 * 3. Creates intersection ROIs (Bone AND Grid) and adds them to the ROI Manager.
 *
 * Requirements:
 * - ROI Manager must contain at least 2 ROIs (1 Bone + 1 or more Grids).
 */

// ============================================================
// 1. Precondition Check
// ============================================================
if (nImages() == 0) {
    exit("Error: No image is open. Please open an image and load ROIs first.");
}

// Ensure the ROI Manager is open and populated
selectImage(getImageID());
run("ROI Manager...");
roiCount = roiManager("Count");

if (roiCount < 2) {
    exit("Error: At least 2 ROIs are required (1 Bone ROI and 1+ Grid ROIs).");
}

// ============================================================
// 2. Identify Bone and Grid ROIs
// ============================================================

// 2-1. Find Bone ROI (searches for "bone" in the name)
boneIdx = findIndexByKeyword("bone");

if (boneIdx < 0) {
    // Fallback: If no ROI is named "bone", assume the first ROI (index 0) is the Bone ROI
    boneIdx = 0;
    boneName = getRoiNameByIndex(boneIdx);
    print("Info: Keyword 'bone' not found. Using the first ROI (Index 0) as Bone ROI: " + boneName);
}

// 2-2. Identify Grid Indices (all other ROIs or those named "grid"/"tile")
ensureArea(boneIdx); // Convert line selection to area if necessary
gridIndices = getGridIndices(boneIdx);

if (gridIndices.length == 0) {
    exit("Error: No Grid/Tile ROIs detected.");
}

// ============================================================
// 3. Generate Intersections (Main Loop)
// ============================================================
print("\\Clear"); // Clear Log window
print("--------------------------------------------------");
print("Generating Intersections...");
print("Bone ROI: " + getRoiNameByIndex(boneIdx));
print("--------------------------------------------------");

createdCount = 0;

// Loop through all detected grid ROIs
for (k = 0; k < gridIndices.length; k++) {
    gIdx = gridIndices[k];
    ensureArea(gIdx);

    // Retrieve Grid Name
    gridName = getRoiNameByIndex(gIdx);
    if (gridName == "") gridName = "ROI_" + gIdx;

    // Operation: Bone ROI AND Grid ROI
    roiManager("Select", newArray(boneIdx, gIdx));
    roiManager("AND"); // Creates intersection selection on image

    // Check if an intersection exists
    if (selectionType() != -1) {
        // Add the intersection to ROI Manager
        roiManager("Add");
        
        // Rename the newly added ROI (Last index)
        newIdx = roiManager("Count") - 1;
        newRoiName = "INT_" + gridName; // Prefix "INT_" for Intersection
        
        roiManager("Select", newIdx);
        roiManager("Rename", newRoiName);

        createdCount++;
    } else {
        // No overlap between this grid and the bone
        print("Skip: No intersection for " + gridName);
    }
}

// Clear selection on the image
run("Select None");

// ============================================================
// 4. Final Report
// ============================================================
if (createdCount == 0) {
    print("Result: No intersections were generated.");
} else {
    print("Success: " + createdCount + " intersection ROIs have been added to the ROI Manager.");
}
print("--------------------------------------------------");


// ============================================================
// 5. Helper Functions
// ============================================================

// Check if the current selection is a line type (requires conversion to area)
function isLineSelection() {
    // ImageJ Selection Types: 
    // 0=Rect, 1=Oval, 2=Polygon, 3=Freehand, 4=Traced, 
    // 5=StraightLine, 6=PolyLine, 7=FreehandLine, 8=Angle, 9=Point
    t = selectionType();
    return (t >= 5 && t <= 7);
}

// Ensure the ROI is an Area selection (convert if it's a line)
function ensureArea(idx) {
    roiManager("Select", idx);
    if (isLineSelection()) {
        run("Line to Area");
    }
}

// Robustly retrieve ROI name by index
function getRoiNameByIndex(idx) {
    roiManager("Select", idx);
    return getInfo("selection.name"); // Compatible with older ImageJ versions
}

// Find the first ROI index containing a specific keyword (case-insensitive)
function findIndexByKeyword(key) {
    keyLower = toLowerCase(key);
    n = roiManager("Count");
    for (i = 0; i < n; i++) {
        nm = getRoiNameByIndex(i);
        if (indexOf(toLowerCase(nm), keyLower) >= 0) {
            return i;
        }
    }
    return -1; // Not found
}

// Collect indices of Grid ROIs (excluding the Bone ROI)
function getGridIndices(boneIdx) {
    n = roiManager("Count");
    list = newArray();
    
    // Strategy 1: Search for keywords "grid" or "tile"
    for (i = 0; i < n; i++) {
        if (i == boneIdx) continue;
        
        nameLower = toLowerCase(getRoiNameByIndex(i));
        if (indexOf(nameLower, "grid") >= 0 || indexOf(nameLower, "tile") >= 0) {
            list = Array.concat(list, i);
        }
    }
    
    // Strategy 2: If no explicit keywords found, assume ALL other ROIs are grids
    if (list.length == 0) {
        for (i = 0; i < n; i++) {
            if (i != boneIdx) {
                list = Array.concat(list, i);
            }
        }
    }
    
    return list;
}