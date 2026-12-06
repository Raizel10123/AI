# Stylized Roblox R6 Character Pipeline

**Goal:** Create a distinctive, game-ready character whose appearance holds up in the Roblox R6 pose and animation system.

## 1. Blockout before detail

Use a permitted R6 reference rig. Confirm the head, torso, left/right arms and left/right legs match the intended game proportions. Start with a flat-color blockout and verify the front, side, back and 3/4 silhouettes. Do not sculpt details to disguise an unconvincing shape.

Ask: Is the character recognizable at normal gameplay camera distance? Do the shapes remain readable when reduced to a small screen?

## 2. High-resolution modeling and sculpting

Separate the design into practical categories:
- Primary forms: overall torso, shoulder mass, outfit width, hair height
- Secondary forms: clothing folds, armor shells, cuffs and hair clumps
- Tertiary forms: stitching, engraving, surface grain and fine scratches

Large forms should be geometry when they materially affect the silhouette. Fine surface relief can often be baked into textures. Keep symmetric structural details aligned, but introduce believable asymmetry in fabric and accessories.

## 3. Retopology and game mesh

Make a clean low-poly model following the high-poly silhouette. Preserve geometry at the jaw, hair outline, shoulder profile, cloth hems and prop tips before spending polygons on invisible surfaces. Use deformation-friendly loops only where the rig actually bends.

Avoid automatic decimation as the only cleanup method: inspect thin surfaces, reversed normals, shading, self-intersections, and geometry touching the rig.

**Triangle counts are per-project targets**, not universal Roblox limits. Set a target after measuring the model's on-screen value and the total number of characters expected simultaneously.

## 4. Rigging and attachment

Keep the required R6 body and joint structure intact. Attach sculpted garments and accessories to their intended body part, using the chosen rigging/weighting method. Test rotation and translation at each joint before export.

Suggested stress tests:
- Shoulder swing: forward, backward and overhead
- Torso rotation and leaning
- Leg stepping, wider stance and seated poses
- Fast idle-to-attack transitions
- Accessory clearance near the shoulder, chest and waist

Cloth and straps should not clip through neighboring parts in ordinary poses. Deliberately exaggerated animation may need separate corrective geometry or rigging.

## 5. UVs and baking

Create low-poly UV islands with a consistent pixel-density target. Add padding appropriate to the texture resolution and bake settings. Bake normal maps and ambient occlusion from the high-poly model onto the game mesh, using a cage where appropriate.

Check for ray misses, waviness, seam artifacts, wrong tangent-space settings, flipped shells and black islands. Test at the texture size you actually intend to ship.

## 6. Studio validation

Import into a test place and inspect:
- Overall size, orientation and pivot placement
- Correct materials and texture maps
- R6 hierarchy and expected attachments
- Animation playback, clipping and deformation
- Memory, triangle counts and performance with multiple characters
- Consistency under different Lighting conditions

**Definition of done:** The asset is not finished until it survives real Studio tests. Record remaining issues instead of describing an untested import as completed.
