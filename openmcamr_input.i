[Mesh]
  type = FileMesh
  file = ccmesh_in.e
[]

[Adaptivity]
  marker = depth_frac
  steps = 4

  [Indicators]
    [stat_err]
      type = StatRelErrorIndicator
      score = 'heating_local'
    []
  []
  [Markers]
    [depth_frac]
      type = ErrorFractionMarker
      indicator = stat_err
      refine = 0.4
      coarsen = 0.0
    []
    [rel_error]
      type = ValueThresholdMarker
      invert = true
      coarsen = 1e-1
      refine = 5e-2
      variable = heating_local_rel_error
      third_state = DO_NOTHING
    []
    [error_combo]
      type = BooleanComboMarker
      # Only refine iff the relative error is sufficiently low AND the optical depth is
      # sufficiently large.
      refine_markers = 'depth_frac'
      # Coarsen based exclusively on relative error.
      coarsen_markers = 'rel_error'
    []
  []
[]




[Problem]
  type = OpenMCCellAverageProblem
  source_strength = 100000
  scaling = 1
  verbose = true
  

  [Tallies]
    [meshtally]
      type = MeshTally       
      normalize_by_global_tally = true
      score = heating_local
      name = heating_local
      check_tally_sum = false
      output = unrelaxed_tally_rel_error

    []
  []
[]

[Postprocessors]
  [num_elem]
    type = NumElements
    elem_filter = active
  []
  [max_rel_err]
    type = TallyRelativeError
    value_type = max
    tally_score = heating_local
  []
  [min_rel_err]
    type = TallyRelativeError
    value_type = min
    tally_score = heating_local
  []
  [avg_rel_err]
    type = TallyRelativeError
    value_type = average
    tally_score = heating_local
  []
[]

[Executioner]
  type = Steady
[]

[Outputs]
  execute_on = 'timestep_end'
  exodus = true
[]