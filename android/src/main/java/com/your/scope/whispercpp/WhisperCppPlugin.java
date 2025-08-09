package com.your.scope.whispercpp;

import android.Manifest;
import com.getcapacitor.JSObject;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;
import com.getcapacitor.annotation.Permission;

@CapacitorPlugin(
    name = "WhisperCpp",
    permissions = { @Permission(strings = { Manifest.permission.RECORD_AUDIO }, alias = "speechRecognition") }
)
public class WhisperCppPlugin extends Plugin {

    @PluginMethod
    public void initContext(PluginCall call) {
        call.unimplemented("Not yet implemented on Android");
    }

    @PluginMethod
    public void releaseContext(PluginCall call) {
        call.unimplemented("Not yet implemented on Android");
    }

    @PluginMethod
    public void releaseAllContexts(PluginCall call) {
        call.unimplemented("Not yet implemented on Android");
    }

    @PluginMethod
    public void transcribeFile(PluginCall call) {
        call.unimplemented("Not yet implemented on Android");
    }

    @PluginMethod
    public void transcribeData(PluginCall call) {
        call.unimplemented("Not yet implemented on Android");
    }

    @PluginMethod
    public void startRealtimeTranscribe(PluginCall call) {
        call.unimplemented("Not yet implemented on Android");
    }

    @PluginMethod
    public void abortTranscribe(PluginCall call) {
        call.unimplemented("Not yet implemented on Android");
    }

    @PluginMethod
    public void bench(PluginCall call) {
        call.unimplemented("Not yet implemented on Android");
    }

    @PluginMethod
    public void initVadContext(PluginCall call) {
        call.unimplemented("Not yet implemented on Android");
    }

    @PluginMethod
    public void releaseVadContext(PluginCall call) {
        call.unimplemented("Not yet implemented on Android");
    }

    @PluginMethod
    public void releaseAllVadContexts(PluginCall call) {
        call.unimplemented("Not yet implemented on Android");
    }

    @PluginMethod
    public void vadDetectSpeech(PluginCall call) {
        call.unimplemented("Not yet implemented on Android");
    }

    @PluginMethod
    public void vadDetectSpeechFile(PluginCall call) {
        call.unimplemented("Not yet implemented on Android");
    }

    @PluginMethod
    public void toggleNativeLog(PluginCall call) {
        call.resolve(new JSObject());
    }
}


