# Implementation Plan

## Overview

This document outlines the phased implementation of watermark-whitehat, a security research toolkit for testing AI image watermark robustness.

## Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                          CLI (cli.py)                           │
│                   detect | test | batch commands                │
└─────────────────────────────────────────────────────────────────┘
                                │
                ┌───────────────┼───────────────┐
                ▼               ▼               ▼
        ┌───────────┐   ┌───────────┐   ┌───────────┐
        │ Detectors │   │Transforms │   │ Reporters │
        └───────────┘   └───────────┘   └───────────┘
              │               │               │
              ▼               ▼               ▼
        ┌─────────────────────────────────────────┐
        │            Core Image Handler           │
        │         (Pillow / OpenCV wrapper)       │
        └─────────────────────────────────────────┘
```

## Phase 1: Foundation (Issues #1-3)

### 1.1 Core Infrastructure
- Set up CLI framework with docopt
- Implement base image loading/saving utilities
- Create detector interface (abstract base class)
- Create transform interface (abstract base class)

### 1.2 First Detector: C2PA
- Integrate c2pa-python library
- Parse and display C2PA manifests
- Extract provenance chain information
- Report watermark presence/absence

### 1.3 Basic Test Runner
- Load image → run detection → apply transform → run detection → compare
- Simple text output of results

## Phase 2: Detectors (Issues #4-6)

### 2.1 EXIF/Metadata Detector
- Extract EXIF data using Pillow
- Identify AI-generator signatures in metadata
- Parse XMP data for additional markers
- Detect Midjourney, DALL-E (non-C2PA), Stable Diffusion markers

### 2.2 Steganographic Analysis (Basic)
- LSB analysis for hidden data patterns
- Statistical analysis for watermark presence indicators
- Note: Full Stable Signature detection requires model weights (out of scope)

### 2.3 Detector Registry
- Plugin architecture for detectors
- Run all detectors on an image
- Aggregate results

## Phase 3: Transforms (Issues #7-11)

### 3.1 Compression Transforms
- JPEG quality sweep (95% down to 5% in steps)
- WebP compression at various levels
- Multiple re-encode cycles
- PNG → JPEG → PNG round-trip

### 3.2 Noise Transforms
- Gaussian noise (configurable sigma)
- Salt-and-pepper noise (configurable density)
- Colour channel independent noise
- Blur (Gaussian, motion)

### 3.3 Geometric Transforms
- Downscaling (configurable factors: 50%, 25%, 10%)
- Cropping (centre, random, edge removal)
- Rotation (1°, 5°, 15°, 45°, 90°)
- Aspect ratio changes

### 3.4 Format Conversion
- Raster → SVG (via potrace) → Raster
- Bit depth reduction (24-bit → 8-bit → 24-bit)
- Colour space conversions (RGB → CMYK → RGB)

### 3.5 AI Enhancement Round-Trip
- Integration with Real-ESRGAN or similar
- Degrade (downscale + compress) → Enhance → Compare
- Optional: configurable external upscaler command

## Phase 4: Test Suites & Reporting (Issues #12-14)

### 4.1 Test Suite Framework
- Define test suites as collections of transforms
- Configurable test parameters
- Composite attacks (chains of transforms)

### 4.2 Social Media Simulation
- Twitter/X compression simulation
- Instagram compression simulation
- Facebook compression simulation
- Research actual platform behaviours

### 4.3 Reporting
- Text/terminal output (default)
- JSON output for programmatic use
- HTML report with before/after images
- Summary statistics (survival rates per watermark type)

## Phase 5: Polish (Issues #15-16)

### 5.1 Batch Processing
- Directory scanning
- Parallel processing
- Progress reporting
- Result aggregation

### 5.2 Documentation & Examples
- Complete CLI documentation
- Example workflows
- Research findings documentation

## Implementation Order

Recommended sequence for development:

1. **Issue #1**: Core infrastructure and CLI skeleton
2. **Issue #2**: C2PA detector (most straightforward)
3. **Issue #3**: Basic test runner (minimal viable product)
4. **Issue #4**: EXIF/metadata detector
5. **Issue #7**: Compression transforms
6. **Issue #8**: Noise transforms
7. **Issue #9**: Geometric transforms
8. **Issue #12**: Test suite framework
9. **Issue #13**: Text and JSON reporters
10. **Issue #10**: Format conversion transforms
11. **Issue #5**: Steganographic analysis
12. **Issue #14**: HTML reporter
13. **Issue #6**: Detector registry
14. **Issue #11**: AI enhancement integration
15. **Issue #15**: Batch processing
16. **Issue #16**: Documentation

## Dependencies

### Required (Python packages)
- `c2pa-python` - C2PA manifest reading
- `Pillow` - Image manipulation
- `opencv-python` - Advanced image processing
- `docopt` - CLI argument parsing

### Required (System)
- ImageMagick - Format conversions
- potrace - Raster to vector conversion

### Optional
- Real-ESRGAN - AI upscaling (user-installed)

## Testing Strategy

Each component requires:
1. Unit tests for individual functions
2. Integration tests with sample images
3. End-to-end tests for CLI commands

Sample images needed:
- C2PA-signed image (Adobe Firefly, Microsoft Designer)
- DALL-E generated image
- Midjourney generated image
- Stable Diffusion image
- Control image (no watermarks)

## Success Criteria

MVP (Minimum Viable Product):
- [ ] Detect C2PA watermarks
- [ ] Detect EXIF/metadata markers
- [ ] Run compression test suite
- [ ] Report which watermarks survive

Full Release:
- [ ] All detectors implemented
- [ ] All transform suites implemented
- [ ] HTML reporting with visualisation
- [ ] Batch processing
- [ ] Comprehensive documentation
