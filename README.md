# Watermark Whitehat

A security research toolkit for testing the robustness of AI-generated image watermarks through white-hat transformations.

## Purpose

AI image generators increasingly embed watermarks to identify synthetic content. This project:

1. **Detects** known watermarking systems in images (where locally detectable)
2. **Tests** watermark resilience through common image transformations
3. **Reports** which watermarks survive various degradation scenarios

The goal is to help watermark developers understand vulnerabilities and improve robustness—not to facilitate removal for deceptive purposes.

## Target Watermarking Systems

| System | Developer | Local Detection | Notes |
|--------|-----------|-----------------|-------|
| C2PA/CAI | Adobe, Microsoft, et al. | ✓ Manifest inspection | Cryptographically signed metadata |
| DALL-E | OpenAI | ✓ Metadata extraction | C2PA-based manifest |
| Midjourney | Midjourney | ✓ EXIF/metadata | Embedded in image metadata |
| Stable Signature | Stability AI | ⚠ Partial | Requires model weights for full detection |
| SynthID | Google DeepMind | ✗ API only | Imperceptible; no local detection available |

Focus is on watermarks that can be detected without proprietary API access.

## White-Hat Test Suite

### Lossy Compression
- JPEG quality degradation (95% → 5%)
- WebP compression at varying quality levels
- Multiple re-encoding cycles

### Noise Introduction
- Gaussian noise injection
- Salt-and-pepper noise
- Colour channel noise

### Geometric Transformations
- Dimension reduction (downscaling)
- Cropping and reframing
- Rotation (slight angles to test interpolation)

### AI Enhancement Round-Trip
- Degrade → upscale with AI (Real-ESRGAN, etc.)
- Test if enhancement reconstructs or destroys watermarks

### Format Conversion
- Raster → vector (SVG trace) → raster
- PNG ↔ JPEG ↔ WebP cycles
- Bit depth reduction

### Composite Attacks
- Combinations of the above
- Social media upload simulation (typical platform recompression)

## Requirements

- Python 3.12+
- ImageMagick (for format conversions)
- potrace (for SVG vectorisation)
- See `requirements.txt` for Python dependencies

## Installation

```bash
git clone https://github.com/tigoss/watermark-whitehat.git
cd watermark-whitehat
make install
```

## Usage

```bash
# Detect watermarks in an image
watermark-whitehat detect image.png

# Run full test suite against an image
watermark-whitehat test image.png --output results/

# Run specific test category
watermark-whitehat test image.png --suite compression

# Batch process a directory
watermark-whitehat test samples/ --output results/
```

## Project Structure

```
watermark-whitehat/
├── src/
│   ├── detectors/      # Watermark detection modules
│   ├── transforms/     # Image transformation tests
│   └── reporters/      # Result formatting and output
├── tests/              # Test suite
├── docs/               # Additional documentation
└── samples/            # Sample images (user-provided)
```

## Ethical Guidelines

This tool is for **security research only**. Intended uses:

- Testing watermark robustness for academic research
- Helping watermark developers identify weaknesses
- Understanding the limitations of content provenance systems

**Not intended for:**

- Removing watermarks to misrepresent AI content as human-created
- Bypassing content moderation systems
- Any deceptive or fraudulent purpose

If you discover a significant vulnerability, consider responsible disclosure to the watermark developer before publishing.

## References

- [C2PA Specification](https://c2pa.org/specifications/specifications/1.3/index.html)
- [Content Authenticity Initiative](https://contentauthenticity.org/)
- [Stable Signature Paper](https://arxiv.org/abs/2303.15435)
- [SynthID Overview](https://deepmind.google/technologies/synthid/) (API-only detection)

## Licence

MIT
