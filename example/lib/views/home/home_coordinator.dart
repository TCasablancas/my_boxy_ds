import 'package:example/common/navigation_service.dart';
import 'package:example/views/tags/all_tags_view.dart';
import 'package:flutter/widgets.dart';

import '../buttons/square_buttons.dart';
import '../buttons/camera_test_view.dart';
import '../containers/containers_view.dart';
import '../tiles/cart_item_tile_view.dart';
import '../cards/cart_card_view.dart';
import 'home_destination.dart';
import '../buttons/address_button_view.dart';
import '../carousels/onboarding_type_carousel_view.dart';

class HomeCoordinator {
  final NavigationService _navigationService;

  HomeCoordinator({
    NavigationService? navigationService,
  }) : _navigationService = navigationService ?? NavigationService.instance;

  Future<void> navigate(String path) {
    final destination = HomeDestination.fromPath(path);
    return _navigationService.push<void>(
      switch (destination) {
        HomeDestination.containers => const CheckoutTileContainerView(),
        HomeDestination.squareButtons => const SquareButtons(),
        HomeDestination.addressButtons => const AddressButtonView(),
        HomeDestination.cameraTest => const CameraTestView(),
        HomeDestination.checkoutTileContainer => const CheckoutTileContainerView(),
        HomeDestination.cartItemTile => const CartItemTileView(),
        HomeDestination.cartCard => const CartCardView(),
        HomeDestination.onboardingCaroulsel => const OnboardingTypeCarouselView(),
        HomeDestination.allTags => const AllTagsView(),
      },
      settings: RouteSettings(name: destination.path),
    );
  }
}
