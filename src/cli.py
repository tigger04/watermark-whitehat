# ABOUTME: Command-line interface for watermark-whitehat
# ABOUTME: Main entry point providing detect, test, and batch commands

"""
Watermark Whitehat CLI

Usage:
    watermark-whitehat detect <image>
    watermark-whitehat test <image> [--output=<dir>] [--suite=<name>]
    watermark-whitehat (-h | --help)
    watermark-whitehat --version

Commands:
    detect  Detect watermarks in an image
    test    Run white-hat test suite against an image

Options:
    -h --help         Show this help message
    --version         Show version
    --output=<dir>    Output directory for results [default: ./results]
    --suite=<name>    Run specific test suite (compression, noise, geometric, format, ai, composite)
"""

import sys


def main() -> int:
    """Main entry point for the CLI."""
    # TODO: Implement argument parsing and command dispatch
    print("watermark-whitehat: not yet implemented")
    return 0


if __name__ == "__main__":
    sys.exit(main())
