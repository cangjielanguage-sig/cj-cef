package cef.ffi

///
/// Structure the client can implement to provide a custom stream reader. The
/// functions of this structure may be called on any thread.
// @C
// public struct _cef_read_handler_t {
//   ///
//   /// Base structure.
//   ///cef_base_ref_counted_t base;
// public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
//   ///
//   /// Read raw binary data.
//   ///
//   size_t(CEF_CALLBACK* read)(struct _cef_read_handler_t* self,
//                              void* ptr,
//                              size_t size,
//                              size_t n);

//   ///
//   /// Seek to the specified offset position. |whence| may be any one of
//   /// SEEK_CUR, SEEK_END or SEEK_SET. Return zero on success and non-zero on
//   /// failure.
//   ///
//   int(CEF_CALLBACK* seek)(struct _cef_read_handler_t* self,
//                           int64_t offset,
//                           int whence);

//   ///
//   /// Return the current offset position.
//   ///
//   int64_t(CEF_CALLBACK* tell)(struct _cef_read_handler_t* self);

//   ///
//   /// Return non-zero if at end of file.
//   ///
//   int(CEF_CALLBACK* eof)(struct _cef_read_handler_t* self);

//   ///
//   /// Return true (1) if this handler performs work like accessing the file
//   /// system which may block. Used as a hint for determining the thread to
//   /// access the handler from.
//   ///
//   int(CEF_CALLBACK* may_block)(struct _cef_read_handler_t* self);
// } cef_read_handler_t;

///
/// Structure used to read data from a stream. The functions of this structure
/// may be called on any thread.
// @C
// public struct _cef_stream_reader_t {
//   ///
//   /// Base structure.
//   ///cef_base_ref_counted_t base;
// public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()

//   ///
//   /// Read raw binary data.
//   ///
//   size_t(CEF_CALLBACK* read)(struct _cef_stream_reader_t* self,
//                              void* ptr,
//                              size_t size,
//                              size_t n);
// public var read: CPointer<CFunc<(CPointer<>) -> UIntNative>>
//   ///
//   /// Seek to the specified offset position. |whence| may be any one of
//   /// SEEK_CUR, SEEK_END or SEEK_SET. Returns zero on success and non-zero on
//   /// failure.
//   ///
//   int(CEF_CALLBACK* seek)(struct _cef_stream_reader_t* self,
//                           int64_t offset,
//                           int whence);

//   ///
//   /// Return the current offset position.
//   ///
//   int64_t(CEF_CALLBACK* tell)(struct _cef_stream_reader_t* self);

//   ///
//   /// Return non-zero if at end of file.
//   ///
//   int(CEF_CALLBACK* eof)(struct _cef_stream_reader_t* self);

//   ///
//   /// Returns true (1) if this reader performs work like accessing the file
//   /// system which may block. Used as a hint for determining the thread to
//   /// access the reader from.
//   ///
//   int(CEF_CALLBACK* may_block)(struct _cef_stream_reader_t* self);
// } cef_stream_reader_t;

///
/// Create a new cef_stream_reader_t object from a file.
///
// CEF_EXPORT cef_stream_reader_t* cef_stream_reader_create_for_file(
//     const cef_string_t* fileName);

// ///
// /// Create a new cef_stream_reader_t object from data.
// ///
// CEF_EXPORT cef_stream_reader_t* cef_stream_reader_create_for_data(void* data,
//                                                                   size_t size);

// ///
// /// Create a new cef_stream_reader_t object from a custom handler.
// ///
// CEF_EXPORT cef_stream_reader_t* cef_stream_reader_create_for_handler(
//     cef_read_handler_t* handler);

// ///
// /// Structure the client can implement to provide a custom stream writer. The
// /// functions of this structure may be called on any thread.
// ///
// typedef struct _cef_write_handler_t {
//   ///
//   /// Base structure.
//   ///
//   cef_base_ref_counted_t base;

//   ///
//   /// Write raw binary data.
//   ///
//   size_t(CEF_CALLBACK* write)(struct _cef_write_handler_t* self,
//                               const void* ptr,
//                               size_t size,
//                               size_t n);

//   ///
//   /// Seek to the specified offset position. |whence| may be any one of
//   /// SEEK_CUR, SEEK_END or SEEK_SET. Return zero on success and non-zero on
//   /// failure.
//   ///
//   int(CEF_CALLBACK* seek)(struct _cef_write_handler_t* self,
//                           int64_t offset,
//                           int whence);

//   ///
//   /// Return the current offset position.
//   ///
//   int64_t(CEF_CALLBACK* tell)(struct _cef_write_handler_t* self);

//   ///
//   /// Flush the stream.
//   ///
//   int(CEF_CALLBACK* flush)(struct _cef_write_handler_t* self);

//   ///
//   /// Return true (1) if this handler performs work like accessing the file
//   /// system which may block. Used as a hint for determining the thread to
//   /// access the handler from.
//   ///
//   int(CEF_CALLBACK* may_block)(struct _cef_write_handler_t* self);
// } cef_write_handler_t;

///
/// Structure used to write data to a stream. The functions of this structure
/// may be called on any thread.
@C
public struct _cef_stream_writer_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Write raw binary data.
    ///
    // size_t(CEF_CALLBACK* write)(struct _cef_stream_writer_t* self,
    //                             const void* ptr,
    //                             size_t size,
    //                             size_t n);
    public var write: CFunc<(self: CPointer<_cef_stream_writer_t>, ptr: CPointer<Unit>, size: UIntNative, n: UIntNative) -> UIntNative> = CFunc<(CPointer<_cef_stream_writer_t>,
            CPointer<Unit>, UIntNative, UIntNative) -> UIntNative>(CPointer<Int8>())
    ///
    /// Seek to the specified offset position. |whence| may be any one of
    /// SEEK_CUR, SEEK_END or SEEK_SET. Returns zero on success and non-zero on
    /// failure.
    ///
    // int(CEF_CALLBACK* seek)(struct _cef_stream_writer_t* self,
    //                         int64_t offset,
    //                         int whence);
    public var seek: CFunc<(self: CPointer<_cef_stream_writer_t>, offset: Int64, whence: Int32) -> Int32> = CFunc<(CPointer<_cef_stream_writer_t>,
            Int64, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Return the current offset position.
    /// int64_t(CEF_CALLBACK* tell)(struct _cef_stream_writer_t* self);
    public var tell: CFunc<(self: CPointer<_cef_stream_writer_t>) -> Int64> = CFunc<(CPointer<_cef_stream_writer_t>) -> Int64>(
        CPointer<Int8>())
    ///
    /// Flush the stream.
    /// int(CEF_CALLBACK* flush)(struct _cef_stream_writer_t* self);
    public var flush: CFunc<(self: CPointer<_cef_stream_writer_t>) -> Int32> = CFunc<(CPointer<_cef_stream_writer_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if this writer performs work like accessing the file
    /// system which may block. Used as a hint for determining the thread to
    /// access the writer from.
    /// int(CEF_CALLBACK* may_block)(struct _cef_stream_writer_t* self);
    public var may_block: CFunc<(self: CPointer<_cef_stream_writer_t>) -> Int32> = CFunc<(CPointer<_cef_stream_writer_t>) -> Int32>(
        CPointer<Int8>())
}

public type cef_stream_writer_t = _cef_stream_writer_t

// ///
// /// Create a new cef_stream_writer_t object for a file.
// ///
// CEF_EXPORT cef_stream_writer_t* cef_stream_writer_create_for_file(
//     const cef_string_t* fileName);

// ///
// /// Create a new cef_stream_writer_t object for a custom handler.
// ///
// CEF_EXPORT cef_stream_writer_t* cef_stream_writer_create_for_handler(
//     cef_write_handler_t* handler);
