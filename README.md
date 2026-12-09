# Metallium-OS

The whole of [Metallium-OS](https://github.com/MetalliumOS) in one clone: a capability microkernel for AArch64 written in Rust, with its drivers, storage, networking and sessions in user space, plus the desktop and the login screen. This repository only pins the pieces together; each lives in its own repository.

    git clone --recursive https://github.com/MetalliumOS/Metallium-OS
    cd Metallium-OS
    make run

You need `qemu-system-aarch64`, a Rust toolchain (nightly, with the `aarch64-unknown-none-softfloat` target) and `aarch64-linux-gnu-objcopy`. More in [DEVELOPMENT.md](https://github.com/MetalliumOS/Metallium-kernel/blob/main/DEVELOPMENT.md) in Metallium-kernel.

| Folder | What it is |
|---|---|
| [Metallium-kernel](https://github.com/MetalliumOS/Metallium-kernel) | The kernel, system programs, storage, program manager, tools |
| [Metallium-networking](https://github.com/MetalliumOS/Metallium-networking) | IP stack, network service, virtio-net driver |
| [Metallium-entropy](https://github.com/MetalliumOS/Metallium-entropy) | The virtio-rng driver |
| [Eclipse-ui](https://github.com/MetalliumOS/Eclipse-ui) | The toolkit |
| [Eclipse-shell](https://github.com/MetalliumOS/Eclipse-shell) | The desktop |
| [Metallium-greeter](https://github.com/MetalliumOS/Metallium-greeter) | The login screen |

The board ports are not included, because the QEMU build does not need them and they are GPL-2.0-only: [Metallium-os-rock3c](https://github.com/MetalliumOS/Metallium-os-rock3c) (Radxa ROCK 3C) and [Metallium-fajita](https://github.com/MetalliumOS/Metallium-fajita) (OnePlus 6T).

`make update` moves every folder to the newest commit of its repository; commit the result to move the pins.

## Licence

Apache-2.0 OR MIT, at your option (see the licence files in each repository).
