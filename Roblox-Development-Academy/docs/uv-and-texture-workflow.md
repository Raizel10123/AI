# UV Mapping and Texture Workflow

## Two complementary strategies

**Tileable materials** fit environments: create small seamless textures for stone, plaster, cloth, metal, and wood. Reuse a small material library and matching normal and roughness maps to keep memory manageable.

**Unique UV atlases** fit characters: faces, insignia, painted musculature, clothing patterns, and other precisely placed details require UV islands that line up with the model.

## UV checklist

- Keep consistent texel density unless a hero detail warrants more space.
- Put seams at natural garment or material boundaries.
- Allow UV island padding for mipmaps.
- Use a checkerboard texture to find stretching.
- Avoid accidental island overlap and reversed orientations.
- Test the actual texture resolution intended for Roblox Studio.

## Baking from high-poly to game mesh

1. Align the high- and low-poly meshes and apply intended transforms.
2. Set up tangent-space normal and ambient-occlusion bakes.
3. Use appropriate projection distances or a bake cage.
4. Inspect silhouette edges, sharp corners, and seams for artifacts.
5. Export maps with appropriate data/color-space handling.
6. Test in Studio under bright, neutral, and dim lighting.

Normal maps supply small relief, but cannot change the actual silhouette. Roughness differentiates materials: cloth should typically be more matte than polished metal. Add worn edges and dirt where contact and use make sense rather than uniformly.

## Optimization

Reuse trim sheets and seamless textures for shared materials. Favor a small consistent library over huge unique images. Verify texture dimensions, memory use, repetition, and readability at normal camera distance.

## Exercise

Make one tileable stone texture, one fabric material, and one unique R6 torso atlas. Test each with and without normal, roughness, and subtle AO, then compare in Studio.
