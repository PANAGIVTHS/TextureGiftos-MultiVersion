#!/usr/bin/env python3
"""Old name for: python tools/build_pack.py --weapon mod:item

Kept so existing commands keep working; takes the same options.
"""
import sys

from build_pack import main

if __name__ == '__main__':
    if not any(arg.startswith('--weapon') or arg in ('-h', '--help') for arg in sys.argv[1:]):
        sys.exit('Give at least one --weapon mod:item or --weapons-file FILE')
    sys.exit(main())
