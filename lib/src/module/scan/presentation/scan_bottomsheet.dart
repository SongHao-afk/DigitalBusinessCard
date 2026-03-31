import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../generated/assets.gen.dart';
import '../../../../generated/colors.gen.dart';
import '../../../common/constants/ui_const.dart';
import '../../../common/extension/context_x.dart';
import '../../../common/utils/app_dialog_helper.dart';
import '../../../common/utils/getit_utils.dart';
import '../../../common/utils/logger.dart';
import '../../../common/widgets/app_button.dart';
import '../../../common/widgets/app_cupertino_dialog.dart';
import '../../../common/widgets/app_text.dart';
import '../../home/cubit/home_cubit.dart';
import '../cubit/scan_cubit.dart';
import 'scan_mode.dart';

part 'widgets/scan_mode_button.dart';

class ScanBottomSheet extends StatelessWidget {
  const ScanBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context) => ScanCubit(), child: ScanBody());
  }
}

class ScanBody extends StatefulWidget {
  const ScanBody({super.key});
  @override
  State<ScanBody> createState() => _ScanBodyState();
}

class _ScanBodyState extends State<ScanBody> {
  CameraController? _cameraController;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _requestCameraPermission();
    });
  }

  Future<void> _initializeCamera() async {
    final cameras = await availableCameras();
    if (cameras.isEmpty) {
      logger.w('No camera found');
      return;
    }
    final rearCamera = cameras.firstWhere(
      (camera) => camera.lensDirection == CameraLensDirection.back,
    );
    _cameraController = CameraController(
      rearCamera,
      ResolutionPreset.high,
      enableAudio: false,
    );
    await _cameraController?.initialize();
  }

  Future<void> _toggleFlash({required bool value}) async {
    context.read<ScanCubit>().toggleFlash(value);

    await _cameraController?.setFlashMode(
      value ? FlashMode.torch : FlashMode.off,
    );

    if (mounted) setState(() {});
  }

  Future<void> _requestCameraPermission() async {
    var status = await Permission.camera.status;

    if (status.isGranted || status.isLimited) {
      setState(() => context.read<ScanCubit>().setCameraAccepted(true));
    } else if (status.isPermanentlyDenied || status.isRestricted) {
      _showCameraRequestPopup();
    } else {
      status = await Permission.camera.request();
      if (status.isGranted || status.isLimited) {
        setState(() => context.read<ScanCubit>().setCameraAccepted(true));
      } else {
        _showCameraRequestPopup();
      }
    }
  }

  void _showCameraRequestPopup() {
    dialogHelpers.show(
      context,
      child: AppCupertinoDialog(
        title: context.s.camera_access_needed,
        content: context.s.please_enable_camera_access,
        submitButtonTitle: context.s.open_settings,
        onConfirm: () async {
          await Future.delayed(Duration(milliseconds: 100));
          openAppSettings();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 16.h,
        ).copyWith(top: 40.h),
        child: BlocBuilder<ScanCubit, ScanState>(
          builder: (context, state) {
            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: Icon(Icons.close, color: Colors.white, size: 28.w),
                      onPressed: () {
                        Navigator.of(context).pop();
                        getIt<HomeCubit>().setTabIndex(0);
                      },
                    ),
                    AppButton(
                      width: 160,
                      height: 40,
                      title: context.s.enter_manually,
                      style: AppButtonStyle(
                        backgroundColor: Colors.white,
                        textColor: Colors.black,
                        radius: 50.r,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      prefixIcon: Icon(
                        Icons.edit,
                        color: Colors.black,
                        size: 18.sp,
                      ),
                      onPressed: () {
                        //TODO: Enter contact information manually
                      },
                    ),
                  ],
                ),
                AppText(
                  context.s.scan_contact_information,
                  textColor: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  padding: EdgeInsets.only(top: 24.h, bottom: 8.h),
                ),
                AppText(
                  context.s.scan_any_qr_code,
                  textColor: Colors.white70,
                  fontSize: 14,
                ),
                // Viewfinder
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 24.h,
                    ),
                    child: Assets.images.imgFrame.image(fit: BoxFit.contain),
                  ),
                ),

                if (!state.isCameraAccepted) _permissionBanner(),

                _scanModesButton(),
                _bottomControls(),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _permissionBanner() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: ColorName.whiteFBE,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Icon(Icons.cancel, color: Colors.black, size: 18.w),
          SizedBox(width: 8.w),
          Expanded(
            child: AppText(
              context.s.camera_access_not_granted,
              textColor: Colors.black,
              fontSize: 14,
              fontWeight: FontWeight.w500,
              textAlign: TextAlign.left,
            ),
          ),
          SizedBox(width: 8.w),
          AppButton(
            width: 80,
            height: 36,
            title: context.s.settings,
            style: AppButtonStyle(
              backgroundColor: Colors.black,
              textColor: Colors.white,
              radius: 8.r,
              fontSize: 12,
            ),
            onPressed: _requestCameraPermission,
          ),
        ],
      ),
    );
  }

  Widget _scanModesButton() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 24.h),
      child: BlocBuilder<ScanCubit, ScanState>(
        builder: (context, state) {
          return Row(
            children: [
              Expanded(
                child: ScanModeButton(
                  icon: Icons.auto_awesome,
                  label: context.s.smart_capture,
                  isSelected: state.scanMode == ScanMode.smartCapture,
                  onTap: () {
                    context.read<ScanCubit>().selectScanMode(
                      ScanMode.smartCapture,
                    );
                  },
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: ScanModeButton(
                  icon: Icons.badge,
                  label: context.s.paper_card,
                  isSelected: state.scanMode == ScanMode.paperCard,
                  onTap: () {
                    context.read<ScanCubit>().selectScanMode(
                      ScanMode.paperCard,
                    );
                  },
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: ScanModeButton(
                  icon: Icons.qr_code_scanner,
                  label: context.s.qr_code,
                  isSelected: state.scanMode == ScanMode.qrCode,
                  onTap: () {
                    context.read<ScanCubit>().selectScanMode(ScanMode.qrCode);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _bottomControls() {
    return BlocBuilder<ScanCubit, ScanState>(
      builder: (context, state) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: const BoxDecoration(
                color: ColorName.black22,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.image, color: Colors.white54, size: 28.w),
            ),
            Container(
              width: 72.w,
              height: 72.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: ColorName.black33, width: 6),
              ),
            ),
            GestureDetector(
              onTap: () => _toggleFlash(value: !state.isFlashOn),
              child: Container(
                padding: EdgeInsets.all(12.w),
                decoration: const BoxDecoration(
                  color: ColorName.black22,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.flashlight_on,
                  color: Colors.white,
                  size: 28.w,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
