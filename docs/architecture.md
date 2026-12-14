# Architecture
Target: original ASUS Tinker Board, RK3288, 2 GB RAM (model to be confirmed).
Base: board-specific Armbian minimal, armhf. Avoid generic ARM images because bootloader and device tree are board specific.
Storage: explicit user-selected mounts by UUID; no automatic formatting. SMB authenticated by default; NFS restricted to configured clients. SMART availability depends on USB bridge support.
Dashboard (planned): lightweight Python backend, static frontend, unprivileged service with narrowly scoped privileged operations. Authentication, CSRF protection, input validation and audit logs required before enabling writes.
Image pipeline (planned): pin upstream build revision, generate image and SHA256 checksum, test on hardware before publishing stable release.
