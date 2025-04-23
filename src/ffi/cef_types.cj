package cef.ffi

// typedef uint32_t cef_color_t;
public type cef_color_t = UInt32

@C
public struct _cef_settings_t {
    // Size of this structure.
    public var size: UIntNative = 0
    public var no_sandbox: Int32 = 0
    public var browser_subprocess_path: cef_string_t = cef_string_t()
    public var framework_dir_path: cef_string_t = cef_string_t()
    public var main_bundle_path: cef_string_t = cef_string_t()
    public var multi_threaded_message_loop: Int32 = 0
    public var external_message_pump: Int32 = 0
    public var windowless_rendering_enabled: Int32 = 0
    public var command_line_args_disabled: Int32 = 0
    public var cache_path: cef_string_t = cef_string_t()
    public var root_cache_path: cef_string_t = cef_string_t()
    public var persist_session_cookies: Int32 = 0
    public var user_agent: cef_string_t = cef_string_t()
    public var user_agent_product: cef_string_t = cef_string_t()
    public var locale: cef_string_t = cef_string_t()
    public var log_file: cef_string_t = cef_string_t()
    public var log_severity: Int32 = 0
    public var log_items: Int32 = 0
    public var javascript_flags: cef_string_t = cef_string_t()
    public var resources_dir_path: cef_string_t = cef_string_t()
    public var locales_dir_path: cef_string_t = cef_string_t()
    public var remote_debugging_port: Int32 = 0
    public var uncaught_exception_stack_size: Int32 = 0
    public var background_color: cef_color_t = 0
    public var accept_language_list: cef_string_t = cef_string_t()
    public var cookieable_schemes_list: cef_string_t = cef_string_t()
    public var cookieable_schemes_exclude_defaults: Int32 = 0
    public var chrome_policy_id: cef_string_t = cef_string_t()
    public var chrome_app_icon_id: Int32 = 0
   // #if defined(OS_POSIX) && !defined(OS_ANDROID)
    // public var disable_signal_handlers = 0
    // #endif
}

public type cef_settings_t = _cef_settings_t

// cef_state_t>>>>>>>>>>>>>>>>----------------------------------
// Use the default state for the setting.
public const cef_state_t_STATE_DEFAULT: cef_state_t = 0
// Enable or allow the setting.
public const cef_state_t_STATE_ENABLED: cef_state_t = 1
// Disable or disallow the setting.
public const cef_state_t_STATE_DISABLED: cef_state_t = 2
// Represents the state of a setting.

public type cef_state_t = UInt32
// cef_state_t<<<<<<<<<<<<<<----------------------------------

/// Browser initialization settings. Specify NULL or 0 to get the recommended
/// default values. The consequences of using custom values may not be well
/// tested. Many of these and other settings can also configured using command-
/// line switches.
@C
public struct _cef_browser_settings_t {
    /// Size of this structure.
    //   size_t size;
    public var size: UIntNative = 0

    /// The maximum rate in frames per second (fps) that CefRenderHandler::OnPaint
    /// will be called for a windowless browser. The actual fps may be lower if
    /// the browser cannot generate frames at the requested rate. The minimum
    /// value is 1 and the maximum value is 60 (default 30). This value can also
    /// be changed dynamically via CefBrowserHost::SetWindowlessFrameRate.
    /// int windowless_frame_rate;
    public var windowless_frame_rate: Int32 = 0

    /// BEGIN values that map to WebPreferences settings.

    ///
    /// Font settings.
    ///
    //   cef_string_t standard_font_family;
    //   cef_string_t fixed_font_family;
    //   cef_string_t serif_font_family;
    //   cef_string_t sans_serif_font_family;
    //   cef_string_t cursive_font_family;
    //   cef_string_t fantasy_font_family;
    //   int default_font_size;
    //   int default_fixed_font_size;
    //   int minimum_font_size;
    //   int minimum_logical_font_size;

    public var standard_font_family: cef_string_t = cef_string_t()
    public var fixed_font_family: cef_string_t = cef_string_t()
    public var serif_font_family: cef_string_t = cef_string_t()
    public var sans_serif_font_family: cef_string_t = cef_string_t()
    public var cursive_font_family: cef_string_t = cef_string_t()
    public var fantasy_font_family: cef_string_t = cef_string_t()
    public var default_font_size: Int32 = 0
    public var default_fixed_font_size: Int32 = 0
    public var minimum_font_size: Int32 = 0
    public var minimum_logical_font_size: Int32 = 0

    /// Default encoding for Web content. If empty "ISO-8859-1" will be used. Also
    /// configurable using the "default-encoding" command-line switch.
    //   cef_string_t default_encoding;
    public var default_encoding: cef_string_t = cef_string_t()

    /// Controls the loading of fonts from remote sources. Also configurable using
    /// the "disable-remote-fonts" command-line switch.
    /// cef_state_t remote_fonts;
    public var remote_fonts: cef_state_t = cef_state_t_STATE_DEFAULT

    /// Controls whether JavaScript can be executed. Also configurable using the
    /// "disable-javascript" command-line switch.
    /// cef_state_t javascript;
    public var javascript: cef_state_t = cef_state_t_STATE_DEFAULT

    /// Controls whether JavaScript can be used to close windows that were not
    /// opened via JavaScript. JavaScript can still be used to close windows that
    /// were opened via JavaScript or that have no back/forward history. Also
    /// configurable using the "disable-javascript-close-windows" command-line
    /// switch.
    /// cef_state_t javascript_close_windows;
    public var javascript_close_windows: cef_state_t = cef_state_t_STATE_DEFAULT

    /// Controls whether JavaScript can access the clipboard. Also configurable
    /// using the "disable-javascript-access-clipboard" command-line switch.
    /// cef_state_t javascript_access_clipboard;
    public var javascript_access_clipboard: cef_state_t = cef_state_t_STATE_DEFAULT
    ///
    /// Controls whether DOM pasting is supported in the editor via
    /// execCommand("paste"). The |javascript_access_clipboard| setting must also
    /// be enabled. Also configurable using the "disable-javascript-dom-paste"
    /// command-line switch.
    /// cef_state_t javascript_dom_paste;
    public var javascript_dom_paste: cef_state_t = cef_state_t_STATE_DEFAULT

    /// Controls whether image URLs will be loaded from the network. A cached
    /// image will still be rendered if requested. Also configurable using the
    /// "disable-image-loading" command-line switch.
    /// cef_state_t image_loading;
    public var image_loading: cef_state_t = cef_state_t_STATE_DEFAULT
    ///
    /// Controls whether standalone images will be shrunk to fit the page. Also
    /// configurable using the "image-shrink-standalone-to-fit" command-line
    /// switch.
    /// cef_state_t image_shrink_standalone_to_fit;
    public var image_shrink_standalone_to_fit: cef_state_t = cef_state_t_STATE_DEFAULT
    ///
    /// Controls whether text areas can be resized. Also configurable using the
    /// "disable-text-area-resize" command-line switch.
    /// cef_state_t text_area_resize;
    public var text_area_resize: cef_state_t = cef_state_t_STATE_DEFAULT
    ///
    /// Controls whether the tab key can advance focus to links. Also configurable
    /// using the "disable-tab-to-links" command-line switch.
    /// cef_state_t tab_to_links;
    public var tab_to_links: cef_state_t = cef_state_t_STATE_DEFAULT
    ///
    /// Controls whether local storage can be used. Also configurable using the
    /// "disable-local-storage" command-line switch.
    /// cef_state_t local_storage;
    public var local_storage: cef_state_t = cef_state_t_STATE_DEFAULT
    ///
    /// Controls whether databases can be used. Also configurable using the
    /// "disable-databases" command-line switch.
    /// cef_state_t databases;
    public var databases: cef_state_t = cef_state_t_STATE_DEFAULT
    ///
    /// Controls whether WebGL can be used. Note that WebGL requires hardware
    /// support and may not work on all systems even when enabled. Also
    /// configurable using the "disable-webgl" command-line switch.
    /// cef_state_t webgl;
    public var webgl: cef_state_t = cef_state_t_STATE_DEFAULT
    /// END values that map to WebPreferences settings.

    ///
    /// Background color used for the browser before a document is loaded and when
    /// no document color is specified. The alpha component must be either fully
    /// opaque (0xFF) or fully transparent (0x00). If the alpha component is fully
    /// opaque then the RGB components will be used as the background color. If
    /// the alpha component is fully transparent for a windowed browser then the
    /// CefSettings.background_color value will be used. If the alpha component is
    /// fully transparent for a windowless (off-screen) browser then transparent
    /// painting will be enabled.
    /// cef_color_t background_color;
    public var background_color: cef_color_t = 0;
    ///
    /// Controls whether the Chrome status bubble will be used. Only supported
    /// with Chrome style. For details about the status bubble see
    /// https://www.chromium.org/user-experience/status-bubble/
    /// cef_state_t chrome_status_bubble;
    public var chrome_status_bubble: cef_state_t = 0;

    /// Controls whether the Chrome zoom bubble will be shown when zooming. Only
    /// supported with Chrome style.
    /// cef_state_t chrome_zoom_bubble;
    public var chrome_zoom_bubble: cef_state_t = 0;
}

public type cef_browser_settings_t = _cef_browser_settings_t

// cef_scale_factor_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_scale_factor_t_SCALE_FACTOR_NONE: cef_scale_factor_t = 0
public const cef_scale_factor_t_SCALE_FACTOR_100P: cef_scale_factor_t = 1
public const cef_scale_factor_t_SCALE_FACTOR_125P: cef_scale_factor_t = 2
public const cef_scale_factor_t_SCALE_FACTOR_133P: cef_scale_factor_t = 3
public const cef_scale_factor_t_SCALE_FACTOR_140P: cef_scale_factor_t = 4
public const cef_scale_factor_t_SCALE_FACTOR_150P: cef_scale_factor_t = 5
public const cef_scale_factor_t_SCALE_FACTOR_180P: cef_scale_factor_t = 6
public const cef_scale_factor_t_SCALE_FACTOR_200P: cef_scale_factor_t = 7
public const cef_scale_factor_t_SCALE_FACTOR_250P: cef_scale_factor_t = 8
public const cef_scale_factor_t_SCALE_FACTOR_300P: cef_scale_factor_t = 9

public type cef_scale_factor_t = UInt32
// cef_scale_factor_t <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_preferences_type_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// Global preferences registered a single time at application startup.
public const cef_preferences_type_t_CEF_PREFERENCES_TYPE_GLOBAL: cef_preferences_type_t = 0
// Request context preferences registered each time a new CefRequestContext
// is created.
public const cef_preferences_type_t_CEF_PREFERENCES_TYPE_REQUEST_CONTEXT: cef_preferences_type_t = 1

public type cef_preferences_type_t = UInt32
// cef_preferences_type_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_value_type_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
/// CEF string maps are a set of key/value string pairs.
/// typedef struct _cef_string_list_t* cef_string_list_t;
public const cef_value_type_t_VTYPE_INVALID: cef_value_type_t = 0
public const cef_value_type_t_VTYPE_NULL: cef_value_type_t = 1
public const cef_value_type_t_VTYPE_BOOL: cef_value_type_t = 2
public const cef_value_type_t_VTYPE_INT: cef_value_type_t = 3
public const cef_value_type_t_VTYPE_DOUBLE: cef_value_type_t = 4
public const cef_value_type_t_VTYPE_STRING: cef_value_type_t = 5
public const cef_value_type_t_VTYPE_BINARY: cef_value_type_t = 6
public const cef_value_type_t_VTYPE_DICTIONARY: cef_value_type_t = 7
public const cef_value_type_t_VTYPE_LIST: cef_value_type_t = 8

public type cef_value_type_t = UInt32
// cef_value_type_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_cert_status_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_cert_status_t_CERT_STATUS_NONE: cef_cert_status_t = 0
public const cef_cert_status_t_CERT_STATUS_COMMON_NAME_INVALID: cef_cert_status_t = 1 << 0
public const cef_cert_status_t_CERT_STATUS_DATE_INVALID: cef_cert_status_t = 1 << 1
public const cef_cert_status_t_CERT_STATUS_AUTHORITY_INVALID: cef_cert_status_t = 1 << 2
// 1 << 3 is reserved for ERR_CERT_CONTAINS_ERRORS (not useful with WinHTTP).
public const cef_cert_status_t_CERT_STATUS_NO_REVOCATION_MECHANISM: cef_cert_status_t = 1 << 4
public const cef_cert_status_t_CERT_STATUS_UNABLE_TO_CHECK_REVOCATION: cef_cert_status_t = 1 << 5
public const cef_cert_status_t_CERT_STATUS_REVOKED: cef_cert_status_t = 1 << 6
public const cef_cert_status_t_CERT_STATUS_INVALID: cef_cert_status_t = 1 << 7
public const cef_cert_status_t_CERT_STATUS_WEAK_SIGNATURE_ALGORITHM: cef_cert_status_t = 1 << 8
// 1 << 9 was used for CERT_STATUS_NOT_IN_DNS
public const cef_cert_status_t_CERT_STATUS_NON_UNIQUE_NAME: cef_cert_status_t = 1 << 10
public const cef_cert_status_t_CERT_STATUS_WEAK_KEY: cef_cert_status_t = 1 << 11
// 1 << 12 was used for CERT_STATUS_WEAK_DH_KEY
public const cef_cert_status_t_CERT_STATUS_PINNED_KEY_MISSING: cef_cert_status_t = 1 << 13
public const cef_cert_status_t_CERT_STATUS_NAME_CONSTRAINT_VIOLATION: cef_cert_status_t = 1 << 14
public const cef_cert_status_t_CERT_STATUS_VALIDITY_TOO_LONG: cef_cert_status_t = 1 << 15
// Bits 16 to 31 are for non-error statuses.
public const cef_cert_status_t_CERT_STATUS_IS_EV: cef_cert_status_t = 1 << 16
public const cef_cert_status_t_CERT_STATUS_REV_CHECKING_ENABLED: cef_cert_status_t = 1 << 17
// Bit 18 was CERT_STATUS_IS_DNSSEC
public const cef_cert_status_t_CERT_STATUS_SHA1_SIGNATURE_PRESENT: cef_cert_status_t = 1 << 19
public const cef_cert_status_t_CERT_STATUS_CT_COMPLIANCE_FAILED: cef_cert_status_t = 1 << 20

// Supported certificate status code values. See net\cert\cert_status_flags.h
// for more information. CERT_STATUS_NONE is new in CEF because we use an
// enum while cert_status_flags.h uses a typedef and static const variables.
public type cef_cert_status_t = UInt32
// cef_cert_status_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_ssl_version_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_ssl_version_t_SSL_CONNECTION_VERSION_UNKNOWN: cef_ssl_version_t = 0
public const cef_ssl_version_t_SSL_CONNECTION_VERSION_SSL2: cef_ssl_version_t = 1
public const cef_ssl_version_t_SSL_CONNECTION_VERSION_SSL3: cef_ssl_version_t = 2
public const cef_ssl_version_t_SSL_CONNECTION_VERSION_TLS1: cef_ssl_version_t = 3
public const cef_ssl_version_t_SSL_CONNECTION_VERSION_TLS1_1: cef_ssl_version_t = 4
public const cef_ssl_version_t_SSL_CONNECTION_VERSION_TLS1_2: cef_ssl_version_t = 5
public const cef_ssl_version_t_SSL_CONNECTION_VERSION_TLS1_3: cef_ssl_version_t = 6
public const cef_ssl_version_t_SSL_CONNECTION_VERSION_QUIC: cef_ssl_version_t = 7

// Supported SSL version values. See net/ssl/ssl_connection_status_flags.h
// for more information.
public type cef_ssl_version_t = UInt32
// cef_ssl_version_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_ssl_content_status_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_ssl_content_status_t_SSL_CONTENT_NORMAL_CONTENT: cef_ssl_content_status_t = 0
public const cef_ssl_content_status_t_SSL_CONTENT_DISPLAYED_INSECURE_CONTENT: cef_ssl_content_status_t = 1 << 0
public const cef_ssl_content_status_t_SSL_CONTENT_RAN_INSECURE_CONTENT: cef_ssl_content_status_t = 1 << 1

// Supported SSL content status flags. See content/public/common/ssl_status.h
// for more information.
public type cef_ssl_content_status_t = UInt32
// cef_ssl_content_status_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_zoom_command_t>>>>>>>>>>>>>>-----------------------------------------------------------
public const cef_zoom_command_t_CEF_ZOOM_COMMAND_OUT: cef_zoom_command_t = 0
public const cef_zoom_command_t_CEF_ZOOM_COMMAND_RESET: cef_zoom_command_t = 1
public const cef_zoom_command_t_CEF_ZOOM_COMMAND_IN: cef_zoom_command_t = 2

public type cef_zoom_command_t = UInt32
// cef_zoom_command_t<<<<<<<<<<<<<<-----------------------------------------------------------

// cef_file_dialog_mode_t>>>>>>>>>>>>>>-----------------------------------------------------------
// Requires that the file exists before allowing the user to pick it.
public const cef_file_dialog_mode_t_FILE_DIALOG_OPEN: cef_file_dialog_mode_t = 0
// Like Open, but allows picking multiple files to open.
public const cef_file_dialog_mode_t_FILE_DIALOG_OPEN_MULTIPLE: cef_file_dialog_mode_t = 1
// Like Open, but selects a folder to open.
public const cef_file_dialog_mode_t_FILE_DIALOG_OPEN_FOLDER: cef_file_dialog_mode_t = 2
// Allows picking a nonexistent file, and prompts to overwrite if the file
// already exists.
public const cef_file_dialog_mode_t_FILE_DIALOG_SAVE: cef_file_dialog_mode_t = 3
// Supported file dialog modes.
public type cef_file_dialog_mode_t = UInt32
// cef_file_dialog_mode_t <<<<<<<<<<<<<------------------------------------------------------------

// cef_pdf_print_margin_type_t>>>>>>>>>>>>>>>>>>>---------------------------------------------------------
// Default margins of 1cm (~0.4 inches).
public const cef_pdf_print_margin_type_t_PDF_PRINT_MARGIN_DEFAULT: cef_pdf_print_margin_type_t = 0
// No margins.
public const cef_pdf_print_margin_type_t_PDF_PRINT_MARGIN_NONE: cef_pdf_print_margin_type_t = 1
// Custom margins using the |margin_*| values from cef_pdf_print_settings_t.
public const cef_pdf_print_margin_type_t_PDF_PRINT_MARGIN_CUSTOM: cef_pdf_print_margin_type_t = 2

public type cef_pdf_print_margin_type_t = UInt32
// cef_pdf_print_margin_type_t <<<<<<<<<<<<<<<<<<<--------------------------------------------------

/// Structure representing PDF print settings. These values match the parameters
/// supported by the DevTools Page.printToPDF function. See
/// https://chromedevtools.github.io/devtools-protocol/tot/Page/#method-printToPDF
@C
public struct _cef_pdf_print_settings_t {
    /// Set to true (1) for landscape mode or false (0) for portrait mode.
    //   int landscape;
    public var landscape: Int32 = 0

    /// Set to true (1) to print background graphics.
    ///int print_background;
    public var print_background: Int32 = 0

    /// The percentage to scale the PDF by before printing (e.g. .5 is 50%).
    /// If this value is less than or equal to zero the default value of 1.0
    /// will be used.
    /// double scale;
    public var scale: Float64 = 0.0

    /// Output paper size in inches. If either of these values is less than or
    /// equal to zero then the default paper size (letter, 8.5 x 11 inches) will
    /// be used.
    //   double paper_width;
    //   double paper_height;
    public var paper_width: Float64 = 0.0
    public var paper_height: Float64 = 0.0

    /// Set to true (1) to prefer page size as defined by css. Defaults to false
    /// (0), in which case the content will be scaled to fit the paper size.
    //   int prefer_css_page_size;
    public var prefer_css_page_size: Int32 = 0

    /// Margin type.
    //   cef_pdf_print_margin_type_t margin_type;
    public var margin_type: cef_pdf_print_margin_type_t = cef_pdf_print_margin_type_t_PDF_PRINT_MARGIN_DEFAULT

    /// Margins in inches. Only used if |margin_type| is set to
    /// PDF_PRINT_MARGIN_CUSTOM.
    //   double margin_top;
    //   double margin_right;
    //   double margin_bottom;
    //   double margin_left;
    public var margin_top: Float64 = 0.0
    public var margin_right: Float64 = 0.0
    public var margin_bottom: Float64 = 0.0
    public var margin_left: Float64 = 0.0

    /// Paper ranges to print, one based, e.g., '1-5, 8, 11-13'. Pages are printed
    /// in the document order, not in the order specified, and no more than once.
    /// Defaults to empty string, which implies the entire document is printed.
    /// The page numbers are quietly capped to actual page count of the document,
    /// and ranges beyond the end of the document are ignored. If this results in
    /// no pages to print, an error is reported. It is an error to specify a range
    /// with start greater than end.
    /// cef_string_t page_ranges;
    public var page_ranges: cef_string_t = cef_string_t()

    /// Set to true (1) to display the header and/or footer. Modify
    /// |header_template| and/or |footer_template| to customize the display.
    /// int display_header_footer;
    public var display_header_footer: Int32 = 0

    /// HTML template for the print header. Only displayed if
    /// |display_header_footer| is true (1). Should be valid HTML markup with
    /// the following classes used to inject printing values into them:
    ///
    /// - date: formatted print date
    /// - title: document title
    /// - url: document location
    /// - pageNumber: current page number
    /// - totalPages: total pages in the document
    ///
    /// For example, "<span class=title></span>" would generate a span containing
    /// the title.
    ///
    //   cef_string_t header_template;
    public var header_template: cef_string_t = cef_string_t()

    /// HTML template for the print footer. Only displayed if
    /// |display_header_footer| is true (1). Uses the same format as
    /// |header_template|.
    /// cef_string_t footer_template;
    public var footer_template: cef_string_t = cef_string_t()

    /// Set to true (1) to generate tagged (accessible) PDF.
    /// int generate_tagged_pdf;
    public var generate_tagged_pdf: Int32 = 0

    /// Set to true (1) to generate a document outline.
    /// int generate_document_outline;
    public var generate_document_outline: Int32 = 0
}

public type cef_pdf_print_settings_t = _cef_pdf_print_settings_t

// cef_paint_element_type_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_paint_element_type_t_PET_VIEW: cef_paint_element_type_t = 0
public const cef_paint_element_type_t_PET_POPUP: cef_paint_element_type_t = 1

// Paint element types.
public type cef_paint_element_type_t = UInt32
// cef_paint_element_type_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

/// Structure representing mouse event information.
@C
public struct _cef_mouse_event_t {
    ///
    /// X coordinate relative to the left side of the view.
    ///
    // int x;
    public var x: Int32 = 0

    ///
    /// Y coordinate relative to the top side of the view.
    ///
    // int y;
    public var y: Int32 = 0
    ///
    /// Bit flags describing any pressed modifier keys. See
    /// cef_event_flags_t for values.
    ///uint32_t modifiers;
    public var modifiers: UInt32 = 0
}

public type cef_mouse_event_t = _cef_mouse_event_t

// cef_key_event_type_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// Notification that a key transitioned from "up" to "down".
public const cef_key_event_type_t_KEYEVENT_RAWKEYDOWN: cef_key_event_type_t = 0
// Notification that a key was pressed. This does not necessarily correspond
// to a character depending on the key and language. Use KEYEVENT_CHAR for
// character input.
public const cef_key_event_type_t_KEYEVENT_KEYDOWN: cef_key_event_type_t = 1
// Notification that a key was released.
public const cef_key_event_type_t_KEYEVENT_KEYUP: cef_key_event_type_t = 2
// Notification that a character was typed. Use this for text input. Key
// down events may generate 0, 1, or more than one character event depending
// on the key, locale, and operating system.
public const cef_key_event_type_t_KEYEVENT_CHAR: cef_key_event_type_t = 3
// Key event types.
public type cef_key_event_type_t = UInt32
// cef_key_event_type_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

/// Structure representing keyboard event information.
@C
public struct _cef_key_event_t {
    ///
    /// The type of keyboard event.
    ///cef_key_event_type_t type;
    public var event_type: cef_key_event_type_t = cef_key_event_type_t_KEYEVENT_RAWKEYDOWN
    ///
    /// Bit flags describing any pressed modifier keys. See
    /// cef_event_flags_t for values.
    ///  uint32_t modifiers;
    public var modifiers: UInt32 = 0
    ///
    /// The Windows key code for the key event. This value is used by the DOM
    /// specification. Sometimes it comes directly from the event (i.e. on
    /// Windows) and sometimes it's determined using a mapping function. See
    /// WebCore/platform/chromium/KeyboardCodes.h for the list of values.
    /// int windows_key_code;
    public var windows_key_code: Int32 = 0
    ///
    /// The actual key code genenerated by the platform.
    /// int native_key_code;
    public var native_key_code: Int32 = 0
    ///
    /// Indicates whether the event is considered a "system key" event (see
    /// http://msdn.microsoft.com/en-us/library/ms646286(VS.85).aspx for details).
    /// This value will always be false on non-Windows platforms.
    ///int is_system_key;
    public var is_system_key: Int32 = 0
    ///
    /// The character generated by the keystroke.
    ///char16_t character;

    ///
    /// Same as |character| but unmodified by any concurrently-held modifiers
    /// (except shift). This is useful for working out shortcut keys.
    /// char16_t unmodified_character;
    public var unmodified_character: UInt16 = 0
    ///
    /// True if the focus is currently on an editable field on the page. This is
    /// useful for determining if standard key events should be intercepted.
    /// int focus_on_editable_field;
    public var focus_on_editable_field: Int32 = 0
}

public type cef_key_event_t = _cef_key_event_t

// cef_mouse_button_type_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_mouse_button_type_t_MBT_LEFT: cef_mouse_button_type_t = 0
public const cef_mouse_button_type_t_MBT_MIDDLE: cef_mouse_button_type_t = 1
public const cef_mouse_button_type_t_MBT_RIGHT: cef_mouse_button_type_t = 2

// Mouse button types.
public type cef_mouse_button_type_t = UInt32
// cef_mouse_button_type_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_pointer_type_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_pointer_type_t_CEF_POINTER_TYPE_TOUCH: cef_pointer_type_t = 0
public const cef_pointer_type_t_CEF_POINTER_TYPE_MOUSE: cef_pointer_type_t = 1
public const cef_pointer_type_t_CEF_POINTER_TYPE_PEN: cef_pointer_type_t = 2
public const cef_pointer_type_t_CEF_POINTER_TYPE_ERASER: cef_pointer_type_t = 3
public const cef_pointer_type_t_CEF_POINTER_TYPE_UNKNOWN: cef_pointer_type_t = 4

// The device type that caused the event.
public type cef_pointer_type_t = UInt32
// cef_pointer_type_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_touch_event_type_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_touch_event_type_t_CEF_TET_RELEASED: cef_touch_event_type_t = 0
public const cef_touch_event_type_t_CEF_TET_PRESSED: cef_touch_event_type_t = 1
public const cef_touch_event_type_t_CEF_TET_MOVED: cef_touch_event_type_t = 2
public const cef_touch_event_type_t_CEF_TET_CANCELLED: cef_touch_event_type_t = 3

// Touch points states types.
public type cef_touch_event_type_t = UInt32
// cef_touch_event_type_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

/// Structure representing touch event information.
@C
public struct _cef_touch_event_t {
    ///
    /// Id of a touch point. Must be unique per touch, can be any number except
    /// -1. Note that a maximum of 16 concurrent touches will be tracked; touches
    /// beyond that will be ignored.
    ///int id;
    public var id: Int32 = 0

    ///
    /// X coordinate relative to the left side of the view.
    ///float x;
    public var x: Float32 = 0.0
    ///
    /// Y coordinate relative to the top side of the view.
    ///float y;
    public var y: Float32 = 0.0
    ///
    /// X radius in pixels. Set to 0 if not applicable.
    ///float radius_x;
    public var radius_x: Float32 = 0.0
    ///
    /// Y radius in pixels. Set to 0 if not applicable.
    ///float radius_y;
    public var radius_y: Float32 = 0.0
    ///
    /// Rotation angle in radians. Set to 0 if not applicable.
    ///float rotation_angle;
    public var rotation_angle: Float32 = 0.0
    ///
    /// The normalized pressure of the pointer input in the range of [0,1].
    /// Set to 0 if not applicable.
    ///float pressure;
    public var pressure: Float32 = 0.0
    ///
    /// The state of the touch point. Touches begin with one CEF_TET_PRESSED event
    /// followed by zero or more CEF_TET_MOVED events and finally one
    /// CEF_TET_RELEASED or CEF_TET_CANCELLED event. Events not respecting this
    /// order will be ignored.
    ///cef_touch_event_type_t type;
    public var event_type: cef_touch_event_type_t = cef_touch_event_type_t_CEF_TET_RELEASED
    ///
    /// Bit flags describing any pressed modifier keys. See
    /// cef_event_flags_t for values.
    ///uint32_t modifiers;
    public var modifiers: UInt32 = 0
    ///
    /// The device type that caused the event.
    /// cef_pointer_type_t pointer_type;
    public var pointer_type: cef_pointer_type_t = cef_pointer_type_t_CEF_POINTER_TYPE_TOUCH
}

public type cef_touch_event_t = _cef_touch_event_t

// cef_composition_underline_style_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_composition_underline_style_t_CEF_CUS_SOLID: cef_composition_underline_style_t = 0
public const cef_composition_underline_style_t_CEF_CUS_DOT: cef_composition_underline_style_t = 1
public const cef_composition_underline_style_t_CEF_CUS_DASH: cef_composition_underline_style_t = 2
public const cef_composition_underline_style_t_CEF_CUS_NONE: cef_composition_underline_style_t = 3

// Composition underline style.
public type cef_composition_underline_style_t = UInt32
// cef_composition_underline_style_t <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

/// Structure representing a range.
@C
public struct _cef_range_t {
    // uint32_t from;
    // uint32_t to;
    public var from: UInt32 = 0
    public var to: UInt32 = 0
}

public type cef_range_t = _cef_range_t

/// Structure representing IME composition underline information. This is a thin
/// wrapper around Blink's WebCompositionUnderline class and should be kept in
/// sync with that.
@C
public struct _cef_composition_underline_t {
    ///
    /// Underline character range.
    ///cef_range_t range;
    public var range: cef_range_t = cef_range_t()
    ///
    /// Text color.
    ///cef_color_t color;
    public var color: cef_color_t = 0
    ///
    /// Background color.
    ///cef_color_t background_color;
    public var background_color: cef_color_t = 0
    ///
    /// Set to true (1) for thick underline.
    ///int thick;
    public var thick: Int32 = 0
    ///
    /// Style.
    ///cef_composition_underline_style_t style;
    public var style: cef_composition_underline_style_t = cef_composition_underline_style_t_CEF_CUS_SOLID
}

public type cef_composition_underline_t = _cef_composition_underline_t

// cef_drag_operations_mask_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_drag_operations_mask_t_DRAG_OPERATION_NONE: cef_drag_operations_mask_t = 0
public const cef_drag_operations_mask_t_DRAG_OPERATION_COPY: cef_drag_operations_mask_t = 1
public const cef_drag_operations_mask_t_DRAG_OPERATION_LINK: cef_drag_operations_mask_t = 2
public const cef_drag_operations_mask_t_DRAG_OPERATION_GENERIC: cef_drag_operations_mask_t = 4
public const cef_drag_operations_mask_t_DRAG_OPERATION_PRIVATE: cef_drag_operations_mask_t = 8
public const cef_drag_operations_mask_t_DRAG_OPERATION_MOVE: cef_drag_operations_mask_t = 16
public const cef_drag_operations_mask_t_DRAG_OPERATION_DELETE: cef_drag_operations_mask_t = 32
public let cef_drag_operations_mask_t_DRAG_OPERATION_EVERY: cef_drag_operations_mask_t = UInt32.Max

// "Verb" of a drag-and-drop operation as negotiated between the source and
// destination. These constants match their equivalents in WebCore's
// DragActions.h and should not be renumbered.
public type cef_drag_operations_mask_t = UInt32
// cef_drag_operations_mask_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_window_open_disposition_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_window_open_disposition_t_CEF_WOD_UNKNOWN: cef_window_open_disposition_t = 0
// Current tab. This is the default in most cases.
public const cef_window_open_disposition_t_CEF_WOD_CURRENT_TAB: cef_window_open_disposition_t = 1
// Indicates that only one tab with the url should exist in the same window.
public const cef_window_open_disposition_t_CEF_WOD_SINGLETON_TAB: cef_window_open_disposition_t = 2
// Shift key + Middle mouse button or meta/ctrl key while clicking.
public const cef_window_open_disposition_t_CEF_WOD_NEW_FOREGROUND_TAB: cef_window_open_disposition_t = 3
// Middle mouse button or meta/ctrl key while clicking.
public const cef_window_open_disposition_t_CEF_WOD_NEW_BACKGROUND_TAB: cef_window_open_disposition_t = 4
// New popup window.
public const cef_window_open_disposition_t_CEF_WOD_NEW_POPUP: cef_window_open_disposition_t = 5
// Shift key while clicking.
public const cef_window_open_disposition_t_CEF_WOD_NEW_WINDOW: cef_window_open_disposition_t = 6
// Alt key while clicking.
public const cef_window_open_disposition_t_CEF_WOD_SAVE_TO_DISK: cef_window_open_disposition_t = 7
// New off-the-record (incognito) window.
public const cef_window_open_disposition_t_CEF_WOD_OFF_THE_RECORD: cef_window_open_disposition_t = 8
// Special case error condition from the renderer.
public const cef_window_open_disposition_t_CEF_WOD_IGNORE_ACTION: cef_window_open_disposition_t = 9
// Activates an existing tab containing the url, rather than navigating.
// This is similar to SINGLETON_TAB, but searches across all windows from
// the current profile and anonymity (instead of just the current one);
// closes the current tab on switching if the current tab was the NTP with
// no session history; and behaves like CURRENT_TAB instead of
// NEW_FOREGROUND_TAB when no existing tab is found.
public const cef_window_open_disposition_t_CEF_WOD_SWITCH_TO_TAB: cef_window_open_disposition_t = 10
// Creates a new document picture-in-picture window showing a child WebView.
public const cef_window_open_disposition_t_CEF_WOD_NEW_PICTURE_IN_PICTURE: cef_window_open_disposition_t = 11
// Creates a new document picture-in-picture window showing a child WebView.
public const cef_window_open_disposition_t_CEF_WOD_MAX_VALUE: cef_window_open_disposition_t = 11
// The manner in which a link click should be opened. These constants match
// their equivalents in Chromium's window_open_disposition.h and should not be
// renumbered.
public type cef_window_open_disposition_t = UInt32
// cef_window_open_disposition_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_cookie_priority_t >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_cookie_priority_t_CEF_COOKIE_PRIORITY_LOW: cef_cookie_priority_t = -1
public const cef_cookie_priority_t_CEF_COOKIE_PRIORITY_MEDIUM: cef_cookie_priority_t = 0
public const cef_cookie_priority_t_CEF_COOKIE_PRIORITY_HIGH: cef_cookie_priority_t = 1

// Cookie priority values.
public type cef_cookie_priority_t = Int32
// cef_cookie_priority_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_cookie_priority_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_cookie_same_site_t_CEF_COOKIE_SAME_SITE_UNSPECIFIED: cef_cookie_same_site_t = 0
public const cef_cookie_same_site_t_CEF_COOKIE_SAME_SITE_NO_RESTRICTION: cef_cookie_same_site_t = 1
public const cef_cookie_same_site_t_CEF_COOKIE_SAME_SITE_LAX_MODE: cef_cookie_same_site_t = 2
public const cef_cookie_same_site_t_CEF_COOKIE_SAME_SITE_STRICT_MODE: cef_cookie_same_site_t = 3

// Cookie same site values.
public type cef_cookie_same_site_t = UInt32
// cef_cookie_priority_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

/// Cookie information.
@C
public struct _cef_cookie_t {
    ///
    /// The cookie name.
    /// cef_string_t name;
    public var name: cef_string_t = cef_string_t()
    ///
    /// The cookie value.
    /// cef_string_t value;
    public var value: cef_string_t = cef_string_t()
    ///
    /// If |domain| is empty a host cookie will be created instead of a domain
    /// cookie. Domain cookies are stored with a leading "." and are visible to
    /// sub-domains whereas host cookies are not.
    /// cef_string_t domain;
    public var domain: cef_string_t = cef_string_t()
    ///
    /// If |path| is non-empty only URLs at or below the path will get the cookie
    /// value.
    ///cef_string_t path;
    public var path: cef_string_t = cef_string_t()
    ///
    /// If |secure| is true the cookie will only be sent for HTTPS requests.
    /// int secure;
    public var secure: Int32 = 0
    ///
    /// If |httponly| is true the cookie will only be sent for HTTP requests.
    /// int httponly;
    public var httponly: Int32 = 0
    ///
    /// The cookie creation date. This is automatically populated by the system on
    /// cookie creation.
    /// cef_basetime_t creation;
    public var creation: cef_basetime_t = cef_basetime_t()
    ///
    /// The cookie last access date. This is automatically populated by the system
    /// on access.
    ///cef_basetime_t last_access;
    public var last_access: cef_basetime_t = cef_basetime_t()
    ///
    /// The cookie expiration date is only valid if |has_expires| is true.
    ///
    //   int has_expires;
    //   cef_basetime_t expires;
    public var has_expires: Int32 = 0
    public var expires: cef_basetime_t = cef_basetime_t()

    ///
    /// Same site.
    ///cef_cookie_same_site_t same_site;
    public var same_site: cef_cookie_same_site_t = 0
    ///
    /// Priority.
    /// cef_cookie_priority_t priority;
    public var priority: cef_cookie_priority_t = 0
}

public type cef_cookie_t = _cef_cookie_t

// cef_channel_layout_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_NONE: cef_channel_layout_t = 0
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_UNSUPPORTED: cef_channel_layout_t = 1

// Front C
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_MONO: cef_channel_layout_t = 2

// Front L, Front R
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_STEREO: cef_channel_layout_t = 3

// Front L, Front R, Back C
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_2_1: cef_channel_layout_t = 4

// Front L, Front R, Front C
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_SURROUND: cef_channel_layout_t = 5

// Front L, Front R, Front C, Back C
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_4_0: cef_channel_layout_t = 6

// Front L, Front R, Side L, Side R
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_2_2: cef_channel_layout_t = 7

// Front L, Front R, Back L, Back R
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_QUAD: cef_channel_layout_t = 8

// Front L, Front R, Front C, Side L, Side R
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_5_0: cef_channel_layout_t = 9

// Front L, Front R, Front C, LFE, Side L, Side R
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_5_1: cef_channel_layout_t = 10

// Front L, Front R, Front C, Back L, Back R
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_5_0_BACK: cef_channel_layout_t = 11

// Front L, Front R, Front C, LFE, Back L, Back R
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_5_1_BACK: cef_channel_layout_t = 12

// Front L, Front R, Front C, Back L, Back R, Side L, Side R
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_7_0: cef_channel_layout_t = 13

// Front L, Front R, Front C, LFE, Back L, Back R, Side L, Side R
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_7_1: cef_channel_layout_t = 14

// Front L, Front R, Front C, LFE, Front LofC, Front RofC, Side L, Side R
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_7_1_WIDE: cef_channel_layout_t = 15

// Front L, Front R
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_STEREO_DOWNMIX: cef_channel_layout_t = 16

// Front L, Front R, LFE
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_2POINT1: cef_channel_layout_t = 17

// Front L, Front R, Front C, LFE
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_3_1: cef_channel_layout_t = 18

// Front L, Front R, Front C, LFE, Back C
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_4_1: cef_channel_layout_t = 19

// Front L, Front R, Front C, Back C, Side L, Side R
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_6_0: cef_channel_layout_t = 20

// Front L, Front R, Front LofC, Front RofC, Side L, Side R
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_6_0_FRONT: cef_channel_layout_t = 21

// Front L, Front R, Front C, Back L, Back R, Back C
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_HEXAGONAL: cef_channel_layout_t = 22

// Front L, Front R, Front C, LFE, Back C, Side L, Side R
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_6_1: cef_channel_layout_t = 23

// Front L, Front R, Front C, LFE, Back L, Back R, Back C
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_6_1_BACK: cef_channel_layout_t = 24

// Front L, Front R, LFE, Front LofC, Front RofC, Side L, Side R
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_6_1_FRONT: cef_channel_layout_t = 25

// Front L, Front R, Front C, Front LofC, Front RofC, Side L, Side R
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_7_0_FRONT: cef_channel_layout_t = 26

// Front L, Front R, Front C, LFE, Back L, Back R, Front LofC, Front RofC
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_7_1_WIDE_BACK: cef_channel_layout_t = 27

// Front L, Front R, Front C, Back L, Back R, Back C, Side L, Side R
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_OCTAGONAL: cef_channel_layout_t = 28

// Channels are not explicitly mapped to speakers.
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_DISCRETE: cef_channel_layout_t = 29

// Deprecated, but keeping the enum value for UMA consistency.
// Front L, Front R, Front C. Front C contains the keyboard mic audio. This
// layout is only intended for input for WebRTC. The Front C channel
// is stripped away in the WebRTC audio input pipeline and never seen outside
// of that.
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_STEREO_AND_KEYBOARD_MIC: cef_channel_layout_t = 30

// Front L, Front R, LFE, Side L, Side R
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_4_1_QUAD_SIDE: cef_channel_layout_t = 31

// Actual channel layout is specified in the bitstream and the actual channel
// count is unknown at Chromium media pipeline level (useful for audio
// pass-through mode).
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_BITSTREAM: cef_channel_layout_t = 32

// Front L, Front R, Front C, LFE, Side L, Side R,
// Front Height L, Front Height R, Rear Height L, Rear Height R
// Will be represented as six channels (5.1) due to eight channel limit
// kMaxConcurrentChannels
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_5_1_4_DOWNMIX: cef_channel_layout_t = 33

// Front C, LFE
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_1_1: cef_channel_layout_t = 34

// Front L, Front R, LFE, Back C
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_3_1_BACK: cef_channel_layout_t = 35

// Max value, must always equal the largest entry ever logged.
public const cef_channel_layout_t_CEF_CHANNEL_LAYOUT_MAX: cef_channel_layout_t = 35

// Enumerates the various representations of the ordering of audio channels.
// Must be kept synchronized with media::ChannelLayout from Chromium.
// See media\base\channel_layout.h
public type cef_channel_layout_t = UInt32
// cef_channel_layout_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

/// Structure representing the audio parameters for setting up the audio
/// handler.
@C
public struct _cef_audio_parameters_t {
    ///
    /// Layout of the audio channels
    /// cef_channel_layout_t channel_layout;
    public var channel_layout: cef_channel_layout_t = cef_channel_layout_t_CEF_CHANNEL_LAYOUT_NONE
    ///
    /// Sample rate
    // int sample_rate;
    public var sample_rate: Int32 = 0
    ///
    /// Number of frames per buffer
    /// int frames_per_buffer;
    public var frames_per_buffer: Int32 = 0
}

public type cef_audio_parameters_t = _cef_audio_parameters_t

// cef_referrer_policy_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// Clear the referrer header if the header value is HTTPS but the request
// destination is HTTP. This is the default behavior.
public const cef_referrer_policy_t_REFERRER_POLICY_CLEAR_REFERRER_ON_TRANSITION_FROM_SECURE_TO_INSECURE: cef_referrer_policy_t = 0
// Clear the referrer header if the header value is HTTPS but the request
// destination is HTTP. This is the default behavior.
public const cef_referrer_policy_t_REFERRER_POLICY_DEFAULT: cef_referrer_policy_t = 0
// A slight variant on CLEAR_REFERRER_ON_TRANSITION_FROM_SECURE_TO_INSECURE:
// If the request destination is HTTP, an HTTPS referrer will be cleared. If
// the request's destination is cross-origin with the referrer (but does not
// downgrade), the referrer's granularity will be stripped down to an origin
// rather than a full URL. Same-origin requests will send the full referrer.
public const cef_referrer_policy_t_REFERRER_POLICY_REDUCE_REFERRER_GRANULARITY_ON_TRANSITION_CROSS_ORIGIN: cef_referrer_policy_t = 1
// Strip the referrer down to an origin when the origin of the referrer is
// different from the destination's origin.
public const cef_referrer_policy_t_REFERRER_POLICY_ORIGIN_ONLY_ON_TRANSITION_CROSS_ORIGIN: cef_referrer_policy_t = 2
// Never change the referrer.
public const cef_referrer_policy_t_REFERRER_POLICY_NEVER_CLEAR_REFERRER: cef_referrer_policy_t = 3
// Strip the referrer down to the origin regardless of the redirect location.
public const cef_referrer_policy_t_REFERRER_POLICY_ORIGIN: cef_referrer_policy_t = 4
// Clear the referrer when the request's referrer is cross-origin with the
// request's destination.
public const cef_referrer_policy_t_REFERRER_POLICY_CLEAR_REFERRER_ON_TRANSITION_CROSS_ORIGIN: cef_referrer_policy_t = 5
// Strip the referrer down to the origin, but clear it entirely if the
// referrer value is HTTPS and the destination is HTTP.
public const cef_referrer_policy_t_REFERRER_POLICY_ORIGIN_CLEAR_ON_TRANSITION_FROM_SECURE_TO_INSECURE: cef_referrer_policy_t = 6
// Always clear the referrer regardless of the request destination.
public const cef_referrer_policy_t_REFERRER_POLICY_NO_REFERRER: cef_referrer_policy_t = 7
// Always the last value in this enumeration.
public const cef_referrer_policy_t_REFERRER_POLICY_LAST_VALUE: cef_referrer_policy_t = 7
// Policy for how the Referrer HTTP header value will be sent during
// navigation. If the `--no-referrers` command-line flag is specified then the
// policy value will be ignored and the Referrer value will never be sent. Must
// be kept synchronized with net::URLRequest::ReferrerPolicy from Chromium.
public type cef_referrer_policy_t = UInt32
// cef_referrer_policy_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_resource_type_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// Top level page.
public const cef_resource_type_t_RT_MAIN_FRAME: cef_resource_type_t = 0
// Frame or iframe.
public const cef_resource_type_t_RT_SUB_FRAME: cef_resource_type_t = 1
// CSS stylesheet.
public const cef_resource_type_t_RT_STYLESHEET: cef_resource_type_t = 2
// External script.
public const cef_resource_type_t_RT_SCRIPT: cef_resource_type_t = 3
// Image (jpg/gif/png/etc).
public const cef_resource_type_t_RT_IMAGE: cef_resource_type_t = 4
// Font.
public const cef_resource_type_t_RT_FONT_RESOURCE: cef_resource_type_t = 5
// Some other subresource. This is the default type if the actual type is
// unknown.
public const cef_resource_type_t_RT_SUB_RESOURCE: cef_resource_type_t = 6
// Object (or embed) tag for a plugin, or a resource that a plugin requested.
public const cef_resource_type_t_RT_OBJECT: cef_resource_type_t = 7
// Media resource.
public const cef_resource_type_t_RT_MEDIA: cef_resource_type_t = 8
// Main resource of a dedicated worker.
public const cef_resource_type_t_RT_WORKER: cef_resource_type_t = 9
// Main resource of a shared worker.
public const cef_resource_type_t_RT_SHARED_WORKER: cef_resource_type_t = 10
// Explicitly requested prefetch.
public const cef_resource_type_t_RT_PREFETCH: cef_resource_type_t = 11
// Favicon.
public const cef_resource_type_t_RT_FAVICON: cef_resource_type_t = 12
// XMLHttpRequest.
public const cef_resource_type_t_RT_XHR: cef_resource_type_t = 13
// A request for a "<ping>".
public const cef_resource_type_t_RT_PING: cef_resource_type_t = 14
// Main resource of a service worker.
public const cef_resource_type_t_RT_SERVICE_WORKER: cef_resource_type_t = 15
// A report of Content Security Policy violations.
public const cef_resource_type_t_RT_CSP_REPORT: cef_resource_type_t = 16
// A resource that a plugin requested.
public const cef_resource_type_t_RT_PLUGIN_RESOURCE: cef_resource_type_t = 17
// A main-frame service worker navigation preload request.
public const cef_resource_type_t_RT_NAVIGATION_PRELOAD_MAIN_FRAME: cef_resource_type_t = 19
// A sub-frame service worker navigation preload request.
public const cef_resource_type_t_RT_NAVIGATION_PRELOAD_SUB_FRAME: cef_resource_type_t = 20
// Resource type for a request. These constants match their equivalents in
// Chromium's ResourceType and should not be renumbered.
public type cef_resource_type_t = UInt32
// cef_resource_type_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_transition_type_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// Source is a link click or the JavaScript window.open function. This is
// also the default value for requests like sub-resource loads that are not
// navigations.
public const cef_transition_type_t_TT_LINK: cef_transition_type_t = 0
// Source is some other "explicit" navigation. This is the default value for
// navigations where the actual type is unknown. See also
// TT_DIRECT_LOAD_FLAG.
public const cef_transition_type_t_TT_EXPLICIT: cef_transition_type_t = 1
// User got to this page through a suggestion in the UI (for example, via the
// destinations page). Chrome style only.
public const cef_transition_type_t_TT_AUTO_BOOKMARK: cef_transition_type_t = 2
// Source is a subframe navigation. This is any content that is automatically
// loaded in a non-toplevel frame. For example, if a page consists of several
// frames containing ads, those ad URLs will have this transition type.
// The user may not even realize the content in these pages is a separate
// frame, so may not care about the URL.
public const cef_transition_type_t_TT_AUTO_SUBFRAME: cef_transition_type_t = 3
// Source is a subframe navigation explicitly requested by the user that will
// generate new navigation entries in the back/forward list. These are
// probably more important than frames that were automatically loaded in
// the background because the user probably cares about the fact that this
// link was loaded.
public const cef_transition_type_t_TT_MANUAL_SUBFRAME: cef_transition_type_t = 4
// User got to this page by typing in the URL bar and selecting an entry
// that did not look like a URL.  For example, a match might have the URL
// of a Google search result page, but appear like "Search Google for ...".
// These are not quite the same as EXPLICIT navigations because the user
// didn't type or see the destination URL. Chrome style only.
// See also TT_KEYWORD.
public const cef_transition_type_t_TT_GENERATED: cef_transition_type_t = 5
// This is a toplevel navigation. This is any content that is automatically
// loaded in a toplevel frame.  For example, opening a tab to show the ASH
// screen saver, opening the devtools window, opening the NTP after the safe
// browsing warning, opening web-based dialog boxes are examples of
// AUTO_TOPLEVEL navigations. Chrome style only.
public const cef_transition_type_t_TT_AUTO_TOPLEVEL: cef_transition_type_t = 6
// Source is a form submission by the user. NOTE: In some situations
// submitting a form does not result in this transition type. This can happen
// if the form uses a script to submit the contents.
public const cef_transition_type_t_TT_FORM_SUBMIT: cef_transition_type_t = 7
// Source is a "reload" of the page via the Reload function or by re-visiting
// the same URL. NOTE: This is distinct from the concept of whether a
// particular load uses "reload semantics" (i.e. bypasses cached data).
public const cef_transition_type_t_TT_RELOAD: cef_transition_type_t = 8
// The url was generated from a replaceable keyword other than the default
// search provider. If the user types a keyword (which also applies to
// tab-to-search) in the omnibox this qualifier is applied to the transition
// type of the generated url. TemplateURLModel then may generate an
// additional visit with a transition type of TT_KEYWORD_GENERATED against
// the url 'http://' + keyword. For example, if you do a tab-to-search
// against wikipedia the generated url has a transition qualifer of
// TT_KEYWORD, and TemplateURLModel generates a visit for 'wikipedia.org'
// with a transition type of TT_KEYWORD_GENERATED. Chrome style only.
public const cef_transition_type_t_TT_KEYWORD: cef_transition_type_t = 9
// Corresponds to a visit generated for a keyword. See description of
// TT_KEYWORD for more details. Chrome style only.
public const cef_transition_type_t_TT_KEYWORD_GENERATED: cef_transition_type_t = 10
// General mask defining the bits used for the source values.
public const cef_transition_type_t_TT_SOURCE_MASK: cef_transition_type_t = 0xFF
// Attempted to visit a URL but was blocked.
public const cef_transition_type_t_TT_BLOCKED_FLAG: cef_transition_type_t = 0x00800000
// Used the Forward or Back function to navigate among browsing history.
// Will be ORed to the transition type for the original load.
public const cef_transition_type_t_TT_FORWARD_BACK_FLAG: cef_transition_type_t = 0x01000000
// Loaded a URL directly via CreateBrowser, LoadURL or LoadRequest.
public const cef_transition_type_t_TT_DIRECT_LOAD_FLAG: cef_transition_type_t = 0x02000000
// User is navigating to the home page. Chrome style only.
public const cef_transition_type_t_TT_HOME_PAGE_FLAG: cef_transition_type_t = 0x04000000
// The transition originated from an external application; the exact
// definition of this is embedder dependent. Chrome style only.
public const cef_transition_type_t_TT_FROM_API_FLAG: cef_transition_type_t = 0x08000000
// The beginning of a navigation chain.
public const cef_transition_type_t_TT_CHAIN_START_FLAG: cef_transition_type_t = 0x10000000
// The last transition in a redirect chain.
public const cef_transition_type_t_TT_CHAIN_END_FLAG: cef_transition_type_t = 0x20000000
// Redirects caused by JavaScript or a meta refresh tag on the page.
public const cef_transition_type_t_TT_CLIENT_REDIRECT_FLAG: cef_transition_type_t = 0x40000000
// Redirects sent from the server by HTTP headers.
public const cef_transition_type_t_TT_SERVER_REDIRECT_FLAG: cef_transition_type_t = 0x80000000
// Used to test whether a transition involves a redirect.
public const cef_transition_type_t_TT_IS_REDIRECT_MASK: cef_transition_type_t = 0xC0000000
// General mask defining the bits used for the qualifiers.
public const cef_transition_type_t_TT_QUALIFIER_MASK: cef_transition_type_t = 0xFFFFFF00
// Transition type for a request. Made up of one source value and 0 or more
// qualifiers.
public type cef_transition_type_t = UInt32
// cef_transition_type_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_postdataelement_type_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_postdataelement_type_t_PDE_TYPE_EMPTY: cef_postdataelement_type_t = 0
public const cef_postdataelement_type_t_PDE_TYPE_BYTES: cef_postdataelement_type_t = 1
public const cef_postdataelement_type_t_PDE_TYPE_FILE: cef_postdataelement_type_t = 2

// Post data elements may represent either bytes or files.
public type cef_postdataelement_type_t = UInt32
// cef_postdataelement_type_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_errorcode_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
/// Supported error code values. For the complete list of error values see
/// "include/base/internal/cef_net_error_list.h".
///
// typedef enum {
//   // No error.
//   ERR_NONE = 0,

// #define NET_ERROR(label, value) ERR_##label = value,
// #include "include/base/internal/cef_net_error_list.h"
// #undef NET_ERROR

// } cef_errorcode_t;
public type cef_errorcode_t = UInt32
// cef_errorcode_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_dom_document_type_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_dom_document_type_t_DOM_DOCUMENT_TYPE_UNKNOWN: cef_dom_document_type_t = 0
public const cef_dom_document_type_t_DOM_DOCUMENT_TYPE_HTML: cef_dom_document_type_t = 1
public const cef_dom_document_type_t_DOM_DOCUMENT_TYPE_XHTML: cef_dom_document_type_t = 2
public const cef_dom_document_type_t_DOM_DOCUMENT_TYPE_PLUGIN: cef_dom_document_type_t = 3

// DOM document types.
public type cef_dom_document_type_t = UInt32
// cef_dom_document_type_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_dom_form_control_type_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_UNSUPPORTED: cef_dom_form_control_type_t = 0
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_BUTTON_BUTTON: cef_dom_form_control_type_t = 1
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_BUTTON_SUBMIT: cef_dom_form_control_type_t = 2
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_BUTTON_RESET: cef_dom_form_control_type_t = 3
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_BUTTON_POPOVER: cef_dom_form_control_type_t = 4
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_FIELDSET: cef_dom_form_control_type_t = 5
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_BUTTON: cef_dom_form_control_type_t = 6
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_CHECKBOX: cef_dom_form_control_type_t = 7
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_COLOR: cef_dom_form_control_type_t = 8
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_DATE: cef_dom_form_control_type_t = 9
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_DATETIME_LOCAL: cef_dom_form_control_type_t = 10
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_EMAIL: cef_dom_form_control_type_t = 11
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_FILE: cef_dom_form_control_type_t = 12
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_HIDDEN: cef_dom_form_control_type_t = 13
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_IMAGE: cef_dom_form_control_type_t = 14
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_MONTH: cef_dom_form_control_type_t = 15
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_NUMBER: cef_dom_form_control_type_t = 16
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_PASSWORD: cef_dom_form_control_type_t = 17
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_RADIO: cef_dom_form_control_type_t = 18
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_RANGE: cef_dom_form_control_type_t = 19
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_RESET: cef_dom_form_control_type_t = 20
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_SEARCH: cef_dom_form_control_type_t = 21
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_SUBMIT: cef_dom_form_control_type_t = 22
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_TELEPHONE: cef_dom_form_control_type_t = 23
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_TEXT: cef_dom_form_control_type_t = 24
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_TIME: cef_dom_form_control_type_t = 25
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_URL: cef_dom_form_control_type_t = 26
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_INPUT_WEEK: cef_dom_form_control_type_t = 27
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_OUTPUT: cef_dom_form_control_type_t = 28
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_SELECT_ONE: cef_dom_form_control_type_t = 29
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_SELECT_MULTIPLE: cef_dom_form_control_type_t = 30
public const cef_dom_form_control_type_t_DOM_FORM_CONTROL_TYPE_TEXT_AREA: cef_dom_form_control_type_t = 31

// DOM form control types. Should be kept in sync with Chromium's
// blink::mojom::FormControlType type.
public type cef_dom_form_control_type_t = UInt32
// cef_dom_form_control_type_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_dom_node_type_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_dom_node_type_t_DOM_NODE_TYPE_UNSUPPORTED: cef_dom_node_type_t = 0
public const cef_dom_node_type_t_DOM_NODE_TYPE_ELEMENT: cef_dom_node_type_t = 1
public const cef_dom_node_type_t_DOM_NODE_TYPE_ATTRIBUTE: cef_dom_node_type_t = 2
public const cef_dom_node_type_t_DOM_NODE_TYPE_TEXT: cef_dom_node_type_t = 3
public const cef_dom_node_type_t_DOM_NODE_TYPE_CDATA_SECTION: cef_dom_node_type_t = 4
public const cef_dom_node_type_t_DOM_NODE_TYPE_PROCESSING_INSTRUCTIONS: cef_dom_node_type_t = 5
public const cef_dom_node_type_t_DOM_NODE_TYPE_COMMENT: cef_dom_node_type_t = 6
public const cef_dom_node_type_t_DOM_NODE_TYPE_DOCUMENT: cef_dom_node_type_t = 7
public const cef_dom_node_type_t_DOM_NODE_TYPE_DOCUMENT_TYPE: cef_dom_node_type_t = 8
public const cef_dom_node_type_t_DOM_NODE_TYPE_DOCUMENT_FRAGMENT: cef_dom_node_type_t = 9

// DOM node types.
public type cef_dom_node_type_t = UInt32
// cef_dom_node_type_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_urlrequest_status_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// Unknown status.
public const cef_urlrequest_status_t_UR_UNKNOWN: cef_urlrequest_status_t = 0
// Request succeeded.
public const cef_urlrequest_status_t_UR_SUCCESS: cef_urlrequest_status_t = 1
// An IO request is pending, and the caller will be informed when it is
// completed.
public const cef_urlrequest_status_t_UR_IO_PENDING: cef_urlrequest_status_t = 2
// Request was canceled programatically.
public const cef_urlrequest_status_t_UR_CANCELED: cef_urlrequest_status_t = 3
// Request failed for some reason.
public const cef_urlrequest_status_t_UR_FAILED: cef_urlrequest_status_t = 4
// Flags that represent CefURLRequest status.
public type cef_urlrequest_status_t = UInt32
// cef_urlrequest_status_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_process_id_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// Browser process.
public const cef_process_id_t_PID_BROWSER: cef_process_id_t = 0
// Renderer process.
public const cef_process_id_t_PID_RENDERER: cef_process_id_t = 1
// Existing process IDs.
public type cef_process_id_t = UInt32
// cef_process_id_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_event_flags_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_event_flags_t_EVENTFLAG_NONE: cef_event_flags_t = 0
public const cef_event_flags_t_EVENTFLAG_CAPS_LOCK_ON: cef_event_flags_t = 1 << 0
public const cef_event_flags_t_EVENTFLAG_SHIFT_DOWN: cef_event_flags_t = 1 << 1
public const cef_event_flags_t_EVENTFLAG_CONTROL_DOWN: cef_event_flags_t = 1 << 2
public const cef_event_flags_t_EVENTFLAG_ALT_DOWN: cef_event_flags_t = 1 << 3
public const cef_event_flags_t_EVENTFLAG_LEFT_MOUSE_BUTTON: cef_event_flags_t = 1 << 4
public const cef_event_flags_t_EVENTFLAG_MIDDLE_MOUSE_BUTTON: cef_event_flags_t = 1 << 5
public const cef_event_flags_t_EVENTFLAG_RIGHT_MOUSE_BUTTON: cef_event_flags_t = 1 << 6

// Mac OS-X command key.
public const cef_event_flags_t_EVENTFLAG_COMMAND_DOWN: cef_event_flags_t = 1 << 7

// Mac OS-X command key.
public const cef_event_flags_t_EVENTFLAG_NUM_LOCK_ON: cef_event_flags_t = 1 << 8

// Mac OS-X command key.
public const cef_event_flags_t_EVENTFLAG_IS_KEY_PAD: cef_event_flags_t = 1 << 9

// Mac OS-X command key.
public const cef_event_flags_t_EVENTFLAG_IS_LEFT: cef_event_flags_t = 1 << 10

// Mac OS-X command key.
public const cef_event_flags_t_EVENTFLAG_IS_RIGHT: cef_event_flags_t = 1 << 11

// Mac OS-X command key.
public const cef_event_flags_t_EVENTFLAG_ALTGR_DOWN: cef_event_flags_t = 1 << 12

// Mac OS-X command key.
public const cef_event_flags_t_EVENTFLAG_IS_REPEAT: cef_event_flags_t = 1 << 13

// Supported event bit flags.
public type cef_event_flags_t = UInt32
// cef_event_flags_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_menu_item_type_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_menu_item_type_t_MENUITEMTYPE_NONE: cef_menu_item_type_t = 0
public const cef_menu_item_type_t_MENUITEMTYPE_COMMAND: cef_menu_item_type_t = 1
public const cef_menu_item_type_t_MENUITEMTYPE_CHECK: cef_menu_item_type_t = 2
public const cef_menu_item_type_t_MENUITEMTYPE_RADIO: cef_menu_item_type_t = 3
public const cef_menu_item_type_t_MENUITEMTYPE_SEPARATOR: cef_menu_item_type_t = 4
public const cef_menu_item_type_t_MENUITEMTYPE_SUBMENU: cef_menu_item_type_t = 5

// Supported menu item types.
public type cef_menu_item_type_t = UInt32
// cef_menu_item_type_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_quick_menu_edit_state_flags_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_quick_menu_edit_state_flags_t_QM_EDITFLAG_NONE: cef_quick_menu_edit_state_flags_t = 0
public const cef_quick_menu_edit_state_flags_t_QM_EDITFLAG_CAN_ELLIPSIS: cef_quick_menu_edit_state_flags_t = 1 << 0
public const cef_quick_menu_edit_state_flags_t_QM_EDITFLAG_CAN_CUT: cef_quick_menu_edit_state_flags_t = 1 << 1
public const cef_quick_menu_edit_state_flags_t_QM_EDITFLAG_CAN_COPY: cef_quick_menu_edit_state_flags_t = 1 << 2
public const cef_quick_menu_edit_state_flags_t_QM_EDITFLAG_CAN_PASTE: cef_quick_menu_edit_state_flags_t = 1 << 3

// Supported quick menu state bit flags.
public type cef_quick_menu_edit_state_flags_t = UInt32
// cef_quick_menu_edit_state_flags_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_context_menu_type_flags_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// No node is selected.
public const cef_context_menu_type_flags_t_CM_TYPEFLAG_NONE: cef_context_menu_type_flags_t = 0

//
// The top page is selected.
public const cef_context_menu_type_flags_t_CM_TYPEFLAG_PAGE: cef_context_menu_type_flags_t = 1 << 0

//
// A subframe page is selected.
public const cef_context_menu_type_flags_t_CM_TYPEFLAG_FRAME: cef_context_menu_type_flags_t = 1 << 1

//
// A link is selected.
public const cef_context_menu_type_flags_t_CM_TYPEFLAG_LINK: cef_context_menu_type_flags_t = 1 << 2

//
// A media node is selected.
public const cef_context_menu_type_flags_t_CM_TYPEFLAG_MEDIA: cef_context_menu_type_flags_t = 1 << 3

//
// There is a textual or mixed selection that is selected.
public const cef_context_menu_type_flags_t_CM_TYPEFLAG_SELECTION: cef_context_menu_type_flags_t = 1 << 4

//
// An editable element is selected.
public const cef_context_menu_type_flags_t_CM_TYPEFLAG_EDITABLE: cef_context_menu_type_flags_t = 1 << 5

// Supported context menu type flags.
public type cef_context_menu_type_flags_t = UInt32
// cef_context_menu_type_flags_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

//cef_context_menu_media_type_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// No special node is in context.
public const cef_context_menu_media_type_t_CM_MEDIATYPE_NONE: cef_context_menu_media_type_t = 0

//
// An image node is selected.
public const cef_context_menu_media_type_t_CM_MEDIATYPE_IMAGE: cef_context_menu_media_type_t = 1

//
// A video node is selected.
public const cef_context_menu_media_type_t_CM_MEDIATYPE_VIDEO: cef_context_menu_media_type_t = 2

//
// An audio node is selected.
public const cef_context_menu_media_type_t_CM_MEDIATYPE_AUDIO: cef_context_menu_media_type_t = 3

//
// An canvas node is selected.
public const cef_context_menu_media_type_t_CM_MEDIATYPE_CANVAS: cef_context_menu_media_type_t = 4

//
// A file node is selected.
public const cef_context_menu_media_type_t_CM_MEDIATYPE_FILE: cef_context_menu_media_type_t = 5

//
// A plugin node is selected.
public const cef_context_menu_media_type_t_CM_MEDIATYPE_PLUGIN: cef_context_menu_media_type_t = 6

// Supported context menu media types. These constants match their equivalents
// in Chromium's ContextMenuDataMediaType and should not be renumbered.
public type cef_context_menu_media_type_t = UInt32
// cef_context_menu_media_type_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_context_menu_media_state_flags_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_context_menu_media_state_flags_t_CM_MEDIAFLAG_NONE: cef_context_menu_media_state_flags_t = 0
public const cef_context_menu_media_state_flags_t_CM_MEDIAFLAG_IN_ERROR: cef_context_menu_media_state_flags_t = 1 << 0
public const cef_context_menu_media_state_flags_t_CM_MEDIAFLAG_PAUSED: cef_context_menu_media_state_flags_t = 1 << 1
public const cef_context_menu_media_state_flags_t_CM_MEDIAFLAG_MUTED: cef_context_menu_media_state_flags_t = 1 << 2
public const cef_context_menu_media_state_flags_t_CM_MEDIAFLAG_LOOP: cef_context_menu_media_state_flags_t = 1 << 3
public const cef_context_menu_media_state_flags_t_CM_MEDIAFLAG_CAN_SAVE: cef_context_menu_media_state_flags_t = 1 << 4
public const cef_context_menu_media_state_flags_t_CM_MEDIAFLAG_HAS_AUDIO: cef_context_menu_media_state_flags_t = 1 << 5
public const cef_context_menu_media_state_flags_t_CM_MEDIAFLAG_CAN_TOGGLE_CONTROLS: cef_context_menu_media_state_flags_t = 1 <<
    6
public const cef_context_menu_media_state_flags_t_CM_MEDIAFLAG_CONTROLS: cef_context_menu_media_state_flags_t = 1 << 7
public const cef_context_menu_media_state_flags_t_CM_MEDIAFLAG_CAN_PRINT: cef_context_menu_media_state_flags_t = 1 << 8
public const cef_context_menu_media_state_flags_t_CM_MEDIAFLAG_CAN_ROTATE: cef_context_menu_media_state_flags_t = 1 << 9
public const cef_context_menu_media_state_flags_t_CM_MEDIAFLAG_CAN_PICTURE_IN_PICTURE: cef_context_menu_media_state_flags_t = 1 <<
    10
public const cef_context_menu_media_state_flags_t_CM_MEDIAFLAG_PICTURE_IN_PICTURE: cef_context_menu_media_state_flags_t = 1 <<
    11
public const cef_context_menu_media_state_flags_t_CM_MEDIAFLAG_CAN_LOOP: cef_context_menu_media_state_flags_t = 1 << 12

// Supported context menu media state bit flags. These constants match their
// equivalents in Chromium's ContextMenuData::MediaFlags and should not be
// renumbered.
public type cef_context_menu_media_state_flags_t = UInt32
// cef_context_menu_media_state_flags_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

//cef_context_menu_edit_state_flags_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_context_menu_edit_state_flags_t_CM_EDITFLAG_NONE: cef_context_menu_edit_state_flags_t = 0
public const cef_context_menu_edit_state_flags_t_CM_EDITFLAG_CAN_UNDO: cef_context_menu_edit_state_flags_t = 1 << 0
public const cef_context_menu_edit_state_flags_t_CM_EDITFLAG_CAN_REDO: cef_context_menu_edit_state_flags_t = 1 << 1
public const cef_context_menu_edit_state_flags_t_CM_EDITFLAG_CAN_CUT: cef_context_menu_edit_state_flags_t = 1 << 2
public const cef_context_menu_edit_state_flags_t_CM_EDITFLAG_CAN_COPY: cef_context_menu_edit_state_flags_t = 1 << 3
public const cef_context_menu_edit_state_flags_t_CM_EDITFLAG_CAN_PASTE: cef_context_menu_edit_state_flags_t = 1 << 4
public const cef_context_menu_edit_state_flags_t_CM_EDITFLAG_CAN_DELETE: cef_context_menu_edit_state_flags_t = 1 << 5
public const cef_context_menu_edit_state_flags_t_CM_EDITFLAG_CAN_SELECT_ALL: cef_context_menu_edit_state_flags_t = 1 << 6
public const cef_context_menu_edit_state_flags_t_CM_EDITFLAG_CAN_TRANSLATE: cef_context_menu_edit_state_flags_t = 1 << 7
public const cef_context_menu_edit_state_flags_t_CM_EDITFLAG_CAN_EDIT_RICHLY: cef_context_menu_edit_state_flags_t = 1 <<
    8

// Supported context menu edit state bit flags. These constants match their
// equivalents in Chromium's ContextMenuDataEditFlags and should not be
// renumbered.
public type cef_context_menu_edit_state_flags_t = UInt32
// cef_context_menu_edit_state_flags_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

/// Structure representing cursor information. |buffer| will be
/// |size.width|*|size.height|*4 bytes in size and represents a BGRA image with
/// an upper-left origin.
@C
public struct _cef_cursor_info_t {
    //   cef_point_t hotspot;
    //   float image_scale_factor;
    //   void* buffer;
    //   cef_size_t size;
    public var hotspot: cef_point_t = cef_point_t()
    public var image_scale_factor: Float32 = 0.0
    public var buffer: CPointer<Unit> = CPointer<Unit>()
    public var size: cef_size_t = cef_size_t()
}

public type cef_cursor_info_t = _cef_cursor_info_t

// cef_download_interrupt_reason_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_NONE: cef_download_interrupt_reason_t = 0

// Generic file operation failure.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_FILE_FAILED: cef_download_interrupt_reason_t = 1

// The file cannot be accessed due to security restrictions.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_FILE_ACCESS_DENIED: cef_download_interrupt_reason_t = 2

// There is not enough room on the drive.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_FILE_NO_SPACE: cef_download_interrupt_reason_t = 3

// The directory or file name is too long.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_FILE_NAME_TOO_LONG: cef_download_interrupt_reason_t = 5

// The file is too large for the file system to handle.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_FILE_TOO_LARGE: cef_download_interrupt_reason_t = 6

// The file contains a virus.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_FILE_VIRUS_INFECTED: cef_download_interrupt_reason_t = 7

// The file was in use. Too many files are opened at once. We have run out of
// memory.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_FILE_TRANSIENT_ERROR: cef_download_interrupt_reason_t = 10

// The file was blocked due to local policy.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_FILE_BLOCKED: cef_download_interrupt_reason_t = 11

// An attempt to check the safety of the download failed due to unexpected
// reasons. See http://crbug.com/153212.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_FILE_SECURITY_CHECK_FAILED: cef_download_interrupt_reason_t = 12

// An attempt was made to seek past the end of a file in opening
// a file (as part of resuming a previously interrupted download).
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_FILE_TOO_SHORT: cef_download_interrupt_reason_t = 13

// The partial file didn't match the expected hash.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_FILE_HASH_MISMATCH: cef_download_interrupt_reason_t = 14

// The source and the target of the download were the same.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_FILE_SAME_AS_SOURCE: cef_download_interrupt_reason_t = 15

// Generic network failure.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_NETWORK_FAILED: cef_download_interrupt_reason_t = 20

// The network operation timed out.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_NETWORK_TIMEOUT: cef_download_interrupt_reason_t = 21

// The network connection has been lost.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_NETWORK_DISCONNECTED: cef_download_interrupt_reason_t = 22

// The server has gone down.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_NETWORK_SERVER_DOWN: cef_download_interrupt_reason_t = 23

// The network request was invalid. This may be due to the original URL or a
// redirected URL:
// - Having an unsupported scheme.
// - Being an invalid URL.
// - Being disallowed by policy.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_NETWORK_INVALID_REQUEST: cef_download_interrupt_reason_t = 24

// The server indicates that the operation has failed (generic).
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_SERVER_FAILED: cef_download_interrupt_reason_t = 30

// The server does not support range requests.
// Internal use only:  must restart from the beginning.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_SERVER_NO_RANGE: cef_download_interrupt_reason_t = 31

// The server does not have the requested data.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_SERVER_BAD_CONTENT: cef_download_interrupt_reason_t = 33

// Server didn't authorize access to resource.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_SERVER_UNAUTHORIZED: cef_download_interrupt_reason_t = 34

// Server certificate problem.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_SERVER_CERT_PROBLEM: cef_download_interrupt_reason_t = 35

// Server access forbidden.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_SERVER_FORBIDDEN: cef_download_interrupt_reason_t = 36

// Unexpected server response. This might indicate that the responding server
// may not be the intended server.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_SERVER_UNREACHABLE: cef_download_interrupt_reason_t = 37

// The server sent fewer bytes than the content-length header. It may
// indicate that the connection was closed prematurely, or the Content-Length
// header was invalid. The download is only interrupted if strong validators
// are present. Otherwise, it is treated as finished.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_SERVER_CONTENT_LENGTH_MISMATCH: cef_download_interrupt_reason_t = 38

// An unexpected cross-origin redirect happened.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_SERVER_CROSS_ORIGIN_REDIRECT: cef_download_interrupt_reason_t = 39

// The user canceled the download.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_USER_CANCELED: cef_download_interrupt_reason_t = 40

// The user shut down the browser.
// Internal use only:  resume pending downloads if possible.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_USER_SHUTDOWN: cef_download_interrupt_reason_t = 41

// The browser crashed.
// Internal use only:  resume pending downloads if possible.
public const cef_download_interrupt_reason_t_CEF_DOWNLOAD_INTERRUPT_REASON_CRASH: cef_download_interrupt_reason_t = 50

// Download interrupt reasons. Should be kept in sync with
// Chromium's download::DownloadInterruptReason type.
public type cef_download_interrupt_reason_t = UInt32
// cef_download_interrupt_reason_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

/// Structure representing a draggable region.
@C
public struct _cef_draggable_region_t {
    ///
    /// Bounds of the region.
    ///cef_rect_t bounds;
    public var bounds: cef_rect_t = cef_rect_t()
    ///
    /// True (1) this this region is draggable and false (0) otherwise.
    ///int draggable;
    public var draggable: Int32 = 0
}

public type cef_draggable_region_t = _cef_draggable_region_t

// cef_focus_source_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// The source is explicit navigation via the API (LoadURL(), etc).
public const cef_focus_source_t_FOCUS_SOURCE_NAVIGATION: cef_focus_source_t = 0

//
// The source is a system-generated focus event.
public const cef_focus_source_t_FOCUS_SOURCE_SYSTEM: cef_focus_source_t = 1

// Focus sources.
public type cef_focus_source_t = UInt32
// cef_focus_source_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_permission_request_result_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// Accept the permission request as an explicit user action.
public const cef_permission_request_result_t_CEF_PERMISSION_RESULT_ACCEPT: cef_permission_request_result_t = 0

//
// Deny the permission request as an explicit user action.
public const cef_permission_request_result_t_CEF_PERMISSION_RESULT_DENY: cef_permission_request_result_t = 1

//
// Dismiss the permission request as an explicit user action.
public const cef_permission_request_result_t_CEF_PERMISSION_RESULT_DISMISS: cef_permission_request_result_t = 2

//
// Ignore the permission request. If the prompt remains unhandled (e.g.
// OnShowPermissionPrompt returns false and there is no default permissions
// UI) then any related promises may remain unresolved.
public const cef_permission_request_result_t_CEF_PERMISSION_RESULT_IGNORE: cef_permission_request_result_t = 3

// Permission request results.
public type cef_permission_request_result_t = UInt32
// cef_permission_request_result_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_jsdialog_type_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_jsdialog_type_t_JSDIALOGTYPE_ALERT: cef_jsdialog_type_t = 0
public const cef_jsdialog_type_t_JSDIALOGTYPE_CONFIRM: cef_jsdialog_type_t = 1
public const cef_jsdialog_type_t_JSDIALOGTYPE_PROMPT: cef_jsdialog_type_t = 2

// Supported JavaScript dialog types.
public type cef_jsdialog_type_t = UInt32
// cef_jsdialog_type_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

/// Popup window features.
@C
public struct _cef_popup_features_t {
    //   int x;
    //   int xSet;
    //   int y;
    //   int ySet;
    //   int width;
    //   int widthSet;
    //   int height;
    //   int heightSet;
    public var x: Int32 = 0
    public var xSet: Int32 = 0
    public var y: Int32 = 0
    public var ySet: Int32 = 0
    public var width: Int32 = 0
    public var widthSet: Int32 = 0
    public var height: Int32 = 0
    public var heightSet: Int32 = 0

    /// True (1) if browser interface elements should be hidden.
    //   int isPopup;
    public var isPopup: Int32 = 0
}

public type cef_popup_features_t = _cef_popup_features_t

// cef_color_model_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_color_model_t_COLOR_MODEL_UNKNOWN: cef_color_model_t = 0
public const cef_color_model_t_COLOR_MODEL_GRAY: cef_color_model_t = 1
public const cef_color_model_t_COLOR_MODEL_COLOR: cef_color_model_t = 2
public const cef_color_model_t_COLOR_MODEL_CMYK: cef_color_model_t = 3
public const cef_color_model_t_COLOR_MODEL_CMY: cef_color_model_t = 4
public const cef_color_model_t_COLOR_MODEL_KCMY: cef_color_model_t = 5
public const cef_color_model_t_COLOR_MODEL_CMY_K: cef_color_model_t = 6
public const cef_color_model_t_COLOR_MODEL_BLACK: cef_color_model_t = 7
public const cef_color_model_t_COLOR_MODEL_GRAYSCALE: cef_color_model_t = 8
public const cef_color_model_t_COLOR_MODEL_RGB: cef_color_model_t = 9
public const cef_color_model_t_COLOR_MODEL_RGB16: cef_color_model_t = 10
public const cef_color_model_t_COLOR_MODEL_RGBA: cef_color_model_t = 11
public const cef_color_model_t_COLOR_MODEL_COLORMODE_COLOR: cef_color_model_t = 12
public const cef_color_model_t_COLOR_MODEL_COLORMODE_MONOCHROME: cef_color_model_t = 13
public const cef_color_model_t_COLOR_MODEL_HP_COLOR_COLOR: cef_color_model_t = 14
public const cef_color_model_t_COLOR_MODEL_HP_COLOR_BLACK: cef_color_model_t = 15
public const cef_color_model_t_COLOR_MODEL_PRINTOUTMODE_NORMAL: cef_color_model_t = 16
public const cef_color_model_t_COLOR_MODEL_PRINTOUTMODE_NORMAL_GRAY: cef_color_model_t = 17
public const cef_color_model_t_COLOR_MODEL_PROCESSCOLORMODEL_CMYK: cef_color_model_t = 18
public const cef_color_model_t_COLOR_MODEL_PROCESSCOLORMODEL_GREYSCALE: cef_color_model_t = 19
public const cef_color_model_t_COLOR_MODEL_PROCESSCOLORMODEL_RGB: cef_color_model_t = 20

// Print job color mode values.
public type cef_color_model_t = UInt32
// cef_color_model_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

//cef_duplex_mode_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_duplex_mode_t_DUPLEX_MODE_UNKNOWN: cef_duplex_mode_t = -1
public const cef_duplex_mode_t_DUPLEX_MODE_SIMPLEX: cef_duplex_mode_t = 0
public const cef_duplex_mode_t_DUPLEX_MODE_LONG_EDGE: cef_duplex_mode_t = 1
public const cef_duplex_mode_t_DUPLEX_MODE_SHORT_EDGE: cef_duplex_mode_t = 2

// Print job duplex mode values.
public type cef_duplex_mode_t = Int32
// cef_duplex_mode_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

/// Screen information used when window rendering is disabled. This structure is
/// passed as a parameter to CefRenderHandler::GetScreenInfo and should be
/// filled in by the client.
@C
public struct _cef_screen_info_t {
    ///
    /// Device scale factor. Specifies the ratio between physical and logical
    /// pixels.
    ///float device_scale_factor;
    public var device_scale_factor: Float32 = 0.0
    ///
    /// The screen depth in bits per pixel.
    /// int depth;
    public var depth: Int32 = 0
    ///
    /// The bits per color component. This assumes that the colors are balanced
    /// equally.
    ///  int depth_per_component;
    public var depth_per_component: Int32 = 0
    ///
    /// This can be true for black and white printers.
    /// int is_monochrome;
    public var is_monochrome: Int32 = 0
    ///
    /// This is set from the rcMonitor member of MONITORINFOEX, to whit:
    ///   "A RECT structure that specifies the display monitor rectangle,
    ///   expressed in virtual-screen coordinates. Note that if the monitor
    ///   is not the primary display monitor, some of the rectangle's
    ///   coordinates may be negative values."
    //
    /// The |rect| and |available_rect| properties are used to determine the
    /// available surface for rendering popup views.
    /// cef_rect_t rect;
    public var rect: cef_rect_t = cef_rect_t()
    ///
    /// This is set from the rcWork member of MONITORINFOEX, to whit:
    ///   "A RECT structure that specifies the work area rectangle of the
    ///   display monitor that can be used by applications, expressed in
    ///   virtual-screen coordinates. Windows uses this rectangle to
    ///   maximize an application on the monitor. The rest of the area in
    ///   rcMonitor contains system windows such as the task bar and side
    ///   bars. Note that if the monitor is not the primary display monitor,
    ///   some of the rectangle's coordinates may be negative values".
    //
    /// The |rect| and |available_rect| properties are used to determine the
    /// available surface for rendering popup views.
    ///cef_rect_t available_rect;
    public var available_rect: cef_rect_t = cef_rect_t()
}

public type cef_screen_info_t = _cef_screen_info_t

//cef_horizontal_alignment_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// Align the text's left edge with that of its display area.
public const cef_horizontal_alignment_t_CEF_HORIZONTAL_ALIGNMENT_LEFT: cef_horizontal_alignment_t = 0

//
// Align the text's center with that of its display area.
public const cef_horizontal_alignment_t_CEF_HORIZONTAL_ALIGNMENT_CENTER: cef_horizontal_alignment_t = 1

//
// Align the text's right edge with that of its display area.
public const cef_horizontal_alignment_t_CEF_HORIZONTAL_ALIGNMENT_RIGHT: cef_horizontal_alignment_t = 2

// Specifies the horizontal text alignment mode.
public type cef_horizontal_alignment_t = UInt32
// cef_horizontal_alignment_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

@C
public struct _cef_touch_handle_state_t {
    ///
    /// Touch handle id. Increments for each new touch handle.
    ///  int touch_handle_id;
    public var touch_handle_id: Int32 = 0
    ///
    /// Combination of cef_touch_handle_state_flags_t values indicating what state
    /// is set.
    /// uint32_t flags;
    public var flags: UInt32 = 0
    ///
    /// Enabled state. Only set if |flags| contains CEF_THS_FLAG_ENABLED.
    /// int enabled;
    public var enabled: Int32 = 0
    ///
    /// Orientation state. Only set if |flags| contains CEF_THS_FLAG_ORIENTATION.
    ///
    //   cef_horizontal_alignment_t orientation;
    //   int mirror_vertical;
    //   int mirror_horizontal;
    public var orientation: cef_horizontal_alignment_t = cef_horizontal_alignment_t_CEF_HORIZONTAL_ALIGNMENT_LEFT

    ///
    /// Origin state. Only set if |flags| contains CEF_THS_FLAG_ORIGIN.
    /// cef_point_t origin;
    public var origin: cef_point_t = cef_point_t()
    ///
    /// Alpha state. Only set if |flags| contains CEF_THS_FLAG_ALPHA.
    /// float alpha;
    public var alpha: Float32 = 0.0
}

public type cef_touch_handle_state_t = _cef_touch_handle_state_t

// cef_text_input_mode_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_text_input_mode_t_CEF_TEXT_INPUT_MODE_DEFAULT: cef_text_input_mode_t = 0
public const cef_text_input_mode_t_CEF_TEXT_INPUT_MODE_NONE: cef_text_input_mode_t = 1
public const cef_text_input_mode_t_CEF_TEXT_INPUT_MODE_TEXT: cef_text_input_mode_t = 2
public const cef_text_input_mode_t_CEF_TEXT_INPUT_MODE_TEL: cef_text_input_mode_t = 3
public const cef_text_input_mode_t_CEF_TEXT_INPUT_MODE_URL: cef_text_input_mode_t = 4
public const cef_text_input_mode_t_CEF_TEXT_INPUT_MODE_EMAIL: cef_text_input_mode_t = 5
public const cef_text_input_mode_t_CEF_TEXT_INPUT_MODE_NUMERIC: cef_text_input_mode_t = 6
public const cef_text_input_mode_t_CEF_TEXT_INPUT_MODE_DECIMAL: cef_text_input_mode_t = 7
public const cef_text_input_mode_t_CEF_TEXT_INPUT_MODE_SEARCH: cef_text_input_mode_t = 8
public const cef_text_input_mode_t_CEF_TEXT_INPUT_MODE_MAX: cef_text_input_mode_t = 8

// Input mode of a virtual keyboard. These constants match their equivalents
// in Chromium's text_input_mode.h and should not be renumbered.
// See https://html.spec.whatwg.org/#input-modalities:-the-inputmode-attribute
public type cef_text_input_mode_t = UInt32
// cef_text_input_mode_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_return_value_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// Cancel immediately.
public const cef_return_value_t_RV_CANCEL: cef_return_value_t = 0

//
// Continue immediately.
public const cef_return_value_t_RV_CONTINUE: cef_return_value_t = 1

//
// Continue asynchronously (usually via a callback).
public const cef_return_value_t_RV_CONTINUE_ASYNC: cef_return_value_t = 2

// Return value types.
public type cef_return_value_t = UInt32
// cef_return_value_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_response_filter_status_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// Some or all of the pre-filter data was read successfully but more data is
// needed in order to continue filtering (filtered output is pending).
public const cef_response_filter_status_t_RESPONSE_FILTER_NEED_MORE_DATA: cef_response_filter_status_t = 0

//
// Some or all of the pre-filter data was read successfully and all available
// filtered output has been written.
public const cef_response_filter_status_t_RESPONSE_FILTER_DONE: cef_response_filter_status_t = 1

//
// An error occurred during filtering.
public const cef_response_filter_status_t_RESPONSE_FILTER_ERROR: cef_response_filter_status_t = 2

// Return values for CefResponseFilter::Filter().
public type cef_response_filter_status_t = UInt32
// cef_response_filter_status_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_termination_status_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// Non-zero exit status.
public const cef_termination_status_t_TS_ABNORMAL_TERMINATION: cef_termination_status_t = 0

//
// SIGKILL or task manager kill.
public const cef_termination_status_t_TS_PROCESS_WAS_KILLED: cef_termination_status_t = 1

//
// Segmentation fault.
public const cef_termination_status_t_TS_PROCESS_CRASHED: cef_termination_status_t = 2

//
// Out of memory. Some platforms may use TS_PROCESS_CRASHED instead.
public const cef_termination_status_t_TS_PROCESS_OOM: cef_termination_status_t = 3

//
// Child process never launched.
public const cef_termination_status_t_TS_LAUNCH_FAILED: cef_termination_status_t = 4

//
// On Windows, the OS terminated the process due to code integrity failure.
public const cef_termination_status_t_TS_INTEGRITY_FAILURE: cef_termination_status_t = 5

// Process termination status values.
public type cef_termination_status_t = UInt32
// cef_termination_status_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_alpha_type_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// No transparency. The alpha component is ignored.
public const cef_alpha_type_t_CEF_ALPHA_TYPE_OPAQUE: cef_alpha_type_t = 0

//
// Transparency with pre-multiplied alpha component.
public const cef_alpha_type_t_CEF_ALPHA_TYPE_PREMULTIPLIED: cef_alpha_type_t = 1

//
// Transparency with post-multiplied alpha component.
public const cef_alpha_type_t_CEF_ALPHA_TYPE_POSTMULTIPLIED: cef_alpha_type_t = 2

// Describes how to interpret the alpha component of a pixel.
public type cef_alpha_type_t = UInt32
// cef_alpha_type_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

//cef_v8_propertyattribute_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// Writeable, Enumerable, Configurable
public const cef_v8_propertyattribute_t_V8_PROPERTY_ATTRIBUTE_NONE: cef_v8_propertyattribute_t = 0

//
// Not writeable
public const cef_v8_propertyattribute_t_V8_PROPERTY_ATTRIBUTE_READONLY: cef_v8_propertyattribute_t = 1 << 0

//
// Not enumerable
public const cef_v8_propertyattribute_t_V8_PROPERTY_ATTRIBUTE_DONTENUM: cef_v8_propertyattribute_t = 1 << 1

//
// Not configurable
public const cef_v8_propertyattribute_t_V8_PROPERTY_ATTRIBUTE_DONTDELETE: cef_v8_propertyattribute_t = 1 << 2

// V8 property attribute values.
public type cef_v8_propertyattribute_t = UInt32
// cef_v8_propertyattribute_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_menu_anchor_position_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_menu_anchor_position_t_CEF_MENU_ANCHOR_TOPLEFT: cef_menu_anchor_position_t = 0
public const cef_menu_anchor_position_t_CEF_MENU_ANCHOR_TOPRIGHT: cef_menu_anchor_position_t = 1
public const cef_menu_anchor_position_t_CEF_MENU_ANCHOR_BOTTOMCENTER: cef_menu_anchor_position_t = 2

// Specifies how a menu will be anchored for non-RTL languages. The opposite
// position will be used for RTL languages.
public type cef_menu_anchor_position_t = UInt32
// cef_menu_anchor_position_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_button_state_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_button_state_t_CEF_BUTTON_STATE_NORMAL: cef_button_state_t = 0
public const cef_button_state_t_CEF_BUTTON_STATE_HOVERED: cef_button_state_t = 1
public const cef_button_state_t_CEF_BUTTON_STATE_PRESSED: cef_button_state_t = 2
public const cef_button_state_t_CEF_BUTTON_STATE_DISABLED: cef_button_state_t = 3

// Specifies the button display state.
public type cef_button_state_t = UInt32
// cef_button_state_t><<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_text_style_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_text_style_t_CEF_TEXT_STYLE_BOLD: cef_text_style_t = 0
public const cef_text_style_t_CEF_TEXT_STYLE_ITALIC: cef_text_style_t = 1
public const cef_text_style_t_CEF_TEXT_STYLE_STRIKE: cef_text_style_t = 2
public const cef_text_style_t_CEF_TEXT_STYLE_DIAGONAL_STRIKE: cef_text_style_t = 3
public const cef_text_style_t_CEF_TEXT_STYLE_UNDERLINE: cef_text_style_t = 4

// Text style types. Should be kepy in sync with gfx::TextStyle.
public type cef_text_style_t = UInt32
// cef_text_style_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_text_field_commands_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_text_field_commands_t_CEF_TFC_CUT: cef_text_field_commands_t = 1
public const cef_text_field_commands_t_CEF_TFC_COPY: cef_text_field_commands_t = 2
public const cef_text_field_commands_t_CEF_TFC_PASTE: cef_text_field_commands_t = 3
public const cef_text_field_commands_t_CEF_TFC_UNDO: cef_text_field_commands_t = 4
public const cef_text_field_commands_t_CEF_TFC_DELETE: cef_text_field_commands_t = 5
public const cef_text_field_commands_t_CEF_TFC_SELECT_ALL: cef_text_field_commands_t = 6

// Represents commands available to TextField.
public type cef_text_field_commands_t = UInt32
// cef_text_field_commands_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_axis_alignment_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// Child views will be left/top-aligned.
public const cef_axis_alignment_t_CEF_AXIS_ALIGNMENT_START: cef_axis_alignment_t = 0

// Child views will be center-aligned.
public const cef_axis_alignment_t_CEF_AXIS_ALIGNMENT_CENTER: cef_axis_alignment_t = 1

// Child views will be right/bottom-aligned.
public const cef_axis_alignment_t_CEF_AXIS_ALIGNMENT_END: cef_axis_alignment_t = 2

// Child views will be stretched to fit.
public const cef_axis_alignment_t_CEF_AXIS_ALIGNMENT_STRETCH: cef_axis_alignment_t = 3

// Specifies where along the axis the CefBoxLayout child views should be laid
// out. Should be kept in sync with Chromium's views::LayoutAlignment type.
public type cef_axis_alignment_t = UInt32
//cef_axis_alignment_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

/// Settings used when initializing a CefBoxLayout.
@C
public struct _cef_box_layout_settings_t {
    ///
    /// If true (1) the layout will be horizontal, otherwise the layout will be
    /// vertical.
    ///int horizontal;
    public var horizontal: Int32 = 0
    ///
    /// Adds additional horizontal space between the child view area and the host
    /// view border.
    ///  int inside_border_horizontal_spacing;
    public var inside_border_horizontal_spacing: Int32 = 0
    ///
    /// Adds additional vertical space between the child view area and the host
    /// view border.
    /// int inside_border_vertical_spacing;
    public var inside_border_vertical_spacing: Int32 = 0
    ///
    /// Adds additional space around the child view area.
    /// cef_insets_t inside_border_insets;
    public var inside_border_insets: cef_insets_t = cef_insets_t()
    ///
    /// Adds additional space between child views.
    /// int between_child_spacing;
    public var between_child_spacing: Int32 = 0
    ///
    /// Specifies where along the main axis the child views should be laid out.
    /// cef_axis_alignment_t main_axis_alignment;
    public var main_axis_alignment: cef_axis_alignment_t = cef_axis_alignment_t_CEF_AXIS_ALIGNMENT_START
    ///
    /// Specifies where along the cross axis the child views should be laid out.
    /// cef_axis_alignment_t cross_axis_alignment;
    public var cross_axis_alignment: cef_axis_alignment_t = cef_axis_alignment_t_CEF_AXIS_ALIGNMENT_START
    ///
    /// Minimum cross axis size.
    /// int minimum_cross_axis_size;
    public var minimum_cross_axis_size: Int32 = 0
    ///
    /// Default flex for views when none is specified via CefBoxLayout methods.
    /// Using the preferred size as the basis, free space along the main axis is
    /// distributed to views in the ratio of their flex weights. Similarly, if the
    /// views will overflow the parent, space is subtracted in these ratios. A
    /// flex of 0 means this view is not resized. Flex values must not be
    /// negative.
    /// int default_flex;
    public var default_flex: Int32 = 0
}

public type cef_box_layout_settings_t = _cef_box_layout_settings_t

// cef_docking_mode_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_docking_mode_t_CEF_DOCKING_MODE_TOP_LEFT: cef_docking_mode_t = 1
public const cef_docking_mode_t_CEF_DOCKING_MODE_TOP_RIGHT: cef_docking_mode_t = 2
public const cef_docking_mode_t_CEF_DOCKING_MODE_BOTTOM_LEFT: cef_docking_mode_t = 3
public const cef_docking_mode_t_CEF_DOCKING_MODE_BOTTOM_RIGHT: cef_docking_mode_t = 4
public const cef_docking_mode_t_CEF_DOCKING_MODE_CUSTOM: cef_docking_mode_t = 5

// Docking modes supported by CefWindow::AddOverlay.
public type cef_docking_mode_t = UInt32
// cef_docking_mode_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_show_state_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_show_state_t_CEF_SHOW_STATE_NORMAL: cef_show_state_t = 1
public const cef_show_state_t_CEF_SHOW_STATE_MINIMIZED: cef_show_state_t = 2
public const cef_show_state_t_CEF_SHOW_STATE_MAXIMIZED: cef_show_state_t = 3
public const cef_show_state_t_CEF_SHOW_STATE_FULLSCREEN: cef_show_state_t = 4
public const cef_show_state_t_CEF_SHOW_STATE_HIDDEN: cef_show_state_t = 5

// Show states supported by CefWindowDelegate::GetInitialShowState.
public type cef_show_state_t = UInt32
// cef_show_state_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

/// Linux window properties, such as X11's WM_CLASS or Wayland's app_id.
/// Those are passed to CefWindowDelegate, so the client can set them
/// for the CefWindow's top-level. Thus, allowing window managers to correctly
/// display the application's information (e.g., icons).
@C
public struct _cef_linux_window_properties_t {
    ///
    /// Main window's Wayland's app_id
    /// cef_string_t wayland_app_id;
    public var wayland_app_id: cef_string_t = cef_string_t()
    ///
    /// Main window's WM_CLASS_CLASS in X11
    /// cef_string_t wm_class_class;
    public var wm_class_class: cef_string_t = cef_string_t()
    ///
    /// Main window's WM_CLASS_NAME in X11
    /// cef_string_t wm_class_name;
    public var wm_class_name: cef_string_t = cef_string_t()
    ///
    /// Main window's WM_WINDOW_ROLE in X11
    /// cef_string_t wm_role_name;
    public var wm_role_name: cef_string_t = cef_string_t()
}

public type cef_linux_window_properties_t = _cef_linux_window_properties_t





// cef_chrome_toolbar_type_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_chrome_toolbar_type_t_CEF_CTT_NONE: cef_chrome_toolbar_type_t = 1
public const cef_chrome_toolbar_type_t_CEF_CTT_NORMAL: cef_chrome_toolbar_type_t = 2
public const cef_chrome_toolbar_type_t_CEF_CTT_LOCATION: cef_chrome_toolbar_type_t = 3

// Chrome toolbar types.
public type cef_chrome_toolbar_type_t = UInt32
// cef_chrome_toolbar_type_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<


// cef_gesture_command_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_gesture_command_t_CEF_GESTURE_COMMAND_BACK: cef_gesture_command_t = 0
public const cef_gesture_command_t_CEF_GESTURE_COMMAND_FORWARD: cef_gesture_command_t = 1

// Specifies the gesture commands.
public type cef_gesture_command_t = UInt32
// cef_gesture_command_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_color_variant_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_color_variant_t_CEF_COLOR_VARIANT_SYSTEM: cef_color_variant_t = 0
public const cef_color_variant_t_CEF_COLOR_VARIANT_LIGHT: cef_color_variant_t = 1
public const cef_color_variant_t_CEF_COLOR_VARIANT_DARK: cef_color_variant_t = 2
public const cef_color_variant_t_CEF_COLOR_VARIANT_TONAL_SPOT: cef_color_variant_t = 3
public const cef_color_variant_t_CEF_COLOR_VARIANT_NEUTRAL: cef_color_variant_t = 4
public const cef_color_variant_t_CEF_COLOR_VARIANT_VIBRANT: cef_color_variant_t = 5
public const cef_color_variant_t_CEF_COLOR_VARIANT_EXPRESSIVE: cef_color_variant_t = 6

// Specifies the color variants supported by
// CefRequestContext::SetChromeThemeColor.
public type cef_color_variant_t = UInt32
// cef_color_variant_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<


/// Device information for a MediaSink object.
@C
public struct _cef_media_sink_device_info_t {
//   cef_string_t ip_address;
//   int port;
//   cef_string_t model_name;
public var ip_address: cef_string_t = cef_string_t()
public var port: Int32 = 0
public var model_name: cef_string_t = cef_string_t()
} 

public type cef_media_sink_device_info_t = _cef_media_sink_device_info_t

// cef_media_sink_icon_type_tf>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_media_sink_icon_type_t_CEF_MSIT_CAST: cef_media_sink_icon_type_t = 0
public const cef_media_sink_icon_type_t_CEF_MSIT_CAST_AUDIO_GROUP: cef_media_sink_icon_type_t = 1
public const cef_media_sink_icon_type_t_CEF_MSIT_CAST_AUDIO: cef_media_sink_icon_type_t = 2
public const cef_media_sink_icon_type_t_CEF_MSIT_MEETING: cef_media_sink_icon_type_t = 3
public const cef_media_sink_icon_type_t_CEF_MSIT_HANGOUT: cef_media_sink_icon_type_t = 4
public const cef_media_sink_icon_type_t_CEF_MSIT_EDUCATION: cef_media_sink_icon_type_t = 5
public const cef_media_sink_icon_type_t_CEF_MSIT_WIRED_DISPLAY: cef_media_sink_icon_type_t = 6
public const cef_media_sink_icon_type_t_CEF_MSIT_GENERIC: cef_media_sink_icon_type_t = 7
public const cef_media_sink_icon_type_t_CEF_MSIT_TOTAL_COUNT: cef_media_sink_icon_type_t = 8

// Icon types for a MediaSink object. Should be kept in sync with Chromium's
// media_router::SinkIconType type.
public type cef_media_sink_icon_type_t = UInt32
// cef_media_sink_icon_type_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<


//cef_media_route_connection_state_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_media_route_connection_state_t_CEF_MRCS_UNKNOWN: cef_media_route_connection_state_t = 0
public const cef_media_route_connection_state_t_CEF_MRCS_CONNECTING: cef_media_route_connection_state_t = 1
public const cef_media_route_connection_state_t_CEF_MRCS_CONNECTED: cef_media_route_connection_state_t = 2
public const cef_media_route_connection_state_t_CEF_MRCS_CLOSED: cef_media_route_connection_state_t = 3
public const cef_media_route_connection_state_t_CEF_MRCS_TERMINATED: cef_media_route_connection_state_t = 4

// Connection state for a MediaRoute object.
public type cef_media_route_connection_state_t = UInt32
// cef_media_route_connection_state_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

//cef_media_route_create_result_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_media_route_create_result_t_CEF_MRCR_UNKNOWN_ERROR: cef_media_route_create_result_t = 0
public const cef_media_route_create_result_t_CEF_MRCR_OK: cef_media_route_create_result_t = 1
public const cef_media_route_create_result_t_CEF_MRCR_TIMED_OUT: cef_media_route_create_result_t = 2
public const cef_media_route_create_result_t_CEF_MRCR_ROUTE_NOT_FOUND: cef_media_route_create_result_t = 3
public const cef_media_route_create_result_t_CEF_MRCR_SINK_NOT_FOUND: cef_media_route_create_result_t = 4
public const cef_media_route_create_result_t_CEF_MRCR_INVALID_ORIGIN: cef_media_route_create_result_t = 5
public const cef_media_route_create_result_t_CEF_MRCR_NO_SUPPORTED_PROVIDER: cef_media_route_create_result_t = 7
public const cef_media_route_create_result_t_CEF_MRCR_CANCELLED: cef_media_route_create_result_t = 8
public const cef_media_route_create_result_t_CEF_MRCR_ROUTE_ALREADY_EXISTS: cef_media_route_create_result_t = 9
public const cef_media_route_create_result_t_CEF_MRCR_ROUTE_ALREADY_TERMINATED: cef_media_route_create_result_t = 11

// Result codes for CefMediaRouter::CreateRoute. Should be kept in sync with
// Chromium's media_router::mojom::RouteRequestResultCode type.
public type cef_media_route_create_result_t = UInt32
// cef_media_route_create_result_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<