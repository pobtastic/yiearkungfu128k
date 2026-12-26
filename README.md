Yie Ar Kung-Fu 128K disassembly
===============================

A disassembly of the [Spectrum](https://en.wikipedia.org/wiki/ZX_Spectrum)
version of [Yie Ar Kung-Fu 128K](https://en.wikipedia.org/wiki/Yie_Ar_Kung-Fu), created
using [SkoolKit](https://skoolkit.ca).

This is the 128K version of the game. The 48K version has
[its own disassembly](https://skoolkit.arcadegeek.co.uk/yiearkungfu/).

Decide which number base you prefer and then click the corresponding link below
to browse the latest release:

* [Yie Ar Kung-Fu 128K disassembly](https://pobtastic.github.io/yiearkungfu128k/) (hexadecimal; mirror [here](https://skoolkit.arcadegeek.co.uk/yiearkungfu128k/))
* [Yie Ar Kung-Fu 128K disassembly](https://pobtastic.github.io/yiearkungfu128k/dec/) (decimal; mirror [here](https://skoolkit.arcadegeek.co.uk/yiearkungfu128k/dec/))

To build the current development version of the disassembly, first obtain
[SkoolKit](https://github.com/skoolkid/skoolkit). Then:

    $ skool2html.py -H sources/y128.skool

This builds the hexadecimal version. For decimal, use `-D` instead of `-H`.

To build an assembly language source file that can be fed to an assembler:

    $ skool2asm.py -H sources/y128.skool > y128.asm

Disclaimer
----------

You will need to own the original game in order to disassemble the game code.

1986 [Imagine Software](https://en.wikipedia.org/wiki/Imagine_Software)
