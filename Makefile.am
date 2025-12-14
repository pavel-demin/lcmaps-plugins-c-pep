#       Copyright (c) Members of the EGEE Collaboration. 2004-2009.
#       See http://eu-egee.org/partners/ for details on the copyright holders.
#       For license conditions see the license file or
#       http://eu-egee.org/license.html
#
#       Authors: Oscar Koeroo <okoeroo@nikhef.nl>
#
## Process this file with automake to produce Makefile.in

## Default flags to run aclocal
ACLOCAL_AMFLAGS = -I project

## Subdirectories list
#SUBDIRS = src doc
SUBDIRS = src

# set mandir
mandir = $(datadir)/man

## Distribute the manual pages
##man8_MANS = doc/man/lcmaps_plugins_c_pep.8

#dist_man_MANS = doc/man/lcmaps_plugins_c_pep.8

# These are used for make dist, don't use dist_man_MANS since it confuses some
# autotools and/or etics so add man_INPUT by hand using EXTRA_DIST
man_MANS = doc/man/lcmaps_plugins_c_pep.8
man_INPUT = doc/man/lcmaps_plugins_c_pep.8.src

docdir = $(datadir)/doc/@PACKAGE@-@VERSION@
doc_DATA = doc/install_instructions.txt LICENSE AUTHORS BUGS
doc_INPUT = doc/install_instructions.txt.src

# Make sure they are cleaned, since made using the template.
CLEANFILES = \
	$(man_MANS) \
	doc/install_instructions.txt

EXTRA_DIST = \
	bootstrap \
	LICENSE \
	BUGS \
	$(man_INPUT) \
	$(doc_INPUT)

doc/man/lcmaps_plugins_c_pep.8 : doc/man/lcmaps_plugins_c_pep.8.src doc/man/sed.template
	@echo Making $@ from template
	@rm -f $@
	@sed -f doc/man/sed.template $< > $@

doc/install_instructions.txt : doc/install_instructions.txt.src doc/man/sed.template
	@echo Making $@ from template
	@rm -f $@
	@sed -f doc/man/sed.template $< > $@

stage:
	@set fnord $(MAKEFLAGS); amf=$$2; \
	dot_seen=no; \
        target="install"; \
	prefix_arg="prefix=$(WORKDIR)/../../stage"; \
        list='$(SUBDIRS)'; for subdir in $$list; do \
          echo "Making $$target $$prefix_arg in $$subdir"; \
          if test "$$subdir" = "."; then \
            dot_seen=yes; \
            local_target="$$target-am"; \
          else \
            local_target="$$target"; \
          fi; \
          (cd $$subdir && $(MAKE) $(AM_MAKEFLAGS) $$local_target $$prefix_arg) \
           || case "$$amf" in *=*) exit 1;; *k*) fail=yes;; *) exit 1;; esac; \
        done; \
        if test "$$dot_seen" = "no"; then \
          $(MAKE) $(AM_MAKEFLAGS) "$$target-am" $$prefix_arg || exit 1; \
        fi; test -z "$$fail"

distsrc: dist
	mv $(distdir).tar.gz $(DISTBIN)/$(distdir)_src.tar.gz

distbin:
	@set fnord $(MAKEFLAGS); amf=$$2; \
        dot_seen=no; \
        target="install"; \
	tmpdistbin="$(WORKDIR)/dist_bin"; \
        prefix_arg="prefix=$$tmpdistbin"; \
        list='$(SUBDIRS)'; for subdir in $$list; do \
          echo "Making $$target $$prefix_arg in $$subdir"; \
          if test "$$subdir" = "."; then \
            dot_seen=yes; \
            local_target="$$target-am"; \
          else \
            local_target="$$target"; \
          fi; \
          (cd $$subdir && $(MAKE) $(AM_MAKEFLAGS) $$local_target $$prefix_arg) \
           || case "$$amf" in *=*) exit 1;; *k*) fail=yes;; *) exit 1;; esac; \
        done; \
        if test "$$dot_seen" = "no"; then \
          $(MAKE) $(AM_MAKEFLAGS) "$$target-am" $$prefix_arg || exit 1; \
        fi; test -z "$$fail"; \
	pushd $$tmpdistbin; \
	$(AMTAR) -zcf $(DISTBIN)/$(distdir)_bin.tar.gz .; \
	popd; \
	rm -rf $$tmpdistbin
	
#doc: Doxyfile
#	@if [ ! -d doc/autogen ]; then \
#		mkdir -p doc/apidoc; \
#	fi;
#	doxygen Doxyfile
