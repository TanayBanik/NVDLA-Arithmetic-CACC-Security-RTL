set proj_name "nvdla_secure_mac_cacc"
set proj_dir  "./vivado_build"

create_project $proj_name $proj_dir -part xc7a100tcsg324-1 -force

add_files -norecurse [glob ./rtl/*.sv]
add_files -fileset sim_1 -norecurse [glob ./tb/*.sv]
add_files -fileset constrs_1 -norecurse [glob ./constraints/*.xdc]

set_property top nvdla_secure_mac_cacc_top [current_fileset]
set_property top tb_nvdla_secure_mac_cacc [get_filesets sim_1]

update_compile_order -fileset sources_1
update_compile_order -fileset sim_1
puts "Project $proj_name created successfully. Run Simulation or Synthesis!"