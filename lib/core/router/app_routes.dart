abstract final class AppRoutes {
  static const disclaimer = '/disclaimer';
  static const onboarding = '/onboarding';
  static const welcome = '/welcome';
  static const placement = '/placement';
  static const learn = '/learn';
  static const daily = '/daily';
  static const replay = '/replay';
  static const profile = '/profile';
  static const review = '/review';
  static const reviewSession = '/review/session';
  static const dailyRun = '/daily/run';
  static const gallery = '/dev/gallery';
  static const chartDrill = '/dev/chart-drill';
  static const galleryOffline = '/dev/gallery/offline';

  static String module(String moduleId) => '/learn/module/$moduleId';
  static String mastery(String moduleId) => '/learn/module/$moduleId/mastery';
  static String moduleComplete(String moduleId) =>
      '/learn/module/$moduleId/complete';
  static String lesson(String lessonId) => '/lesson/$lessonId';
  static String replaySession(String seed) => '/replay/session/$seed';
  static String capstoneTip(int index) => '/capstone/tips/$index';
  static String legal(String doc) => '/profile/legal/$doc';
}
