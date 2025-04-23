package cef.ffi

///
/// Structure representing a point.
@C
public struct _cef_point_t {
    //   int x;
    //   int y;
    public var x: Int32 = 0
    public var y: Int32 = 0
}

public type cef_point_t = _cef_point_t

/// Structure representing a rectangle.
///
// typedef struct _cef_rect_t {
//   int x;
//   int y;
//   int width;
//   int height;
// } cef_rect_t;
@C
public struct _cef_rect_t {
    public let x: Int32 = 0
    public let y: Int32 = 0
    public let width: Int32 = 0
    public let height: Int32 = 0
}

public type cef_rect_t = _cef_rect_t

///
/// Structure representing a size.
@C
public struct _cef_size_t {
    //   int width;
    //   int height;
    public var width: Int32 = 0
    public var height: Int32 = 0
}

public type cef_size_t = _cef_size_t

///
/// Structure representing insets.
@C
public struct _cef_insets_t {
//   int top;
//   int left;
//   int bottom;
//   int right;
public var top: Int32 = 0
public var left: Int32 = 0
public var bottom: Int32 = 0
public var right: Int32 = 0
}

public type cef_insets_t = _cef_insets_t
