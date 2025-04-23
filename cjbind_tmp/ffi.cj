// cjbind 0.1.16 生成，请勿编辑, DO NOT EDIT

package cjbind_ffi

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
