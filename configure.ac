#       Copyright (c) Members of the EGEE Collaboration. 2004-2009.
#       See http://eu-egee.org/partners/ for details on the copyright holders.
#       For license conditions see the license file or
#       http://eu-egee.org/license.html
#
#       Authors: Oscar Koeroo <okoeroo@nikhef.nl>
#                Mischa Sall\'e <msalle@nikhef.nl>
#                Dennis van Dok <dennisvd@nikhef.nl>
#
## Process this file with autoconf to produce a configure script.

AC_PREREQ(2.57)
AC_INIT([LCMAPS plugins C-PEP], [1.3.2])
AC_CONFIG_MACRO_DIR([project])
AM_INIT_AUTOMAKE([1.6.3 subdir-objects foreign])
AC_CONFIG_SRCDIR([src/lcmaps_c_pep_config.h.in])

# Notices.
AC_COPYRIGHT([Copyright (c) 2009 The EU EGEE Project
See LICENCE file for details
])
AC_REVISION([$Revision: 1.12 $])

#Environment.
WORKDIR=`pwd`
AC_SUBST(WORKDIR)

DISTBIN=$WORKDIR/../../dist
AC_SUBST(DISTBIN)

# Checks for programs.
AC_PROG_CC
AC_PROG_LN_S
AC_PROG_MAKE_SET
AC_PROG_LIBTOOL
AC_PROG_INSTALL

# Check LCMAPS location
AC_LCMAPS_INTERFACE([basic])
if test "x$have_lcmaps_basic_interface" = "xno" ; then
    AC_MSG_FAILURE(["no LCMAPS basic interface found"])
fi

# Checks for LCMAPS plugin prototype using LCMAPS CFLAGS
SAVED_CPPFLAGS=$CPPFLAGS
CPPFLAGS=$LCMAPS_CFLAGS
AC_CHECK_HEADERS([lcmaps/lcmaps_plugin_prototypes.h])
CPPFLAGS=$SAVED_CPPFLAGS

# Checks for header files.
AC_CHECK_HEADERS([stdlib.h string.h unistd.h])

# Checks for typedefs, structures, and compiler characteristics.
AC_TYPE_SIZE_T

# Checks for library functions.
AC_FUNC_MALLOC
AC_FUNC_REALLOC
AC_CHECK_FUNCS([setenv strdup strerror strncasecmp strtol])

SAVE_CPPFLAGS=$CPPFLAGS
CPPFLAGS="-D_GNU_SOURCE"
dnl Note: AC_CHECK_FUNCS calls AC_DEFINE, AC_CHECK_FUNC does not
AC_CHECK_FUNCS([getresuid])
CPPFLAGS=$SAVED_CPPFLAGS

# Set PEP-API variables
AC_PEP_API([2])
if test "x$have_pep_api2" = "xyes" ; then
    AC_DEFINE(PEP_API,2,[PEP-API version])
    # Check for presence of xacml_result_removeobligation (2.3.0 or higher)
    SAVE_CFLAGS=$CFLAGS
    CFLAGS="$PEP_API_CFLAGS"
    AC_CHECK_DECLS([xacml_result_removeobligation],[],[],
		   [[#include <argus/xacml.h>]])
    CFLAGS=$SAVE_CFLAGS
else
    AC_PEP_API([1])
    if test "x$have_pep_api1" = "xyes" ; then
	AC_DEFINE(PEP_API,1,[PEP-API version])
    else
	AC_MSG_FAILURE(["no PEP-API found"])
    fi
fi

dnl allow the setting of a different path for the plug-ins
dnl Makefiles should set the plugindir to $MODULEDIR.
AC_ARG_WITH([moduledir],
  [AS_HELP_STRING([--with-moduledir=path],
    [Specify the install location of the plug-ins])],
[
	AC_SUBST([MODULEDIR], [$withval])
],
[
	AC_SUBST([MODULEDIR], ['${libdir}/lcmaps'])
])

dnl Add support to set the default SSL Cipher list which will be sent to the
dnl Argus server. It sets the #define PEP_OPTION_SSL_CIPHER_LIST_DEFAULT
AC_ARG_WITH([ssl-cipher-list],
  [AS_HELP_STRING([--with-ssl-cipher-list=cipherlist],
     [Specify the default cipher list to be used for the SSL session. Default ""])],
[
    AC_MSG_RESULT([Setting PEP_OPTION_SSL_CIPHER_LIST_DEFAULT to "$withval"]) 
    AC_DEFINE_UNQUOTED([PEP_OPTION_SSL_CIPHER_LIST_DEFAULT],
	["$withval"],
	[Sets the default cipher list to be used for the SSL session.]
    )
])

# Find proper shared library extension
eval SHREXT=$shrext_cmds
AC_SUBST(SHREXT)

# Configuration items
AC_CONFIG_HEADERS([src/lcmaps_c_pep_config.h])
AC_CONFIG_FILES([Makefile])
AC_CONFIG_FILES([src/Makefile])
AC_CONFIG_FILES([src/c-pep/Makefile])
AC_CONFIG_FILES([doc/man/sed.template])

AC_OUTPUT
