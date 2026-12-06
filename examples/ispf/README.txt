An ISPF dialog in Pascal
========================

ISPF's dialog services are a call interface, and pasc370 can make the
call.  PASCHI is a small dialog: a panel with a name field, a greeting
written back by the Pascal program, the name kept in the user's ISPF
profile from one run to the next.  It was built and run on TK5 Update
6, under the ISPF 2.2 TK5 ships (ISP.V2R2M0.*).

  paschi.pas   the dialog
  ispl.asm     ISPL: ISPLINK for a fortran call
  paschi.pnl   the panel, PASCHI
  build.jcl    the job: the panel, the load library, ISPL, PASCLG
  mkjob.py     makes build.jcl from the other three

The program
-----------

(*$E+*) turns on the era's extensions, and a function declared
fortran is called by OS linkage: R1 on a list of the arguments'
addresses, the last marked X'80', which is what ISPLINK wants.
VDEFINE ties two Pascal variables to the panel's fields, DISPLAY shows
the panel until END (return code 8), and VGET and VPUT keep the name in
the profile.

The glue
--------

pasc370 takes a fortran function's integer result from R0, FORTRAN's
convention; ISPLINK leaves its return code in R15.  External names are
eight characters, with no aliasing, and a Pascal function has one
parameter list, so ISPL gives one entry for each number of arguments a
program declares (ISPL2 .. ISPL6), all one routine: it calls ISPLINK
with the caller's R1 and copies R15 to R0.

Building and running it
-----------------------

PASCLG must be in a PROCLIB (docs/INSTALL-MVS.txt).  The job is for
HERC01; for another user, change the name throughout.  Submit
build.jcl: it writes the panel into HERC01.ISP.PLIB, makes
HERC01.PASCISP.LOAD if it is not there, assembles ISPL, and compiles
and links PASCHI into it, with ISPLINK from ISP.V2R2M0.LLIB.

The panel goes in HERC01.ISP.PLIB because TK5's ISPF holds ISPPLIB
open, so it cannot be allocated again inside ISPF, and LIBDEF is not
there yet; HERC01.ISP.PLIB is first in ISPPLIB at logon.

Then, in ISPF, option 6:

    CALL 'HERC01.PASCISP.LOAD(PASCHI)'

Type a name and press ENTER:

    -------------------------  PASCAL AND ISPF  ---------------------------
    COMMAND ===>

      A dialog written in Pascal, compiled on MVS by PASC370.

      Your name ===> MVS PROGRAMMER

       Hello, MVS PROGRAMMER.

      Press ENTER to be greeted, END to leave.

END (PF3) leaves.  Call it again and the name is already in the field.

Two notes on the job.  Its INCLUDE cards stand alone in LKED.SYSIN:
PASCLG reaches SYSIN through DDNAME=, and MVS drops anything
concatenated to a DDNAME reference.  And GO is skipped
(COND.GO=(0,LE)): the dialog runs under ISPF, not in batch.
