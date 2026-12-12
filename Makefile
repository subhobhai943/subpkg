PREFIX ?= /usr/local
LIBDIR ?= $(PREFIX)/lib/subpkg
BINDIR ?= $(PREFIX)/bin

.PHONY: test install uninstall

test:
	subi tests/subpkg_test.sb

install:
	install -d $(DESTDIR)$(LIBDIR)/src $(DESTDIR)$(BINDIR)
	install -m 644 subpkg.sb $(DESTDIR)$(LIBDIR)/subpkg.sb
	install -m 644 src/*.sb $(DESTDIR)$(LIBDIR)/src/
	printf '#!/usr/bin/env sh\nexec subi "%s/subpkg.sb" "$$@"\n' "$(LIBDIR)" > $(DESTDIR)$(BINDIR)/subpkg
	chmod 755 $(DESTDIR)$(BINDIR)/subpkg

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/subpkg
	rm -rf $(DESTDIR)$(LIBDIR)
