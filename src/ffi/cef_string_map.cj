package cef.ffi

///
/// CEF string maps are a set of key/value string pairs.
/// typedef struct _cef_string_map_t* cef_string_map_t;
public type cef_string_map_t = CPointer<Unit>
///
/// Allocate a new string map.
///
// CEF_EXPORT cef_string_map_t cef_string_map_alloc(void);

// ///
// /// Return the number of elements in the string map.
// ///
// CEF_EXPORT size_t cef_string_map_size(cef_string_map_t map);

// ///
// /// Return the value assigned to the specified key.
// ///
// CEF_EXPORT int cef_string_map_find(cef_string_map_t map,
//                                    const cef_string_t* key,
//                                    cef_string_t* value);

// ///
// /// Return the key at the specified zero-based string map index.
// ///
// CEF_EXPORT int cef_string_map_key(cef_string_map_t map,
//                                   size_t index,
//                                   cef_string_t* key);

// ///
// /// Return the value at the specified zero-based string map index.
// ///
// CEF_EXPORT int cef_string_map_value(cef_string_map_t map,
//                                     size_t index,
//                                     cef_string_t* value);

// ///
// /// Append a new key/value pair at the end of the string map. If the key exists,
// /// overwrite the existing value with a new value w/o changing the pair order.
// ///
// CEF_EXPORT int cef_string_map_append(cef_string_map_t map,
//                                      const cef_string_t* key,
//                                      const cef_string_t* value);

// ///
// /// Clear the string map.
// ///
// CEF_EXPORT void cef_string_map_clear(cef_string_map_t map);

// ///
// /// Free the string map.
// ///
// CEF_EXPORT void cef_string_map_free(cef_string_map_t map);
