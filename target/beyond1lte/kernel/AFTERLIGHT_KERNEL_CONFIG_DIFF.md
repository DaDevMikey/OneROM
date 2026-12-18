# Afterlight (`ExtremeKRNL-Quant-v2+`) Kernel Config Delta

Extracted from `Afterlight-Project_@19b08faf-dirty_20261215_beyond2lte-sign_oneui95_B3.zip` (`4.14.357-ExtremeKRNL-Quant-v2+`, clang 20.0.0) and diffed against `OneKERNEL+-9.5` (`/proc/config.gz` on `beyond1lte`).

The `OneKernel-9820` source repo (`https://github.com/DaDevMikey/OneKernel-9820`, branch `onerom-zeta-9.5`) is not checked out locally in this workspace. Apply the selected options below to the `exynos9820` defconfig in `OneKernel-9820` when rebuilding `boot.img`.

## Recommended Performance / Feature Additions
```kconfig
# MGLRU (Multi-Gen LRU)
CONFIG_LRU_GEN=y
CONFIG_LRU_GEN_ENABLED=y

# Scheduler & Utilization Clamping
CONFIG_UCLAMP_TASK=y
CONFIG_UCLAMP_TASK_GROUP=y
CONFIG_PELT_UTIL_HALFLIFE_8=y
CONFIG_JUMP_LABEL=y

# I/O & Network Scheduling
CONFIG_F2FS_UNFAIR_RWSEM=y
CONFIG_DEFAULT_DEADLINE=y
CONFIG_DEFAULT_IOSCHED="deadline"
CONFIG_IOSCHED_DEADLINE=y
CONFIG_NET_SCH_DEFAULT=y
CONFIG_DEFAULT_FQ_CODEL=y
CONFIG_DEFAULT_NET_SCH="fq_codel"
CONFIG_NET_SCH_FQ=y
CONFIG_NET_SCH_FQ_CODEL=y

# Input Booster & Rear Heartbeat LED
CONFIG_SEC_INPUT_BOOSTER_HANDLER=y
CONFIG_SEC_INPUT_BOOSTER_SLSI=y
CONFIG_MAX86915_POWERSHARE_LED=y

# Memory Reclaim Tuning
CONFIG_SEC_MM_TUNE=y
CONFIG_ANON_MIN_KBYTES=0
CONFIG_CLEAN_LOW_KBYTES=0
CONFIG_CLEAN_MIN_KBYTES=0

# Container / Namespace Support (optional)
CONFIG_CGROUP_DEVICE=y
CONFIG_CGROUP_PIDS=y
CONFIG_IPC_NS=y
CONFIG_USER_NS=y
CONFIG_SYSVIPC=y
CONFIG_SYSVIPC_COMPAT=y
CONFIG_SYSVIPC_SYSCTL=y
CONFIG_POSIX_MQUEUE=y
CONFIG_POSIX_MQUEUE_SYSCTL=y
CONFIG_BRIDGE=y
CONFIG_BRIDGE_IGMP_SNOOPING=y
CONFIG_BRIDGE_NETFILTER=m
CONFIG_LLC=y
CONFIG_STP=y
```

## Removed / Disabled in Afterlight (review tradeoffs before disabling)
```kconfig
# Debug / Audit overhead (safe to disable for release builds)
# CONFIG_DEBUG_INFO is not set
# CONFIG_DEBUG_LIST is not set
# CONFIG_SCHED_DEBUG is not set
# CONFIG_BUG_ON_DATA_CORRUPTION is not set
# CONFIG_AUDITSYSCALL is not set
# CONFIG_AUDIT_TREE is not set
# CONFIG_AUDIT_WATCH is not set
# CONFIG_TRACING_EVENTS_GPIO is not set

# Replaced by HALFLIFE_8 / deadline above
# CONFIG_PELT_UTIL_HALFLIFE_16 is not set
# CONFIG_DEFAULT_CFQ is not set

# Security mitigations (disabled for perf in Afterlight; evaluate carefully)
# CONFIG_ARM64_SSBD is not set
# CONFIG_HARDEN_BRANCH_PREDICTOR is not set
# CONFIG_UNMAP_KERNEL_AT_EL0 is not set
```
