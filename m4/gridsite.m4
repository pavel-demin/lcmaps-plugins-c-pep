dnl Usage:
dnl AC_GRIDSITE
dnl AC_GRIDSITE([globus]) 
dnl AC_GRIDSITE([noglobus])
dnl 
dnl Test for gridsite package, and defines
dnl - GRIDSITE_CFLAGS        (compiler flags for use without globus)
dnl - GRIDSITE_LIBS          (linker flags, stripping and path for use without globus)
dnl - GRIDSITE_GLOBUS_CFLAGS (compiler flags for use with globus)
dnl - GRIDSITE_GLOBUS_LIBS   (linker flags, stripping and path for use with globus)

AC_DEFUN([AC_GRIDSITE],
[
    AC_ARG_WITH([gridsite_prefix],
	[AC_HELP_STRING([--with-gridsite-prefix=PFX],
	    [prefix where 'gridsite' is installed (default either $GRIDSITE_INSTALL_PATH or /usr)])],
	[ac_gridsite_prefix=$withval],
	[ac_gridsite_prefix=${GRIDSITE_INSTALL_PATH:-/usr}])

    AC_ARG_WITH([gridsite-libdir],
	[AC_HELP_STRING([--with-gridsite-libdir=DIR],
	    [Directory where gridsite libraries are installed (default either gridsite-PREFIX/lib or gridsite-PREFIX/lib64)])],
	[ac_gridsite_libdir=$withval],
	[])
    
    ifelse([$1],[],[
	AC_GRIDSITE_FLAVOUR([GRIDSITE])
	AC_GRIDSITE_FLAVOUR([GRIDSITE_GLOBUS])
    ],[
	ifelse([$1],[globus],
	[
	    AC_GRIDSITE_FLAVOUR([GRIDSITE_GLOBUS])
	],[
	    AC_GRIDSITE_FLAVOUR([GRIDSITE])
	])
    ])
])
    
AC_DEFUN([AC_GRIDSITE_FLAVOUR],
[
    ifelse([$1],[GRIDSITE_GLOBUS],[
	AC_REQUIRE([AC_GLOBUS_INIT])
	ac_libsfx="_globus"
	
	AC_GRIDSITE_DIRECT_CHECK($1, have_gridsite=yes, have_gridsite=no)
    ],[
	ac_libsfx=""

        dnl For standard openssl, also check pkg-config
	if test "x$with_gridsite_libdir" = "x" -a "x$with_gridsite_prefix" = "x" ; then
	    PKG_CHECK_MODULES($1, gridsite-openssl, have_gridsite=yes, have_gridsite=no)
	    if test "$have_gridsite" = "no" ; then
		AC_GRIDSITE_DIRECT_CHECK($1, have_gridsite=yes, have_gridsite=no)
	    fi
	else
	    AC_GRIDSITE_DIRECT_CHECK($1, have_gridsite=yes, have_gridsite=no)
	    if test "$have_gridsite" = "no" ; then
		PKG_CHECK_MODULES($1, gridsite-openssl, have_gridsite=yes, have_gridsite=no)
	    fi
	fi
    ])

    AC_SUBST($1_CFLAGS)
    AC_SUBST($1_LIBS)
])

AC_DEFUN([AC_GRIDSITE_DIRECT_CHECK],
[
    dnl Determine the xml compilation flags
    XML_CFLAGS=`xml2-config --cflags`
    XML_LIBS=`xml2-config --libs`
    OPENSSL_LIBS="-lssl -lcrypto"

    # check whether we have specified either gridsite_libdir or gridsite_prefix
    if test "x$with_gridsite_libdir" != "x" -o "x$with_gridsite_prefix" != "x" ; then
	# If we haven't determined a libdir, do it now from prefix
	if test "x$ac_gridsite_libdir" = "x" ; then
	    if test "x$host_cpu" = "xx86_64" \
	     -a -e $ac_gridsite_prefix/lib64 \
	     -a ! -h $ac_gridsite_prefix/lib64 ; then
		ac_gridsite_libdir="$ac_gridsite_prefix/lib64"
	    else
		ac_gridsite_libdir="$ac_gridsite_prefix/lib"
	    fi
	fi

	AC_MSG_CHECKING([for $1 at system default and $ac_gridsite_libdir])
	$1_CFLAGS="$XML_CFLAGS -I$ac_gridsite_prefix/include"
	$1_LIBS="$XML_LIBS $OPENSSL_LIBS -L$ac_gridsite_libdir -lgridsite$ac_libsfx"
    else
	AC_MSG_CHECKING([for $1 at system default])
	$1_CFLAGS="$XML_CFLAGS"
	$1_LIBS="$XML_LIBS $OPENSSL_LIBS -lgridsite$ac_libsfx"
    fi

    ac_save_CFLAGS=$CFLAGS
    ac_save_LIBS=$LIBS

    CFLAGS="$$1_CFLAGS $CFLAGS"
    LIBS="$$1_LIBS $LIBS"
    AC_TRY_COMPILE([
            #include <libxml/tree.h>
            #include "gridsite.h"
            #include "gridsite-gacl.h"
        ],
        [
            GACLuser *  gacluser = NULL;
        ],
        [$2], [$3])
    AC_MSG_RESULT([$have_gridsite])
    CFLAGS=$ac_save_CFLAGS
    LIBS=$ac_save_LIBS

    if test x$have_gridsite = xno ; then
	$1_CFLAGS=""
	$1_LIBS=""
    fi
])

