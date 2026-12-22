# VCamPro 1.0.0-dev1

Theos project scaffold for Dopamine rootless / iOS 17.3.1.

Included: rootless package metadata, PreferenceLoader pane, enable switch, image/video picker UI, looping-video selection label, bundle-ID allowlist field, and GitHub Actions build workflow.

IMPORTANT: this is not a functioning virtual camera yet. The current tweak only loads preferences. Camera frame replacement through AVCaptureVideoDataOutput sample buffers and still-photo handling through AVCapturePhotoOutput are NOT implemented. The Photos picker stores a URL reference only; it does not copy media into a shared readable location. Do not install expecting fake camera output. A green CI build proves compilation/package creation only, not runtime camera compatibility.

Build with Theos: `make package`. Check GitHub Actions artifact `VCamPro-deb` if the workflow succeeds.
