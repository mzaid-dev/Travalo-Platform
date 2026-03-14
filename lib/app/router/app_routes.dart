enum AppRoutes {

  splash(name: 'splash', path: '/'),
  onboarding(name: 'onboarding', path: '/onboarding'),
  auth(name: 'auth', path: '/auth'),
  signup(name: 'signup', path: '/auth/signup'),
  dashboard(name: 'dashboard', path: '/dashboard'),
  test(name: 'test', path: '/test'),
  home(name:'home',path:'/home'),
  explore(name: 'explore', path: '/explore'),
  saved(name: 'saved', path: '/saved'),
  profile(name:'profile',path:'/profile'),
  routePlanner(name: 'routePlanner', path: '/route-planner'),
  liveTracking(name: 'liveTracking', path: '/live-tracking'),
  fareEstimation(name: 'fareEstimation', path: '/fare-estimation'),
  transportDetails(name: 'transportDetails', path: '/transport-details'),
  savedItems(name: 'savedItems', path: '/profile/saved-items'),
  manageAlerts(name: 'manageAlerts', path: '/profile/manage-alerts'),
  helpCenter(name: 'helpCenter', path: '/profile/help-center'),
  chatSupport(name: 'chatSupport', path: '/profile/chat-support'),
  notifications(name: 'notifications', path: '/notifications'),
  editProfile(name: 'editProfile', path: '/profile/edit');



  const AppRoutes({
    required this.name,
    required this.path,
  });

  final String name;
  final String path;
}