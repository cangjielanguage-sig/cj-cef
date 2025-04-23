package cef.ffi

/// Implement this structure to handle audio events.
@C
public struct _cef_audio_handler_t {
    ///
    /// Base structure.
    ///cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called on the UI thread to allow configuration of audio stream parameters.
    /// Return true (1) to proceed with audio stream capture, or false (0) to
    /// cancel it. All members of |params| can optionally be configured here, but
    /// they are also pre-filled with some sensible defaults.
    ///
    // int(CEF_CALLBACK* get_audio_parameters)(struct _cef_audio_handler_t* self,
    //                                         struct _cef_browser_t* browser,
    //                                         cef_audio_parameters_t* params);
    public var get_audio_parameters: CFunc<(self: CPointer<_cef_audio_handler_t>, browser: CPointer<cef_browser_t>,
        params: CPointer<cef_audio_parameters_t>) -> Int32> = CFunc<(CPointer<_cef_audio_handler_t>, CPointer<cef_browser_t>,
            CPointer<cef_audio_parameters_t>) -> Int32>(CPointer<Int32>())

    ///
    /// Called on a browser audio capture thread when the browser starts streaming
    /// audio. OnAudioStreamStopped will always be called after
    /// OnAudioStreamStarted; both functions may be called multiple times for the
    /// same browser. |params| contains the audio parameters like sample rate and
    /// channel layout. |channels| is the number of channels.
    ///
    // void(CEF_CALLBACK* on_audio_stream_started)(
    //     struct _cef_audio_handler_t* self,
    //     struct _cef_browser_t* browser,
    //     const cef_audio_parameters_t* params,
    //     int channels);
    public var on_audio_stream_started: CFunc<(self: CPointer<_cef_audio_handler_t>, browser: CPointer<cef_browser_t>,
        params: CPointer<cef_audio_parameters_t>, channels: Int32) -> Unit> = CFunc<(self: CPointer<_cef_audio_handler_t>,
            browser: CPointer<cef_browser_t>, params: CPointer<cef_audio_parameters_t>, channels: Int32) -> Unit>(
        CPointer<Int32>())
    ///
    /// Called on the audio stream thread when a PCM packet is received for the
    /// stream. |data| is an array representing the raw PCM data as a floating
    /// point type, i.e. 4-byte value(s). |frames| is the number of frames in the
    /// PCM packet. |pts| is the presentation timestamp (in milliseconds since the
    /// Unix Epoch) and represents the time at which the decompressed packet
    /// should be presented to the user. Based on |frames| and the
    /// |channel_layout| value passed to OnAudioStreamStarted you can calculate
    /// the size of the |data| array in bytes.
    ///
    // void(CEF_CALLBACK* on_audio_stream_packet)(struct _cef_audio_handler_t* self,
    //                                            struct _cef_browser_t* browser,
    //                                            const float** data,
    //                                            int frames,
    //                                            int64_t pts);
    public var on_audio_stream_packet: CFunc<(self: CPointer<_cef_audio_handler_t>, browser: CPointer<cef_browser_t>,
        data: CPointer<CPointer<Float64>>, frames: Int32, pts: Int64) -> Unit> = CFunc<(self: CPointer<_cef_audio_handler_t>,
            browser: CPointer<cef_browser_t>, data: CPointer<CPointer<Float64>>, frames: Int32, pts: Int64) -> Unit>(
        CPointer<Int32>())
    ///
    /// Called on the UI thread when the stream has stopped. OnAudioSteamStopped
    /// will always be called after OnAudioStreamStarted; both functions may be
    /// called multiple times for the same stream.
    ///
    // void(CEF_CALLBACK* on_audio_stream_stopped)(struct _cef_audio_handler_t* self,
    //                                             struct _cef_browser_t* browser);
    public var on_audio_stream_stopped: CFunc<(self: CPointer<_cef_audio_handler_t>, browser: CPointer<cef_browser_t>) -> Unit> = CFunc<(self: CPointer<_cef_audio_handler_t>,
            browser: CPointer<cef_browser_t>) -> Unit>(CPointer<Int32>())
    ///
    /// Called on the UI or audio stream thread when an error occurred. During the
    /// stream creation phase this callback will be called on the UI thread while
    /// in the capturing phase it will be called on the audio stream thread. The
    /// stream will be stopped immediately.
    ///
    // void(CEF_CALLBACK* on_audio_stream_error)(struct _cef_audio_handler_t* self,
    //                                           struct _cef_browser_t* browser,
    //                                           const cef_string_t* message);
    public var on_audio_stream_error: CFunc<(self: CPointer<_cef_audio_handler_t>, browser: CPointer<cef_browser_t>,
        message: CPointer<cef_string_t>) -> Unit> = CFunc<(self: CPointer<_cef_audio_handler_t>, browser: CPointer<cef_browser_t>,
            message: CPointer<cef_string_t>) -> Unit>(CPointer<Int32>())
}

public type cef_audio_handler_t = _cef_audio_handler_t
