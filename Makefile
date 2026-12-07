# SPDX-License-Identifier: Apache-2.0
# SPDX-FileCopyrightText: WitAqua
# SPDX-FileCopyrightText: The LineageOS Project
prebuilt_dir := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))
gki_modules := $(shell cat $(KERNEL_SRC)/android/klimt_gki_modules)
vendor_names := $(filter-out $(gki_modules),$(sort $(notdir $(wildcard $(prebuilt_dir)/modules/*.ko $(prebuilt_dir)/vendor_dlkm/modules/*.ko))))
vendor_modules := $(foreach name,$(vendor_names),$(firstword $(wildcard $(prebuilt_dir)/modules/$(name) $(prebuilt_dir)/vendor_dlkm/modules/$(name))))

.PHONY: modules modules_install
modules:
	@# Already built by the vendor. Do not re-sign these as trusted GKI modules.

modules_install:
	mkdir -p $(INSTALL_MOD_PATH)/lib/modules/$$(cat $(O)/include/config/kernel.release)/kernel/vendor
	cp $(vendor_modules) $(INSTALL_MOD_PATH)/lib/modules/$$(cat $(O)/include/config/kernel.release)/kernel/vendor/
