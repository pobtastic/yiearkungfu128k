# Copyright 2026 Paul Maddern (paul@arcadegeek.co.uk)
import art
import sys
import os

YIEARKUNGFU128K_HOME = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
Y128_SKOOL = '{}/sources/y128.skool'.format(YIEARKUNGFU128K_HOME)

SKOOLKIT_HOME = os.environ.get('SKOOLKIT_HOME')
SKOOLKIT_TOOLS = "{}/tools".format(SKOOLKIT_HOME)
if SKOOLKIT_HOME:
    if not os.path.isdir(SKOOLKIT_HOME):
        sys.stderr.write('SKOOLKIT_HOME={}: directory not found\n'.format(SKOOLKIT_HOME))
        sys.exit(1)
    sys.path.insert(0, SKOOLKIT_HOME)
    from skoolkit import skool2asm, skool2html
else:
    try:
        from skoolkit import skool2asm, skool2html
    except ImportError:
        sys.stderr.write('Error: SKOOLKIT_HOME is not set, and SkoolKit is not installed\n')
        sys.exit(1)

sys.stderr.write("Found SkoolKit in {}\n".format(skool2html.PACKAGE_DIR))

def run_skool2asm():
    skool2asm.main(['-H'] + sys.argv[1:] + [Y128_SKOOL])

def run_skool2html():
    options = "-c Config/InitModule={}:publish -d {}/build/html".format(SKOOLKIT_TOOLS, YIEARKUNGFU128K_HOME)
    art.tprint("Yie Ar Kung-Fu 128K")
    hex = '-H --ini ListRefs=2 -c Config/GameDir=yiearkungfu128k --var pub=2'
    dec = '-D --ini ListRefs=2 -c Config/GameDir=yiearkungfu128k/dec --var pub=4'
    skool2html.main(options.split() + hex.split() + sys.argv[1:] + [Y128_SKOOL])
    skool2html.main(options.split() + dec.split() + sys.argv[1:] + [Y128_SKOOL])
