#       Copyright (c) Members of the EGEE Collaboration. 2004.
#       See http://eu-egee.org/partners/ for details on the copyright holders.
#       For license conditions see the license file or
#       http://eu-egee.org/license.html
#
#       Authors: Oscar Koeroo <okoeroo@nikhef.nl> Martijn Steenbakkers <martijn@nikhef.nl>
#
#       $Id: Makefile.am,v 1.9 2010-01-28 14:42:41 okoeroo Exp $
#       Define the targets to be built here


#EXTRACOMPILEFLAGS = \
#        -g -Wall \
#        -O -Wuninitialized \
#        -Wbad-function-cast -Wcast-align \
#        -Wcast-qual -Wchar-subscripts -Winline \
#        -Wmissing-prototypes -Wnested-externs -Wpointer-arith \
#        -Wredundant-decls -Wshadow -Wstrict-prototypes \
#        -Wpointer-arith -Wno-long-long


AM_CPPFLAGS = \
	$(LCMAPS_CFLAGS) \
	$(PEP_API_CFLAGS) \
	-I$(top_srcdir)/interface

liblcmaps_c_pep_la_CFLAGS = ${EXTRACOMPILEFLAGS}

liblcmaps_c_pep_la_LDFLAGS = -avoid-version

liblcmaps_c_pep_la_LIBADD = $(PEP_API_LIBS)


liblcmaps_c_pep_la_SOURCES = \
	pep-c-obligation-handlers.h \
	pep-c-obligation-handlers_helpers.h \
	pep-c-obligation-handlers_helpers.c \
	pep-c-obligation-handlers.c \
	pep-c-interact.h \
	pep-c-interact.c \
	pep-c-log.h \
	pep-c-log.c \
	lcmaps_plugin_prototypes.h \
	lcmaps_c_pep.c

noinst_HEADERS = \
	$(top_srcdir)/interface/xacml_attr_obl_profile.h

plugindir = $(MODULEDIR)

plugin_LTLIBRARIES = \
	liblcmaps_c_pep.la

install-data-hook:
	( \
	cd $(DESTDIR)$(plugindir); \
	for mod in c_pep ; do \
	    rm -f lcmaps_$$mod.mod; \
	    ln -s liblcmaps_$$mod@SHREXT@ lcmaps_$$mod.mod; \
	done \
	)
