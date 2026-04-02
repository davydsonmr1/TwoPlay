import { MMKV } from 'react-native-mmkv';

const storage = new MMKV({
  id: 'twoplay-secure-storage',
  encryptionKey: 'TwoPlay_Secure_Key_2026!@#'
});

export const SecureStorage = {
  setAuthToken(token: string): void {
    storage.set('auth.token', token);
  },

  getAuthToken(): string | undefined {
    return storage.getString('auth.token');
  },

  removeAuthToken(): void {
    storage.delete('auth.token');
  },

  setUserProfile(profileData: Record<string, any>): void {
    storage.set('user.profile', JSON.stringify(profileData));
  },

  getUserProfile(): Record<string, any> | null {
    const profileString = storage.getString('user.profile');
    if (!profileString) return null;
    try {
      return JSON.parse(profileString);
    } catch (e) {
      console.error('Error parsing user profile from SecureStorage:', e);
      return null;
    }
  },

  clearAll(): void {
    storage.clearAll();
  }
};
