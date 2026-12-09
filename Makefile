# Top-level shortcuts. The real build lives in Metallium-kernel; the other repositories sit next to it, which is the layout its Makefile expects.
KERNEL := Metallium-kernel
ARGS   := DESKTOP=../Eclipse-shell GREETER=../Metallium-greeter

.PHONY: run test update

run:     ## boot in a QEMU window with the desktop and the login screen
	$(MAKE) -C $(KERNEL) run-window $(ARGS)

test:    ## the kernel's host tests, then its QEMU integration tests
	$(MAKE) -C $(KERNEL) test

update:  ## move every submodule to the newest commit of its main branch
	git submodule update --init --remote
