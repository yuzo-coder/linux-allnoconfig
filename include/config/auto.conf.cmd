autoconfig := include/config/auto.conf

deps_config := \
	Kconfig \
	scripts/Kconfig.include \
	init/Kconfig \
	kernel/irq/Kconfig \
	kernel/time/Kconfig \
	kernel/bpf/Kconfig \
	kernel/bpf/preload/Kconfig \
	kernel/Kconfig.preempt \
	kernel/rcu/Kconfig \
	kernel/Kconfig.kexec \
	kernel/liveupdate/Kconfig \
	arch/Kconfig \
	arch/x86/Kconfig \
	arch/x86/xen/Kconfig \
	arch/x86/Kconfig.cpu \
	arch/x86/events/Kconfig \
	kernel/Kconfig.hz \
	kernel/livepatch/Kconfig \
	kernel/power/Kconfig \
	drivers/acpi/Kconfig \
	drivers/acpi/nfit/Kconfig \
	drivers/acpi/numa/Kconfig \
	drivers/acpi/apei/Kconfig \
	drivers/acpi/dptf/Kconfig \
	drivers/acpi/arm64/Kconfig \
	drivers/acpi/riscv/Kconfig \
	drivers/acpi/pmic/Kconfig \
	drivers/cpufreq/Kconfig \
	drivers/cpufreq/Kconfig.x86 \
	drivers/cpufreq/Kconfig.arm \
	drivers/cpufreq/Kconfig.powerpc \
	drivers/cpuidle/Kconfig \
	drivers/cpuidle/Kconfig.arm \
	drivers/cpuidle/Kconfig.mips \
	drivers/cpuidle/Kconfig.powerpc \
	drivers/cpuidle/Kconfig.riscv \
	drivers/idle/Kconfig \
	arch/x86/kvm/Kconfig \
	arch/x86/Kconfig.cpufeatures \
	arch/x86/Kconfig.assembler \
	kernel/gcov/Kconfig \
	scripts/gcc-plugins/Kconfig \
	kernel/module/Kconfig \
	block/Kconfig \
	block/partitions/Kconfig \
	block/Kconfig.iosched \
	kernel/Kconfig.locks \
	kernel/Kconfig.freezer \
	fs/Kconfig.binfmt \
	mm/Kconfig \
	mm/damon/Kconfig \
	drivers/Kconfig \
	drivers/base/Kconfig \
	drivers/base/firmware_loader/Kconfig \
	drivers/base/test/Kconfig \
	drivers/base/regmap/Kconfig \
	drivers/bus/Kconfig \
	drivers/bus/fsl-mc/Kconfig \
	drivers/bus/mhi/Kconfig \
	drivers/bus/mhi/host/Kconfig \
	drivers/bus/mhi/ep/Kconfig \
	drivers/cache/Kconfig \
	drivers/firmware/Kconfig \
	drivers/firmware/arm_scmi/Kconfig \
	drivers/firmware/arm_scmi/transports/Kconfig \
	drivers/firmware/arm_scmi/vendors/imx/Kconfig \
	drivers/firmware/arm_ffa/Kconfig \
	drivers/firmware/broadcom/Kconfig \
	drivers/firmware/cirrus/Kconfig \
	drivers/firmware/google/Kconfig \
	drivers/firmware/efi/Kconfig \
	drivers/firmware/imx/Kconfig \
	drivers/firmware/meson/Kconfig \
	drivers/firmware/microchip/Kconfig \
	drivers/firmware/psci/Kconfig \
	drivers/firmware/qcom/Kconfig \
	drivers/firmware/samsung/Kconfig \
	drivers/firmware/smccc/Kconfig \
	drivers/firmware/tegra/Kconfig \
	drivers/firmware/xilinx/Kconfig \
	drivers/block/Kconfig \
	drivers/block/null_blk/Kconfig \
	drivers/block/rnull/Kconfig \
	drivers/block/mtip32xx/Kconfig \
	drivers/block/zram/Kconfig \
	drivers/block/drbd/Kconfig \
	drivers/s390/block/Kconfig \
	drivers/block/rnbd/Kconfig \
	drivers/scsi/Kconfig \
	drivers/scsi/libsas/Kconfig \
	drivers/scsi/cxgbi/Kconfig \
	drivers/scsi/cxgbi/cxgb3i/Kconfig \
	drivers/scsi/cxgbi/cxgb4i/Kconfig \
	drivers/scsi/bnx2i/Kconfig \
	drivers/scsi/bnx2fc/Kconfig \
	drivers/scsi/be2iscsi/Kconfig \
	drivers/scsi/aic7xxx/Kconfig.aic7xxx \
	drivers/scsi/aic7xxx/Kconfig.aic79xx \
	drivers/scsi/aic94xx/Kconfig \
	drivers/scsi/hisi_sas/Kconfig \
	drivers/scsi/mvsas/Kconfig \
	drivers/scsi/esas2r/Kconfig \
	drivers/scsi/megaraid/Kconfig.megaraid \
	drivers/scsi/mpt3sas/Kconfig \
	drivers/scsi/mpi3mr/Kconfig \
	drivers/scsi/smartpqi/Kconfig \
	drivers/scsi/qla2xxx/Kconfig \
	drivers/scsi/qla4xxx/Kconfig \
	drivers/scsi/qedi/Kconfig \
	drivers/scsi/qedf/Kconfig \
	drivers/scsi/elx/Kconfig \
	drivers/scsi/arm/Kconfig \
	drivers/scsi/csiostor/Kconfig \
	drivers/scsi/pcmcia/Kconfig \
	drivers/scsi/device_handler/Kconfig \
	drivers/input/Kconfig \
	drivers/input/keyboard/Kconfig \
	drivers/input/mouse/Kconfig \
	drivers/input/joystick/Kconfig \
	drivers/input/joystick/iforce/Kconfig \
	drivers/input/tablet/Kconfig \
	drivers/input/touchscreen/Kconfig \
	drivers/input/misc/Kconfig \
	drivers/input/rmi4/Kconfig \
	drivers/input/serio/Kconfig \
	drivers/input/gameport/Kconfig \
	drivers/char/Kconfig \
	drivers/tty/Kconfig \
	drivers/tty/serial/Kconfig \
	drivers/tty/serial/8250/Kconfig \
	drivers/tty/hvc/Kconfig \
	drivers/tty/serdev/Kconfig \
	drivers/char/ipmi/Kconfig \
	drivers/char/hw_random/Kconfig \
	drivers/char/tpm/Kconfig \
	drivers/char/tpm/st33zp24/Kconfig \
	drivers/s390/char/Kconfig \
	drivers/char/xillybus/Kconfig \
	drivers/power/Kconfig \
	drivers/power/reset/Kconfig \
	drivers/power/sequencing/Kconfig \
	drivers/power/supply/Kconfig \
	drivers/video/Kconfig \
	drivers/auxdisplay/Kconfig \
	drivers/char/agp/Kconfig \
	drivers/gpu/vga/Kconfig \
	drivers/gpu/host1x/Kconfig \
	drivers/gpu/ipu-v3/Kconfig \
	drivers/gpu/nova-core/Kconfig \
	drivers/video/fbdev/Kconfig \
	drivers/video/fbdev/geode/Kconfig \
	drivers/video/fbdev/omap/Kconfig \
	drivers/video/fbdev/omap2/Kconfig \
	drivers/video/fbdev/omap2/omapfb/Kconfig \
	drivers/video/fbdev/omap2/omapfb/dss/Kconfig \
	drivers/video/fbdev/omap2/omapfb/displays/Kconfig \
	drivers/video/fbdev/mmp/Kconfig \
	drivers/video/fbdev/mmp/hw/Kconfig \
	drivers/video/fbdev/mmp/panel/Kconfig \
	drivers/video/fbdev/mmp/fb/Kconfig \
	drivers/video/fbdev/core/Kconfig \
	drivers/video/backlight/Kconfig \
	drivers/video/console/Kconfig \
	drivers/video/logo/Kconfig \
	drivers/gpu/trace/Kconfig \
	drivers/rtc/Kconfig \
	drivers/virt/Kconfig \
	drivers/virt/vboxguest/Kconfig \
	drivers/virt/nitro_enclaves/Kconfig \
	drivers/virt/acrn/Kconfig \
	drivers/virt/coco/Kconfig \
	drivers/virt/coco/efi_secret/Kconfig \
	drivers/virt/coco/pkvm-guest/Kconfig \
	drivers/virt/coco/sev-guest/Kconfig \
	drivers/virt/coco/tdx-guest/Kconfig \
	drivers/virt/coco/arm-cca-guest/Kconfig \
	drivers/virt/coco/guest/Kconfig \
	drivers/platform/Kconfig \
	drivers/platform/mips/Kconfig \
	drivers/platform/loongarch/Kconfig \
	drivers/platform/goldfish/Kconfig \
	drivers/platform/chrome/Kconfig \
	drivers/platform/chrome/wilco_ec/Kconfig \
	drivers/platform/cznic/Kconfig \
	drivers/platform/mellanox/Kconfig \
	drivers/platform/olpc/Kconfig \
	drivers/platform/surface/Kconfig \
	drivers/platform/surface/aggregator/Kconfig \
	drivers/platform/x86/Kconfig \
	drivers/platform/x86/uniwill/Kconfig \
	drivers/platform/x86/amd/Kconfig \
	drivers/platform/x86/amd/hsmp/Kconfig \
	drivers/platform/x86/amd/pmf/Kconfig \
	drivers/platform/x86/amd/pmc/Kconfig \
	drivers/platform/x86/amd/hfi/Kconfig \
	drivers/platform/x86/dell/Kconfig \
	drivers/platform/x86/hp/Kconfig \
	drivers/platform/x86/intel/Kconfig \
	drivers/platform/x86/intel/atomisp2/Kconfig \
	drivers/platform/x86/intel/ifs/Kconfig \
	drivers/platform/x86/intel/int1092/Kconfig \
	drivers/platform/x86/intel/int3472/Kconfig \
	drivers/platform/x86/intel/pmc/Kconfig \
	drivers/platform/x86/intel/pmt/Kconfig \
	drivers/platform/x86/intel/speed_select_if/Kconfig \
	drivers/platform/x86/intel/telemetry/Kconfig \
	drivers/platform/x86/intel/wmi/Kconfig \
	drivers/platform/x86/intel/uncore-frequency/Kconfig \
	drivers/platform/x86/lenovo/Kconfig \
	drivers/platform/x86/x86-android-tablets/Kconfig \
	drivers/platform/x86/siemens/Kconfig \
	drivers/platform/x86/tuxedo/Kconfig \
	drivers/platform/x86/tuxedo/nb04/Kconfig \
	drivers/platform/arm64/Kconfig \
	drivers/platform/raspberrypi/Kconfig \
	drivers/platform/raspberrypi/vchiq-mmal/Kconfig \
	drivers/platform/wmi/Kconfig \
	drivers/platform/wmi/tests/Kconfig \
	drivers/clocksource/Kconfig \
	fs/Kconfig \
	fs/kernfs/Kconfig \
	security/Kconfig \
	security/keys/Kconfig \
	security/keys/trusted-keys/Kconfig \
	security/smack/Kconfig \
	security/loadpin/Kconfig \
	security/yama/Kconfig \
	security/safesetid/Kconfig \
	security/lockdown/Kconfig \
	security/ipe/Kconfig \
	security/Kconfig.hardening \
	lib/Kconfig \
	lib/math/Kconfig \
	lib/crc/Kconfig \
	lib/crypto/Kconfig \
	lib/crypto/tests/Kconfig \
	lib/xz/Kconfig \
	kernel/dma/Kconfig \
	lib/vdso/Kconfig \
	lib/fonts/Kconfig \
	lib/Kconfig.debug \
	lib/Kconfig.kgdb \
	lib/Kconfig.ubsan \
	lib/Kconfig.kcsan \
	mm/Kconfig.debug \
	lib/Kconfig.kasan \
	lib/Kconfig.kfence \
	lib/Kconfig.kmsan \
	kernel/rcu/Kconfig.debug \
	kernel/trace/Kconfig \
	kernel/trace/rv/Kconfig \
	kernel/trace/rv/monitors/wip/Kconfig \
	kernel/trace/rv/monitors/wwnr/Kconfig \
	kernel/trace/rv/monitors/sched/Kconfig \
	kernel/trace/rv/monitors/sco/Kconfig \
	kernel/trace/rv/monitors/snroc/Kconfig \
	kernel/trace/rv/monitors/scpd/Kconfig \
	kernel/trace/rv/monitors/snep/Kconfig \
	kernel/trace/rv/monitors/sts/Kconfig \
	kernel/trace/rv/monitors/nrp/Kconfig \
	kernel/trace/rv/monitors/sssw/Kconfig \
	kernel/trace/rv/monitors/opid/Kconfig \
	kernel/trace/rv/monitors/rtapp/Kconfig \
	kernel/trace/rv/monitors/pagefault/Kconfig \
	kernel/trace/rv/monitors/sleep/Kconfig \
	arch/x86/Kconfig.debug \
	lib/kunit/Kconfig \
	Documentation/Kconfig \
	io_uring/Kconfig \

$(autoconfig): $(deps_config)
$(deps_config): ;

ifneq "$(ARCH)" "x86"
$(autoconfig): FORCE
endif

ifneq "$(KERNELVERSION)" "7.0.0"
$(autoconfig): FORCE
endif

ifneq "$(CC)" "gcc"
$(autoconfig): FORCE
endif

ifneq "$(LD)" "ld"
$(autoconfig): FORCE
endif

ifneq "$(srctree)" "."
$(autoconfig): FORCE
endif

ifneq "$(RUSTC)" "rustc"
$(autoconfig): FORCE
endif

ifneq "$(CC_VERSION_TEXT)" "gcc (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0"
$(autoconfig): FORCE
endif

ifneq "$(NM)" "nm"
$(autoconfig): FORCE
endif

ifneq "$(OBJCOPY)" "objcopy"
$(autoconfig): FORCE
endif

ifneq "$(PAHOLE_VERSION)" "0"
$(autoconfig): FORCE
endif

ifneq "$(RUSTC_VERSION_TEXT)" ""
$(autoconfig): FORCE
endif

ifneq "$(BINDGEN)" "bindgen"
$(autoconfig): FORCE
endif

ifneq "$(SRCARCH)" "x86"
$(autoconfig): FORCE
endif

ifneq "$(AR)" "ar"
$(autoconfig): FORCE
endif
