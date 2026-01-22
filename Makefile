all:
	@echo "Make targets: install build-root clean"

install:
	cp fex-run ~/bin

build-root:
	sudo ./install-orca.sh

clean:
	sudo rm -rf root
