/* p7main.c -- the C side of a pasc370 program: libc370's startup (@@CRT0)
 * calls this main, which calls the Pascal main program, PASMAIN; its end
 * returns here, and exit closes the files. */
extern int pasmain(int argc, char **argv) __asm__("PASMAIN");

int main(int argc, char **argv)
{
    return pasmain(argc, argv);
}

/* The C stack libc370's startup allocates.  Only the run-time runs on it;
 * the Pascal stack is p7_init's. */
int __stklen = 65536;
