import { Platform } from 'react-native';

export const AppConfig = {
  primaryAppId:
    Platform.OS === 'android'
      ? 'ANDROID_PRIMARY_APP_ID'
      : Platform.OS === 'ios'
        ? 'IOS_PRIMARY_APP_ID'
        : '',

  secondaryAppId:
    Platform.OS === 'android'
      ? 'ANDROID_SECONDARY_APP_ID'
      : Platform.OS === 'ios'
        ? 'IOS_SECONDARY_APP_ID'
        : '',
};

export interface LaunchConfig {
  primaryAppId?: string;
  secondaryAppId?: string;
}

/**
 * App IDs passed at launch override the ones above, so the example can run against any
 * environment without editing this file. An empty secondary ID is kept as "".
 */
export const applyLaunchConfig = ({ primaryAppId, secondaryAppId }: LaunchConfig) => {
  if (primaryAppId) {
    AppConfig.primaryAppId = primaryAppId;
  }
  if (secondaryAppId !== undefined) {
    AppConfig.secondaryAppId = secondaryAppId;
  }
};
