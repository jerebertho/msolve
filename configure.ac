#                                               -*- Autoconf -*-
# Process this file with autoconf to produce a configure script.

AC_PREREQ([2.69])
AC_INIT([msolve], [0.11.0], [ederc@rptu.de,mohab.safey@lip6.fr])
AC_SUBST([LT_VERSION],[4:0:0])
AM_INIT_AUTOMAKE([-Wall -Werror foreign silent-rules subdir-objects color-tests parallel-tests])
AC_CONFIG_SRCDIR([config.h.in])
AC_CONFIG_MACRO_DIR([m4])

AM_MAINTAINER_MODE

# Enable non standard exensions by defining macros such as _GNU_SOURCE
AC_USE_SYSTEM_EXTENSIONS


AM_PROG_AR
LT_INIT

# Checks for programs.
AC_PROG_CC

# Checks for libraries.
# CAUTION: Order matters for static binary building.
AC_SEARCH_LIBS([atan2],[m],
    [],
    [AC_MSG_ERROR(["The C math library was not found!"])])

AC_SEARCH_LIBS([__gmpz_init],[gmp],
    [],
    [AC_MSG_ERROR(["GMP library was not found."])])

AC_SEARCH_LIBS([mpfr_init],[mpfr],
    [],
    [AC_MSG_ERROR([MPFR library was not found.])])

AC_SEARCH_LIBS([fmpz_add_ui],[flint],
    [],
    [AC_MSG_ERROR([FLINT library was not found.])])

AC_CHECK_HEADERS([flint/nmod.h])

AC_ARG_ENABLE([openmp],
    [AS_HELP_STRING([--enable-openmp@<:@=yes|no|force@:>@],
        [use OpenMP if available (default: yes), or require it with force])],
    [], [enable_openmp=yes])
AS_CASE([$enable_openmp], [yes|no|force], [],
    [AC_MSG_ERROR([bad value '$enable_openmp' for --enable-openmp (expected yes, no or force)])])
AC_OPENMP
AS_IF([test "x$enable_openmp" = xforce && test "x$ac_cv_prog_c_openmp" = xunsupported],
    [AC_MSG_ERROR([--enable-openmp=force requires OpenMP to compile and link. See INSTALL for macOS flags.])])
AM_CONDITIONAL([REQUIRE_OPENMP], [test "x$enable_openmp" = xforce])

# Checks for header files.
AC_CHECK_HEADERS([inttypes.h stdint.h])

# Checks for typedefs, structures, and compiler characteristics.
AC_C_INLINE
AC_TYPE_INT16_T
AC_TYPE_INT32_T
AC_TYPE_INT64_T
AC_TYPE_INT8_T
AC_TYPE_SIZE_T
AC_TYPE_UINT16_T
AC_TYPE_UINT32_T
AC_TYPE_UINT64_T
AC_TYPE_UINT8_T


AX_COUNT_CPUS
# On x86 CPUs affected by the Intel JCC erratum (Skylake to Cascade Lake)
# jumps crossing or ending on a 32 byte boundary are slow; the assembler
# can align them, which also makes the timings less dependent on the
# placement of the code. Needs GNU binutils 2.34 or newer.
AX_CHECK_COMPILE_FLAG([-Wa,-mbranches-within-32B-boundaries],
    [BRANCH_ALIGN_FLAGS="-Wa,-mbranches-within-32B-boundaries"],
    [BRANCH_ALIGN_FLAGS=""],
    [-Werror])
AC_SUBST([BRANCH_ALIGN_FLAGS])

# Record the SIMD kernels enabled for this compilation in the configure summary.
msolve_simd_kernels=
AC_DEFUN([MSOLVE_CHECK_TARGET_FEATURE], [
  AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[
#ifndef $1
#error Target feature is not enabled
#endif
]], [[]])], [
    m4_ifval([$3], [AC_DEFINE([$3], [1], [Enable $2 code])])
    msolve_simd_kernels="$msolve_simd_kernels $2"
  ])
])

# MSOLVE_AVX_OPTION(option, name, config macro, target condition, intrinsic test,
#                  requirements for an explicit enable)
AC_DEFUN([MSOLVE_AVX_OPTION], [
  AC_ARG_ENABLE([$1],
      [AS_HELP_STRING([--enable-$1], [enable $2 kernels (default: compiler target)])],
      [], [enable_$1=auto])
  AS_CASE([$enable_$1], [yes|no|auto], [],
      [AC_MSG_ERROR([bad value $enable_$1 for --enable-$1])])
  msolve_$1_requested=$enable_$1
  AS_IF([test "x$enable_$1" != xno], [
    AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[
#if !($4)
#error Required kernel features are not enabled
#endif
#include <immintrin.h>
]], [[$5]])], [
      AC_DEFINE([$3], [1], [Enable $2 code])
      msolve_simd_kernels="$msolve_simd_kernels $2"
      enable_$1=yes
    ], [
      AS_IF([test "x$enable_$1" = xyes], [AC_MSG_ERROR([--enable-$1 requires $6])])
      enable_$1=no
    ])
  ])
])

MSOLVE_CHECK_TARGET_FEATURE([__aarch64__], [NEON])
MSOLVE_CHECK_TARGET_FEATURE([__SSE2__], [SSE2], [HAVE_SSE2])
MSOLVE_CHECK_TARGET_FEATURE([__SSSE3__], [SSSE3], [HAVE_SSSE3])
MSOLVE_AVX_OPTION([avx2], [AVX2], [HAVE_AVX2], [defined(__AVX2__)], [
    __m256i v = _mm256_set1_epi32(1);
    return _mm256_extract_epi32(_mm256_add_epi32(v, v), 0);
], [an AVX2 compiler target (for example, -mavx2 in CFLAGS)])
AS_IF([test "x$enable_avx2" = xyes], [
  MSOLVE_CHECK_TARGET_FEATURE([__FMA__], [FMA3], [HAVE_FMA3])
])
MSOLVE_AVX_OPTION([avx512f], [AVX-512F], [HAVE_AVX512_F], [defined(__AVX512F__)], [
    __m512i v = _mm512_set1_epi32(1);
    return _mm512_cvtsi512_si32(_mm512_add_epi32(v, v));
], [an AVX-512F compiler target (for example, -mavx512f in CFLAGS)])
MSOLVE_AVX_OPTION([avx512bw], [AVX-512BW], [HAVE_AVX512_BW],
    [defined(HAVE_AVX512_F) && defined(__AVX512BW__)], [
    __m512i v = _mm512_set1_epi16(1);
    return _mm512_cvtsi512_si32(_mm512_mullo_epi16(v, v));
], [enabled AVX-512F kernels and an AVX-512BW compiler target (for example, -mavx512bw in CFLAGS)])
AS_IF([test "x$enable_avx512f" = xyes], [
  MSOLVE_CHECK_TARGET_FEATURE([__AVX512DQ__], [AVX-512DQ], [HAVE_AVX512_DQ])
  MSOLVE_CHECK_TARGET_FEATURE([__AVX512IFMA__], [AVX-512IFMA], [HAVE_AVX512_IFMA])
], [test "x$enable_avx2" = xyes], [
  MSOLVE_CHECK_TARGET_FEATURE([__AVXIFMA__], [AVX-IFMA])
])
AX_GCC_BUILTIN([__builtin_constant_p])
AX_GCC_BUILTIN([__builtin_clzll])
AX_GCC_BUILTIN([__builtin_clzl])

# FLINT's build configuration does not guarantee that its fft_small headers
# are usable with our compiler target (for example, AVX2 also needs FMA).
# Compile the vector operations used by Hensel lifting without adding flags.
AC_CACHE_CHECK([whether FLINT fft_small is usable with the compiler target],
    [msolve_cv_flint_fft_small], [
  AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
#include <flint/flint.h>
#if __FLINT_RELEASE < 30200 || !defined(FLINT_HAVE_FFT_SMALL) \
    || !FLINT_HAVE_FFT_SMALL
#error FLINT fft_small is unavailable
#else
#include <flint/fft_small.h>

/* External inputs and an observable result prevent constant folding from
   hiding unsupported intrinsics in the inline vector operations. */
void msolve_check_fft_small(double *out, const double *a, const double *b,
                           double p, double pinv)
{
    vec4d va = vec4d_load_aligned(a), vb = vec4d_load_aligned(b);
    vec4d vp = vec4d_set_d(p), vi = vec4d_set_d(pinv);
    vec4d h = vec4d_mul(va, vb), l = vec4d_fmsub(va, vb, h);
    vec4d r = vec4d_add(vec4d_fnmadd(vec4d_round(vec4d_mul(h, vi)), vp, h), l);
    vec4d_store_aligned(out,
        vec4d_fnmadd(vec4d_round(vec4d_mul(r, vi)), vp, r));
}
#endif
  ]])], [msolve_cv_flint_fft_small=yes], [msolve_cv_flint_fft_small=no])
])
AS_IF([test "x$msolve_cv_flint_fft_small" = xyes], [
  AC_DEFINE([HAVE_FLINT_FFT_SMALL], [1],
      [Define if FLINT fft_small is usable with the compiler target])
])

# Checks for library functions.
AC_CHECK_FUNCS([floor getdelim gettimeofday memmove memset malloc realloc pow sqrt strchr strstr strtol])

# Configure version numbers
m4_define([version_split], m4_split(AC_PACKAGE_VERSION, [[.]]))
m4_define([version_major], m4_argn(1, version_split))
m4_define([version_minor], m4_argn(2, version_split))
m4_define([version_patch], m4_argn(3, version_split))

AC_SUBST([MSOLVE_VERSION_MAJOR],[version_major])
AC_SUBST([MSOLVE_VERSION_MINOR],[version_minor])
AC_SUBST([MSOLVE_VERSION_PATCH],[version_patch])


AC_CONFIG_HEADERS([config.h])
AC_CONFIG_FILES([
 Makefile
 msolve.pc
 src/fglm/Makefile
 src/neogb/Makefile
 src/usolve/Makefile
 src/msolve/Makefile
 src/msolve/msolve-version.h
])
AC_OUTPUT
AC_MSG_NOTICE([SIMD kernels:${msolve_simd_kernels:- none}])
AS_IF([test "x$enable_avx2" = xno && test "x$enable_avx512f" = xno &&
       test "x$msolve_avx2_requested" = xauto &&
       test "x$msolve_avx512f_requested" = xauto], [
  AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
#if !defined(__x86_64__) && !defined(_M_X64)
#error Not an x86-64 compiler target
#endif
int main(void) { return 0; }
  ]])], [
    AC_MSG_NOTICE([No AVX2 or AVX-512 kernels selected for this compiler target.])
    AC_MSG_NOTICE([For an optimized local build, try CFLAGS="-O2 -march=native"; use explicit target flags for portable or cross builds.])
  ])
])
