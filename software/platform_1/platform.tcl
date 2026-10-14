# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct C:\XilinxProjects\TP3X4_full\software\platform_1\platform.tcl
# 
# OR launch xsct and run below command.
# source C:\XilinxProjects\TP3X4_full\software\platform_1\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {platform_1}\
-hw {C:\XilinxProjects\TP3X4_full\hw_export\design_1_wrapper_32.xsa}\
-proc {microblaze_0} -os {standalone} -fsbl-target {psu_cortexa53_0} -out {C:/XilinxProjects/TP3X4_full/software}

platform write
platform generate -domains 
platform active {platform_1}
platform clean
platform generate
platform clean
platform generate
platform clean
platform generate
platform active {platform_1}
platform active {platform_1}
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/design_1_wrapper_34.xsa}
platform clean
platform generate
platform active {platform_1}
bsp reload
bsp reload
platform generate
platform active {platform_1}
platform generate -domains 
platform active {platform_1}
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/design_1_wrapper_35.xsa}
platform clean
platform generate
platform active {platform_1}
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/design_1_wrapper_36.xsa}
platform clean
platform generate
platform active {platform_1}
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/design_1_wrapper_37.xsa}
platform clean
platform generate
platform clean
platform generate
platform clean
platform generate
platform active {platform_1}
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/design_1_wrapper_37.xsa}
platform clean
platform generate
platform active {platform_1}
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/design_1_wrapper_38.xsa}
platform clean
platform generate
platform generate
platform clean
platform generate
platform active {platform_1}
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/TP3X4_full_40.xsa}
platform clean
platform generate
platform generate
platform active {platform_1}
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/TP3X4_full_41.xsa}
platform clean
platform generate
platform active {platform_1}
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/TP3X4_full_42.xsa}
platform clean
platform generate
platform active {platform_1}
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/TP3X4_full_43.xsa}
platform clean
platform generate
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/TP3X4_full_44.xsa}
platform clean
platform generate
platform active {platform_1}
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/TP3X4_full_45.xsa}
platform clean
platform generate
platform active {platform_1}
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/TP3X4_full_44.xsa}
platform clean
platform generate
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/TP3X4_full_45.xsa}
platform clean
platform generate
platform clean
platform generate
platform active {platform_1}
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/TP3X4_full_46.xsa}
platform clean
platform generate
platform active {platform_1}
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/TP3X4_full_47.xsa}
platform clean
platform generate
platform generate
platform active {platform_1}
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/TP3X4_full_48.xsa}
platform clean
platform generate
bsp reload
catch {bsp regenerate}
bsp reload
platform generate -domains standalone_domain 
platform active {platform_1}
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/TP3X4_full_49.xsa}
bsp reload
catch {bsp regenerate}
platform clean
platform generate
platform active {platform_1}
platform config -updatehw {C:/XilinxProjects/TP3X4_full/hw_export/TP3X4_full_50.xsa}
bsp reload
catch {bsp regenerate}
platform clean
platform generate
platform clean
platform generate
