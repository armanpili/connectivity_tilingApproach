
# OMNISCAPE

using Omniscape, Rasters, Plots, Distributed
 

resistance_r, wkt, transform = Omniscape.read_raster("input/107_a_1000_99/landscape/107_a_1000_99_resistance.tif", Float64)


config = Dict{String, String}(
    "calc_normalized_current" => "true",
    "calc_flow_potential"     => "true",
    "radius"                  => "47",
    "source_from_resistance"  => "false",
    "source_file" => "input/107_a_1000_99/landscape/107_a_1000_99_source.tif",
    "block_size"              => "1",
    "project_name"            => "output/107_a",
    "reclassify_resistance"   => "false"
)


currmap, flow_pot, norm_current = run_omniscape(config,
                                                resistance_r,
                                                wkt = wkt,
                                                geotransform = transform,
                                                write_outputs = true)