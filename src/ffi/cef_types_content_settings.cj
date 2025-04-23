package cef.ffi

// cef_content_setting_types_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// provided context. However, it may be overridden by other settings. This
// enum should NOT be read directly to determine whether cookies are enabled;
// the client should instead rely on the CookieSettings API.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_COOKIES: cef_content_setting_types_t = 0

// provided context. However, it may be overridden by other settings. This
// enum should NOT be read directly to determine whether cookies are enabled;
// the client should instead rely on the CookieSettings API.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_IMAGES: cef_content_setting_types_t = 1

// provided context. However, it may be overridden by other settings. This
// enum should NOT be read directly to determine whether cookies are enabled;
// the client should instead rely on the CookieSettings API.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_JAVASCRIPT: cef_content_setting_types_t = 2

// This setting governs both popups and unwanted redirects like tab-unders
// and framebusting.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_POPUPS: cef_content_setting_types_t = 3

// This setting governs both popups and unwanted redirects like tab-unders
// and framebusting.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_GEOLOCATION: cef_content_setting_types_t = 4

// This setting governs both popups and unwanted redirects like tab-unders
// and framebusting.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_NOTIFICATIONS: cef_content_setting_types_t = 5

// This setting governs both popups and unwanted redirects like tab-unders
// and framebusting.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_AUTO_SELECT_CERTIFICATE: cef_content_setting_types_t = 6

// This setting governs both popups and unwanted redirects like tab-unders
// and framebusting.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_MIXEDSCRIPT: cef_content_setting_types_t = 7

// This setting governs both popups and unwanted redirects like tab-unders
// and framebusting.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_MEDIASTREAM_MIC: cef_content_setting_types_t = 8

// This setting governs both popups and unwanted redirects like tab-unders
// and framebusting.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_MEDIASTREAM_CAMERA: cef_content_setting_types_t = 9

// This setting governs both popups and unwanted redirects like tab-unders
// and framebusting.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_PROTOCOL_HANDLERS: cef_content_setting_types_t = 10

// This setting governs both popups and unwanted redirects like tab-unders
// and framebusting.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_DEPRECATED_PPAPI_BROKER: cef_content_setting_types_t = 11

// This setting governs both popups and unwanted redirects like tab-unders
// and framebusting.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_AUTOMATIC_DOWNLOADS: cef_content_setting_types_t = 12

// Advanced device-specific functions on MIDI devices. MIDI-SysEx
// communications can be used for changing the MIDI device's persistent state
// such as firmware.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_MIDI_SYSEX: cef_content_setting_types_t = 13

// Advanced device-specific functions on MIDI devices. MIDI-SysEx
// communications can be used for changing the MIDI device's persistent state
// such as firmware.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_SSL_CERT_DECISIONS: cef_content_setting_types_t = 14

// Advanced device-specific functions on MIDI devices. MIDI-SysEx
// communications can be used for changing the MIDI device's persistent state
// such as firmware.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_PROTECTED_MEDIA_IDENTIFIER: cef_content_setting_types_t = 15

// Advanced device-specific functions on MIDI devices. MIDI-SysEx
// communications can be used for changing the MIDI device's persistent state
// such as firmware.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_APP_BANNER: cef_content_setting_types_t = 16

// Advanced device-specific functions on MIDI devices. MIDI-SysEx
// communications can be used for changing the MIDI device's persistent state
// such as firmware.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_SITE_ENGAGEMENT: cef_content_setting_types_t = 17

// Advanced device-specific functions on MIDI devices. MIDI-SysEx
// communications can be used for changing the MIDI device's persistent state
// such as firmware.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_DURABLE_STORAGE: cef_content_setting_types_t = 18

// Advanced device-specific functions on MIDI devices. MIDI-SysEx
// communications can be used for changing the MIDI device's persistent state
// such as firmware.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_USB_CHOOSER_DATA: cef_content_setting_types_t = 19

// Advanced device-specific functions on MIDI devices. MIDI-SysEx
// communications can be used for changing the MIDI device's persistent state
// such as firmware.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_BLUETOOTH_GUARD: cef_content_setting_types_t = 20

// Advanced device-specific functions on MIDI devices. MIDI-SysEx
// communications can be used for changing the MIDI device's persistent state
// such as firmware.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_BACKGROUND_SYNC: cef_content_setting_types_t = 21

// Advanced device-specific functions on MIDI devices. MIDI-SysEx
// communications can be used for changing the MIDI device's persistent state
// such as firmware.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_AUTOPLAY: cef_content_setting_types_t = 22

// Advanced device-specific functions on MIDI devices. MIDI-SysEx
// communications can be used for changing the MIDI device's persistent state
// such as firmware.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_IMPORTANT_SITE_INFO: cef_content_setting_types_t = 23

// Advanced device-specific functions on MIDI devices. MIDI-SysEx
// communications can be used for changing the MIDI device's persistent state
// such as firmware.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_PERMISSION_AUTOBLOCKER_DATA: cef_content_setting_types_t = 24

// Advanced device-specific functions on MIDI devices. MIDI-SysEx
// communications can be used for changing the MIDI device's persistent state
// such as firmware.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_ADS: cef_content_setting_types_t = 25

// Website setting which stores metadata for the subresource filter to aid in
// decisions for whether or not to show the UI.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_ADS_DATA: cef_content_setting_types_t = 26

// MIDI stands for Musical Instrument Digital Interface. It is a standard
// that allows electronic musical instruments, computers, and other devices
// to communicate with each other.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_MIDI: cef_content_setting_types_t = 27

// This content setting type is for caching password protection service's
// verdicts of each origin.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_PASSWORD_PROTECTION: cef_content_setting_types_t = 28

// Website setting which stores engagement data for media related to a
// specific origin.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_MEDIA_ENGAGEMENT: cef_content_setting_types_t = 29

// Content setting which stores whether or not the site can play audible
// sound. This will not block playback but instead the user will not hear it.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_SOUND: cef_content_setting_types_t = 30

// Website setting which stores the list of client hints that the origin
// requested the browser to remember. The browser is expected to send all
// client hints in the HTTP request headers for every resource requested
// from that origin.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_CLIENT_HINTS: cef_content_setting_types_t = 31

// Generic Sensor API covering ambient-light-sensor, accelerometer, gyroscope
// and magnetometer are all mapped to a single content_settings_type.
// Setting for the Generic Sensor API covering ambient-light-sensor,
// accelerometer, gyroscope and magnetometer. These are all mapped to a
// single ContentSettingsType.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_SENSORS: cef_content_setting_types_t = 32

// Content setting which stores whether or not the user has granted the site
// permission to respond to accessibility events, which can be used to
// provide a custom accessibility experience. Requires explicit user consent
// because some users may not want sites to know they're using assistive
// technology. Deprecated in M131.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_DEPRECATED_ACCESSIBILITY_EVENTS: cef_content_setting_types_t = 33

// Used to store whether to allow a website to install a payment handler.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_PAYMENT_HANDLER: cef_content_setting_types_t = 34

// Content setting which stores whether to allow sites to ask for permission
// to access USB devices. If this is allowed specific device permissions are
// stored under USB_CHOOSER_DATA.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_USB_GUARD: cef_content_setting_types_t = 35

// Nothing is stored in this setting at present. Please refer to
// BackgroundFetchPermissionContext for details on how this permission
// is ascertained.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_BACKGROUND_FETCH: cef_content_setting_types_t = 36

// Website setting which stores the amount of times the user has dismissed
// intent picker UI without explicitly choosing an option.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_INTENT_PICKER_DISPLAY: cef_content_setting_types_t = 37

// Used to store whether to allow a website to detect user active/idle state.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_IDLE_DETECTION: cef_content_setting_types_t = 38

// Content settings for access to serial ports. The "guard" content setting
// stores whether to allow sites to ask for permission to access a port. The
// permissions granted to access particular ports are stored in the "chooser
// data" website setting.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_SERIAL_GUARD: cef_content_setting_types_t = 39

// Content settings for access to serial ports. The "guard" content setting
// stores whether to allow sites to ask for permission to access a port. The
// permissions granted to access particular ports are stored in the "chooser
// data" website setting.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_SERIAL_CHOOSER_DATA: cef_content_setting_types_t = 40

// Nothing is stored in this setting at present. Please refer to
// PeriodicBackgroundSyncPermissionContext for details on how this permission
// is ascertained.
// This content setting is not registered because it does not require access
// to any existing providers.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_PERIODIC_BACKGROUND_SYNC: cef_content_setting_types_t = 41

// Content setting which stores whether to allow sites to ask for permission
// to do Bluetooth scanning.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_BLUETOOTH_SCANNING: cef_content_setting_types_t = 42

// Content settings for access to HID devices. The "guard" content setting
// stores whether to allow sites to ask for permission to access a device.
// The permissions granted to access particular devices are stored in the
// "chooser data" website setting.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_HID_GUARD: cef_content_setting_types_t = 43

// Content settings for access to HID devices. The "guard" content setting
// stores whether to allow sites to ask for permission to access a device.
// The permissions granted to access particular devices are stored in the
// "chooser data" website setting.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_HID_CHOOSER_DATA: cef_content_setting_types_t = 44

// Wake Lock API, which has two lock types: screen and system locks.
// Currently, screen locks do not need any additional permission, and system
// locks are always denied while the right UI is worked out.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_WAKE_LOCK_SCREEN: cef_content_setting_types_t = 45

// Wake Lock API, which has two lock types: screen and system locks.
// Currently, screen locks do not need any additional permission, and system
// locks are always denied while the right UI is worked out.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_WAKE_LOCK_SYSTEM: cef_content_setting_types_t = 46

// Legacy SameSite cookie behavior. This disables SameSite=Lax-by-default,
// SameSite=None requires Secure, and Schemeful Same-Site, forcing the
// legacy behavior wherein 1) cookies that don't specify SameSite are treated
// as SameSite=None, 2) SameSite=None cookies are not required to be Secure,
// and 3) schemeful same-site is not active.
//
// This will also be used to revert to legacy behavior when future changes
// in cookie handling are introduced.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_LEGACY_COOKIE_ACCESS: cef_content_setting_types_t = 47

// Content settings which stores whether to allow sites to ask for permission
// to save changes to an original file selected by the user through the
// File System Access API.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_FILE_SYSTEM_WRITE_GUARD: cef_content_setting_types_t = 48

// Used to store whether to allow a website to exchange data with NFC
// devices.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_NFC: cef_content_setting_types_t = 49

// Website setting to store permissions granted to access particular
// Bluetooth devices.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_BLUETOOTH_CHOOSER_DATA: cef_content_setting_types_t = 50

// Full access to the system clipboard (sanitized read without user gesture,
// and unsanitized read and write with user gesture).
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_CLIPBOARD_READ_WRITE: cef_content_setting_types_t = 51

// This is special-cased in the permissions layer to always allow, and as
// such doesn't have associated prefs data.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_CLIPBOARD_SANITIZED_WRITE: cef_content_setting_types_t = 52

// This content setting type is for caching safe browsing real time url
// check's verdicts of each origin.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_SAFE_BROWSING_URL_CHECK_DATA: cef_content_setting_types_t = 53

// Used to store whether a site is allowed to request AR or VR sessions with
// the WebXr Device API.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_VR: cef_content_setting_types_t = 54

// Used to store whether a site is allowed to request AR or VR sessions with
// the WebXr Device API.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_AR: cef_content_setting_types_t = 55

// Content setting which stores whether to allow site to open and read files
// and directories selected through the File System Access API.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_FILE_SYSTEM_READ_GUARD: cef_content_setting_types_t = 56

// Access to first party storage in a third-party context. Exceptions are
// scoped to the combination of requesting/top-level origin, and are managed
// through the Storage Access API. For the time being, this content setting
// exists in parallel to third-party cookie rules stored in COOKIES.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_STORAGE_ACCESS: cef_content_setting_types_t = 57

// Content setting which stores whether to allow a site to control camera
// movements. It does not give access to camera.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_CAMERA_PAN_TILT_ZOOM: cef_content_setting_types_t = 58

// Content setting for Screen Enumeration and Screen Detail functionality.
// Permits access to detailed multi-screen information, like size and
// position. Permits placing fullscreen and windowed content on specific
// screens. See also: https://w3c.github.io/window-placement
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_WINDOW_MANAGEMENT: cef_content_setting_types_t = 59

// Stores whether to allow insecure websites to make private network
// requests.
// See also: https://wicg.github.io/cors-rfc1918
// Set through enterprise policies only.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_INSECURE_PRIVATE_NETWORK: cef_content_setting_types_t = 60

// Content setting which stores whether or not a site can access low-level
// locally installed font data using the Local Fonts Access API.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_LOCAL_FONTS: cef_content_setting_types_t = 61

// Stores per-origin state for permission auto-revocation (for all permission
// types).
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_PERMISSION_AUTOREVOCATION_DATA: cef_content_setting_types_t = 62

// Stores per-origin state of the most recently selected directory for the
// use by the File System Access API.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_FILE_SYSTEM_LAST_PICKED_DIRECTORY: cef_content_setting_types_t = 63

// Controls access to the getDisplayMedia API.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_DISPLAY_CAPTURE: cef_content_setting_types_t = 64

// Website setting to store permissions metadata granted to paths on the
// local file system via the File System Access API.
// |FILE_SYSTEM_WRITE_GUARD| is the corresponding "guard" setting. The stored
// data represents valid permission only if
// |FILE_SYSTEM_ACCESS_EXTENDED_PERMISSION| is enabled via user opt-in.
// Otherwise, they represent "recently granted but revoked permission", which
// are used to restore the permission.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_FILE_SYSTEM_ACCESS_CHOOSER_DATA: cef_content_setting_types_t = 65

// Stores a grant that allows a relying party to send a request for identity
// information to specified identity providers, potentially through any
// anti-tracking measures that would otherwise prevent it. This setting is
// associated with the relying party's origin.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_FEDERATED_IDENTITY_SHARING: cef_content_setting_types_t = 66

// Whether to use the v8 optimized JIT for running JavaScript on the page.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_JAVASCRIPT_JIT: cef_content_setting_types_t = 67

// Content setting which stores user decisions to allow loading a site over
// HTTP. Entries are added by hostname when a user bypasses the HTTPS-First
// Mode interstitial warning when a site does not support HTTPS. Allowed
// hosts are exact hostname matches -- subdomains of a host on the allowlist
// must be separately allowlisted.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_HTTP_ALLOWED: cef_content_setting_types_t = 68

// Stores metadata related to form fill, such as e.g. whether user data was
// autofilled on a specific website.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_FORMFILL_METADATA: cef_content_setting_types_t = 69

// Setting to indicate that there is an active federated sign-in session
// between a specified relying party and a specified identity provider for
// a specified account. When this is present it allows access to session
// management capabilities between the sites. This setting is associated
// with the relying party's origin.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_DEPRECATED_FEDERATED_IDENTITY_ACTIVE_SESSION: cef_content_setting_types_t = 70

// Setting to indicate whether Chrome should automatically apply darkening to
// web content.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_AUTO_DARK_WEB_CONTENT: cef_content_setting_types_t = 71

// Setting to indicate whether Chrome should request the desktop view of a
// site instead of the mobile one.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_REQUEST_DESKTOP_SITE: cef_content_setting_types_t = 72

// Setting to indicate whether browser should allow signing into a website
// via the browser FedCM API.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_FEDERATED_IDENTITY_API: cef_content_setting_types_t = 73

// Stores notification interactions per origin for the past 90 days.
// Interactions per origin are pre-aggregated over seven-day windows: A
// notification interaction or display is assigned to the last Monday
// midnight in local time.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_NOTIFICATION_INTERACTIONS: cef_content_setting_types_t = 74

// Website setting which stores the last reduced accept language negotiated
// for a given origin, to be used on future visits to the origin.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_REDUCED_ACCEPT_LANGUAGE: cef_content_setting_types_t = 75

// Website setting which is used for NotificationPermissionReviewService to
// store origin blocklist from review notification permissions feature.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_NOTIFICATION_PERMISSION_REVIEW: cef_content_setting_types_t = 76

// Website setting to store permissions granted to access particular devices
// in private network.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_PRIVATE_NETWORK_GUARD: cef_content_setting_types_t = 77

// Website setting to store permissions granted to access particular devices
// in private network.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_PRIVATE_NETWORK_CHOOSER_DATA: cef_content_setting_types_t = 78

// Website setting which stores whether the browser has observed the user
// signing into an identity-provider based on observing the IdP-SignIn-Status
// HTTP header.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_FEDERATED_IDENTITY_IDENTITY_PROVIDER_SIGNIN_STATUS: cef_content_setting_types_t = 79

// Website setting which is used for UnusedSitePermissionsService to
// store revoked permissions of unused sites from unused site permissions
// feature.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_REVOKED_UNUSED_SITE_PERMISSIONS: cef_content_setting_types_t = 80

// Similar to STORAGE_ACCESS, but applicable at the page-level rather than
// being specific to a frame.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_TOP_LEVEL_STORAGE_ACCESS: cef_content_setting_types_t = 81

// Setting to indicate whether user has opted in to allowing auto re-authn
// via the FedCM API.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_FEDERATED_IDENTITY_AUTO_REAUTHN_PERMISSION: cef_content_setting_types_t = 82

// Website setting which stores whether the user has explicitly registered
// a website as an identity-provider.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_FEDERATED_IDENTITY_IDENTITY_PROVIDER_REGISTRATION: cef_content_setting_types_t = 83

// Content setting which is used to indicate whether anti-abuse functionality
// should be enabled.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_ANTI_ABUSE: cef_content_setting_types_t = 84

// Content setting used to indicate whether third-party storage partitioning
// should be enabled.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_THIRD_PARTY_STORAGE_PARTITIONING: cef_content_setting_types_t = 85

// Used to indicate whether HTTPS-First Mode is enabled on the hostname.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_HTTPS_ENFORCED: cef_content_setting_types_t = 86

// Setting for enabling the `getAllScreensMedia` API. Spec link:
// https://github.com/screen-share/capture-all-screens
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_ALL_SCREEN_CAPTURE: cef_content_setting_types_t = 87

// Stores per origin metadata for cookie controls.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_COOKIE_CONTROLS_METADATA: cef_content_setting_types_t = 88

// Content Setting for temporary 3PC accesses granted by user behavior
// heuristics.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_TPCD_HEURISTICS_GRANTS: cef_content_setting_types_t = 89

// Content Setting for 3PC accesses granted by metadata delivered via the
// component updater service. This type will only be used when
// `net::features::kTpcdMetadataGrants` is enabled.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_TPCD_METADATA_GRANTS: cef_content_setting_types_t = 90

// Content Setting for 3PC accesses granted via 3PC deprecation trial.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_TPCD_TRIAL: cef_content_setting_types_t = 91

// Content Setting for 3PC accesses granted via top-level 3PC deprecation
// trial. Similar to TPCD_TRIAL, but applicable at the page-level for the
// lifetime of the page that served the token, rather than being specific to
// a requesting-origin/top-level-site combination and persistent.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_TOP_LEVEL_TPCD_TRIAL: cef_content_setting_types_t = 92

// Content Setting for a first-party origin trial that allows websites to
// enable third-party cookie deprecation.
// ALLOW (default): no effect (e.g. third-party cookies allowed, if not
//                  blocked otherwise).
// BLOCK: third-party cookies blocked, but 3PCD mitigations enabled.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TOP_LEVEL_TPCD_ORIGIN_TRIAL: cef_content_setting_types_t = 93

// Content setting used to indicate whether entering picture-in-picture
// automatically should be enabled.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_AUTO_PICTURE_IN_PICTURE: cef_content_setting_types_t = 94

// Whether user has opted into keeping file/directory permissions persistent
// between visits for a given origin. When enabled, permission metadata
// stored under |FILE_SYSTEM_ACCESS_CHOOSER_DATA| can auto-grant incoming
// permission request.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_FILE_SYSTEM_ACCESS_EXTENDED_PERMISSION: cef_content_setting_types_t = 95

// Whether the FSA Persistent Permissions restore prompt is eligible to be
// shown to the user, for a given origin.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_FILE_SYSTEM_ACCESS_RESTORE_PERMISSION: cef_content_setting_types_t = 96

// Whether an application capturing another tab, may scroll and zoom
// the captured tab.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_CAPTURED_SURFACE_CONTROL: cef_content_setting_types_t = 97

// Content setting for access to smart card readers.
// The "guard" content setting stores whether to allow sites to access the
// Smart Card API.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_SMART_CARD_GUARD: cef_content_setting_types_t = 98

// Content setting for access to smart card readers.
// The "guard" content setting stores whether to allow sites to access the
// Smart Card API.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_SMART_CARD_DATA: cef_content_setting_types_t = 99

// Content settings for access to printers for the Web Printing API.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_WEB_PRINTING: cef_content_setting_types_t = 100

// Content setting used to indicate whether entering HTML Fullscreen
// automatically (i.e. without transient activation) should be enabled.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_AUTOMATIC_FULLSCREEN: cef_content_setting_types_t = 101

// Content settings used to indicate that a web app is allowed to prompt the
// user for the installation of sub apps.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_SUB_APP_INSTALLATION_PROMPTS: cef_content_setting_types_t = 102

// Whether an application can enumerate audio output device.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_SPEAKER_SELECTION: cef_content_setting_types_t = 103

// Content settings for access to the Direct Sockets API.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_DIRECT_SOCKETS: cef_content_setting_types_t = 104

// Keyboard Lock API allows a site to capture keyboard inputs that would
// otherwise be handled by the OS or the browser.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_KEYBOARD_LOCK: cef_content_setting_types_t = 105

// Pointer Lock API allows a site to hide the cursor and have exclusive
// access to mouse inputs.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_POINTER_LOCK: cef_content_setting_types_t = 106

// Website setting which is used for UnusedSitePermissionsService to store
// auto-revoked notification permissions from abusive sites.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_REVOKED_ABUSIVE_NOTIFICATION_PERMISSIONS: cef_content_setting_types_t = 107

// Content setting that controls tracking protection status per site.
// BLOCK: Protections enabled. This is the default state.
// ALLOW: Protections disabled.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_TRACKING_PROTECTION: cef_content_setting_types_t = 108

// With this permission, when the application calls `getDisplayMedia()`, a
// system audio track can be returned without showing the display media
// selection picker. The application can explicitly specify
// `systemAudio: 'exclude'` or `video: true` to still show the display media
// selection picker if needed. Please note that the setting only works for
// WebUI.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_DISPLAY_MEDIA_SYSTEM_AUDIO: cef_content_setting_types_t = 109

// Whether to use the higher-tier v8 optimizers for running JavaScript on the
// page.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_JAVASCRIPT_OPTIMIZER: cef_content_setting_types_t = 110

// Content Setting for the Storage Access Headers persistent origin trial
// that allows origins to opt into the storage access header behavior. Should
// be scoped to `REQUESTING_ORIGIN_AND_TOP_SCHEMEFUL_SITE_SCOPE` in order to
// correspond to the design of persistent origin trials. See also:
// https://github.com/cfredric/storage-access-headers
// ALLOW: storage access request headers will be attached to cross-site
//        requests, and url requests will look for response headers from
//        origins to retry a request or load with storage access.
// BLOCK (default): no effect.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_STORAGE_ACCESS_HEADER_ORIGIN_TRIAL: cef_content_setting_types_t = 111

// Whether or not sites can request Hand Tracking data within WebXR Sessions.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_HAND_TRACKING: cef_content_setting_types_t = 112

// Website setting to indicate whether user has opted in to allow web apps to
// install other web apps.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_WEB_APP_INSTALLATION: cef_content_setting_types_t = 113

// Content settings for private network access in the context of the
// Direct Sockets API.
public const cef_content_setting_types_t_CEF_CONTENT_SETTING_TYPE_DIRECT_SOCKETS_PRIVATE_NETWORK_ACCESS: cef_content_setting_types_t = 114

//
// Supported content setting types. Some types are platform-specific or only
// supported with Chrome style. Should be kept in sync with Chromium's
// ContentSettingsType type.
public type cef_content_setting_types_t = UInt32
// cef_content_setting_types_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

//cef_content_setting_values_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
public const cef_content_setting_values_t_CEF_CONTENT_SETTING_VALUE_DEFAULT: cef_content_setting_values_t = 0
public const cef_content_setting_values_t_CEF_CONTENT_SETTING_VALUE_ALLOW: cef_content_setting_values_t = 1
public const cef_content_setting_values_t_CEF_CONTENT_SETTING_VALUE_BLOCK: cef_content_setting_values_t = 2
public const cef_content_setting_values_t_CEF_CONTENT_SETTING_VALUE_ASK: cef_content_setting_values_t = 3
public const cef_content_setting_values_t_CEF_CONTENT_SETTING_VALUE_SESSION_ONLY: cef_content_setting_values_t = 4
public const cef_content_setting_values_t_CEF_CONTENT_SETTING_VALUE_DETECT_IMPORTANT_CONTENT: cef_content_setting_values_t = 5
public const cef_content_setting_values_t_CEF_CONTENT_SETTING_VALUE_NUM_VALUES: cef_content_setting_values_t = 6

//
// Supported content setting values. Should be kept in sync with Chromium's
// ContentSetting type.
public type cef_content_setting_values_t = UInt32
// cef_content_setting_values_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
