enum HomeDestination {
  containers('/containers'),
  addressButtons('/buttons/address'),
  squareButtons('/buttons/square'),
  cameraTest('/buttons/camera-test'),
  checkoutTileContainer('/containers/checkout'),
  cartItemTile('/tiles/cart-item'),
  cartCard('/cards/cart'),
  onboardingCaroulsel('/carousels/onboarding'),
  allTags('/tags/all');

  const HomeDestination(this.path);

  final String path;

  static HomeDestination fromPath(String path) {
    return switch (path) {
      '/containers' => containers,
      '/buttons/square' => squareButtons,
      '/buttons/address' => addressButtons,
      '/buttons/camera-test' => cameraTest,
      '/containers/checkout' => checkoutTileContainer,
      '/tiles/cart-item' => cartItemTile,
      '/cards/cart' => cartCard,
      '/carousels/onboarding' => onboardingCaroulsel,
      '/tags/all' => allTags,
      _ => throw ArgumentError.value(
          path,
          'path',
          'Unsupported home destination',
        ),
    };
  }
}
