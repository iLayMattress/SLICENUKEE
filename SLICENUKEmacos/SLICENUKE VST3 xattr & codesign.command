function prep() {
sudo xattr -cr "$1"
sudo xattr -r -d com.apple.quarantine "$1"
sudo codesign --force --deep --sign - "$1"
}
prep "/Library/Audio/Plug-Ins/VST3/SLICENUKE.vst3"