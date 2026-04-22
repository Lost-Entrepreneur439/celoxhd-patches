#!/bin/bash

cd hardware/qcom/power
echo "Applying patches to hardware/qcom/power"
git am --signoff < ~/celoxhd-patches/hardware_qcom_power/0001-Use-userspace-CPU-boost-kernel-driver-for-input-boos.patch
cd ../../../packages/apps/Settings
echo "Applying patches to packages/apps/Settings"
git am --signoff < ~/celoxhd-patches/packages_apps_Settings/0001-Add-Menu-Item-for-Advanced-Device-Settings.patch
git am --signoff < ~/celoxhd-patches/packages_apps_Settings/0002-Add-back-ic_settings_advanced-for-Advanced-Device-Se.patch
git am --signoff < ~/celoxhd-patches/packages_apps_Settings/0003-DeviceSettings-Update-package-name-for-DeviceSetting.patch
cd ../../../system/core
echo "Applying patches to system/core"
git am --signoff < ~/celoxhd-patches/system_core/0001-init.rc-Allow-SDCards-to-be-read-and-written-to-by-e.patch
cd ../../
