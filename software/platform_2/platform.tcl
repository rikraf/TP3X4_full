# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct C:\XilinxProjects\TP3X4_full\software\platform_2\platform.tcl
# 
# OR launch xsct and run below command.
# source C:\XilinxProjects\TP3X4_full\software\platform_2\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {platform_2}\
-hw {C:\XilinxProjects\TP3X4_full\hw_export\design_1_wrapper_32.xsa}\
-proc {microblaze_0} -os {standalone} -fsbl-target {psu_cortexa53_0} -out {C:/XilinxProjects/TP3X4_full/software}

platform write
platform generate -domains 
platform active {platform_2}
platform generate
catch {platform remove platform_1}
platform clean
platform clean
platform generate
platform active {platform_2}
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/design_1_wrapper_33.xsa}
platform clean
platform generate
platform active {platform_2}
catch {platform remove platform_2}
