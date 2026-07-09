[Mesh]
  [samg]
    type = ConcentricCircleMeshGenerator
    num_sectors = 8
    radii = '100 105 109 129 149'
    rings = '1 2 2 2 2'
    smoothing_max_it = 3
    has_outer_square = off
    preserve_volumes = off
  []
  [tg]
    type = TransformGenerator
    input = samg
    transform = TRANSLATE
    vector_value = '0 800 0'
  []
  [rg]
    type = RevolveGenerator
    input = tg
    axis_point = '0 0 0'
    axis_direction = '1 0 0'
    nums_azimuthal_intervals = 24
  []
  [t2]
  type = TransformGenerator
  input = rg
  transform = ROTATE
  vector_value = '90 90 0'
  []
  [rename]
  type = RenameBlockGenerator
  input = t2
  old_block = '1 2 3 4 5'
  new_block = 'plasma_cell sol fw breeder shield'
  []
[]
