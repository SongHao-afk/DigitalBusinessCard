enum ScanMode { smartCapture, paperCard, qrCode }

int getScanModeIndex(ScanMode mode) {
  switch (mode) {
    case ScanMode.smartCapture:
      return 0;
    case ScanMode.paperCard:
      return 1;
    case ScanMode.qrCode:
      return 2;
  }
}