MM_AUDIO := libaudiohal
MM_AUDIO += audiosphere
MM_AUDIO += audiosphere.xml
MM_AUDIO += libbinauralrenderer_wrapper.qti
MM_AUDIO += libhoaeffects_csim
MM_AUDIO += libhoaeffects.qti
MM_AUDIO += liblistenjni.qti
MM_AUDIO += liblistensoundmodel2.qti
MM_AUDIO += libvr_amb_engine
#MM_AUDIO += libvraudio_client.qti
#MM_AUDIO += libvraudio
MM_AUDIO += libvr_object_engine
#MM_AUDIO += libvr_sam_wrapper
MM_AUDIO += libaudio-resampler
MM_AUDIO += libaudioprocessing
MM_AUDIO += libaudiopolicymanagerdefault
MM_AUDIO += libaudiopolicyenginedefault

MM_AUDIO += autoeffects
MM_AUDIO += autoeffects.xml
MM_AUDIO_DBG += mixerops_objdump
MM_AUDIO_DBG += test-mixer
MM_AUDIO_DBG += test-resampler
MM_AUDIO_DBG += mixerops_benchmark
MM_AUDIO_DBG += resampler_tests

# AIDL AHAL VENDOR EXTENSION
# Note: Below soong not required in case vcar gets bp1a changes
# aconfig sets include previous and current value sets
ifneq (,$(filter aconfig_value_set-platform_build_release-bp1a, $(RELEASE_ACONFIG_VALUE_SETS)))
    $(call soong_config_set,libaudiohalvendorextn,HALADAPT_AIDL_ANDROID_VREL2,true)
else
    $(call soong_config_set,libaudiohalvendorextn,HALADAPT_AIDL_ANDROID_VREL2,false)
endif
MM_AUDIO += libaudiohalvendorextn

PRODUCT_SYSTEM_EXT_PROPERTIES += \
    ro.audio.ihaladaptervendorextension_enabled=true

MM_AUDIO_DBG := MhaPlayerDemoApp
MM_AUDIO_DBG += MhaRecorderDemoApp

PRODUCT_PACKAGES += $(MM_AUDIO)
PRODUCT_PACKAGES_DEBUG += $(MM_AUDIO_DBG)
