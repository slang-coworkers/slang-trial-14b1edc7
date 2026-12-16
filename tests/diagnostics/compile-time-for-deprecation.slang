//DIAGNOSTIC_TEST:SIMPLE(diag=no-diag):    -DMODE=0
//DIAGNOSTIC_TEST:SIMPLE(diag=no-diag):    -std 2018 -DMODE=0
//DIAGNOSTIC_TEST:SIMPLE(diag=warn-diag):  -std 2025 -DMODE=1
//DIAGNOSTIC_TEST:SIMPLE(diag=warn-diag):  -std 2026 -DMODE=1
//DIAGNOSTIC_TEST:SIMPLE(diag=err-diag):   -std 202c -DMODE=2
//
// Compile-time `$for` produces no diagnostics in Slang 2018, is deprecated
// in Slang 2025 and 2026, and is removed in Slang 202c. `[ForceUnroll]` on a
// regular `for` loop is the replacement.

#if (MODE == 2)

[numthreads(1, 1, 1)]
void computeMain()
{
    int sum = 0;
    $for (i in Range(0, 4))
    /*err-diag:
    ^ compile-time `$for` has been removed
    ^ use `[ForceUnroll]` on a `for` loop instead
    */
    {
        sum += i;
    }
}

#elif (MODE == 1)

[numthreads(1, 1, 1)]
void computeMain()
{
    int sum = 0;
    $for (i in Range(0, 4))
    /*warn-diag:
    ^ compile-time `$for` is deprecated
    ^ use `[ForceUnroll]` on a `for` loop instead
    */
    {
        sum += i;
    }
}

#else

[numthreads(1, 1, 1)]
void computeMain()
{
    int sum = 0;
    $for (i in Range(0, 4))
    {
        sum += i;
    }
}

#endif
