# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: C:\XilinxProjects\TP3X4_full\software\TP3X4_service_system\_ide\scripts\tp3x4_service-release.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source C:\XilinxProjects\TP3X4_full\software\TP3X4_service_system\_ide\scripts\tp3x4_service-release.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
loadhw -hw C:/XilinxProjects/TP3X4_full/software/platform_1/export/platform_1/hw/TP3X4_full_47.xsa -regs
configparams mdm-detect-bscan-mask 2
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
rst -system
after 3000
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
dow C:/XilinxProjects/TP3X4_full/software/TP3X4_service/Release/TP3X4_service.elf
bpadd -addr &main
