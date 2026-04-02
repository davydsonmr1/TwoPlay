# ==============================================================================
# PROGUARD RULES - TWOPLAY APP (SECURITY BARE-BONES)
# ==============================================================================

# Mantém as anotações do Facebook e componentes vitais de bridge do React Native
-keep class com.facebook.react.** { *; }
-keep class com.facebook.react.bridge.** { *; }
-keep interface com.facebook.react.bridge.** { *; }
-keep class com.facebook.react.uimanager.** { *; }

# Mantém o Hermes Engine funcional (padrão em versões atuais do RN)
-keep class com.facebook.hermes.reactexecutor.** { *; }
-keep class com.facebook.v8.reactexecutor.** { *; }

# Mantém métodos nativos e funções JNI (Crítico para a Nova Arquitetura e C++ Core)
-keepclasseswithmembernames class * {
    native <methods>;
}

# Impede que a ofuscação distorça bibliotecas de Reflection do RN
-keep class * extends com.facebook.react.bridge.JavaScriptModule { *; }
-keep class * extends com.facebook.react.bridge.NativeModule { *; }
-keepclassmembers,includedescriptorclasses class * { public protected *; }

# ------------------------------------------------------------------------------
# NOTA PARA MANUTENÇÃO:
# Lembre-se de adicionar regras de blindagem específicas abaixo ao integrar libs
# mais complexas no futuro. (ex: Reanimated, MMKV, Firebase, Supabase auth-helpers)
# ------------------------------------------------------------------------------
