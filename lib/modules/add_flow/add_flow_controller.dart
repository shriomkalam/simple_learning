import 'dart:io';

// import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:simple_learning/models/subCategoryModel.dart';
// import 'package:video_player/video_player.dart';
// import 'package:staffin/app/global.dart';
// import 'package:staffin/app/routes/app_pages.dart';

import '../../global.dart';
import '../employees/add_employee/add_employee_page1.dart';

class AddFlowController extends GetxController {
  final getStorge = GetStorage();
  var token = "";
  // late VideoPlayerController _videoController;
  SubCategory _subCategory = SubCategory().obs();

  // Video Data
  String _videoPath = "";
  String _videoName = "";
  int _videoSize = 0;
  // Video Data
  String _imagePath = "";
  String _imageName = "";
  int _imageSize = 0;

  SubCategory get getSubCategory => _subCategory;
  // VideoPlayerController get getVideoController => _videoController;
  // Video getter's
  String get getVideoPath => _videoPath;
  String get getVideoName => _videoName;
  int get getVideoSize => _videoSize;

  // Image getter's
  String get getImagePath => _imagePath;
  String get getImageName => _imageName;
  int get getImageSize => _imageSize;

  // Audio player

  bool _isAudioPlaying = false;
  // AudioPlayer audioPlayer = AudioPlayer();

  playAudioFromLocalStorage(path) async {
    // await audioPlayer.setSourceUrl(path, locale);
    // await audioPlayer.play(DeviceFileSource(path));
    update();
    // if (response == 1) {
    //   // success

    // } else {
    //   print('Some error occured in playing from storage!');
    // }
  }

  // pauseAudio() async {
  //   await audioPlayer.pause();
  //   update();
  //   // if (response == 1) {
  //   //   // success

  //   // } else {
  //   //   print('Some error occured in pausing');
  //   // }
  // }

  // stopAudio() async {
  //   await audioPlayer.stop();
  //   update();
  //   // if (response == 1) {
  //   //   // success

  //   // } else {
  //   //   print('Some error occured in stopping');
  //   // }
  // }

  // resumeAudio() async {
  //   await audioPlayer.resume();
  //   update();
  //   // if (response == 1) {
  //   //   // success

  //   // } else {
  //   //   print('Some error occured in resuming');
  //   // }
  // }

  void currentCategory(SubCategory subCategory) {
    _subCategory = subCategory;
    update();
  }

  @override
  void dispose() {
    // _videoController.dispose();
    super.dispose();
  }

  void playVideo(String vid, String fileName, int fileSize) {
    _videoPath = vid;
    _videoName = fileName;
    _videoSize = fileSize;
    // _videoController = VideoPlayerController.file(File(_videoPath));

    // _videoController = VideoPlayerController.network(
    //     "https://indiatodaylive.akamaized.net/hls/live/2014320/indiatoday/indiatodaylive/live_720p/chunks.m3u8");

    // English
    // https://liveprodapnortheast.akamaized.net/ap1/Channel-APTVqvs-AWS-Tokyo-2/Source-APTVqvs-10000-1-swyg20-BP-HD-5-Y6282hwqf3C7_live.m3u8
    // Hindi
    // https://indiatodaylive.akamaized.net/hls/live/2014320/indiatoday/indiatodaylive/live_720p/chunks.m3u8

    // _videoController.addListener(() {
    //   update();
    // });
    // _videoController.setLooping(true);
    // _videoController.initialize().then((_) => update());
    // _videoController.play();
  }

  void playImage(String imgPath, String fileName, int fileSize) {
    _imageName = fileName;
    _imagePath = imgPath;
    _imageSize = fileSize;
    update();
  }

  @override
  void onInit() {
    super.onInit();
    token = getStorge.read("token");
    update();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
