#include <jni.h>

extern "C" JNIEXPORT jstring JNICALL
Java_com_your_scope_whispercpp_WhisperCppPlugin_nativeVersion(
        JNIEnv* env,
        jobject /* this */) {
    return env->NewStringUTF("0.1.0-stub");
}


