package cef.ffi

/// Implement this structure for asynchronous task execution. If the task is
/// posted successfully and if the associated message loop is still running then
/// the execute() function will be called on the target thread. If the task
/// fails to post then the task object may be destroyed on the source thread
/// instead of the target thread. For this reason be cautious when performing
/// work in the task object destructor.
@C
public struct _cef_task_t {
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Method that will be executed on the target thread.
    ///void(CEF_CALLBACK* execute)(struct _cef_task_t* self);
    public var execute: CFunc<(CPointer<_cef_task_t>) -> Unit> = CFunc<(CPointer<_cef_task_t>) -> Unit>(
        CPointer<Int8>())
}

type cef_task_t = _cef_task_t

/// Structure that asynchronously executes tasks on the associated thread. It is
/// safe to call the functions of this structure on any thread.
///
/// CEF maintains multiple internal threads that are used for handling different
/// types of tasks in different processes. The cef_thread_id_t definitions in
/// cef_types.h list the common CEF threads. Task runners are also available for
/// other CEF threads as appropriate (for example, V8 WebWorker threads).
@C
public struct _cef_task_runner_t {
    /// Base structure.
    // cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    /// Returns true (1) if this object is pointing to the same task runner as
    /// |that| object.
    /// int(CEF_CALLBACK* is_same)(struct _cef_task_runner_t* self, struct _cef_task_runner_t* that);
    public var is_same: CFunc<(self: CPointer<_cef_task_runner_t>, that: CPointer<_cef_task_runner_t>) -> Int32> = CFunc<(CPointer<_cef_task_runner_t>,
            CPointer<_cef_task_runner_t>) -> Int32>(CPointer<Int8>())

    /// Returns true (1) if this task runner belongs to the current thread.
    /// int(CEF_CALLBACK* belongs_to_current_thread)(struct _cef_task_runner_t* self);
    public var belongs_to_current_thread: CFunc<(CPointer<_cef_task_runner_t>) -> Int32> = CFunc<(CPointer<_cef_task_runner_t>) -> Int32>(
        CPointer<Int8>())

    /// Returns true (1) if this task runner is for the specified CEF thread.
    /// int(CEF_CALLBACK* belongs_to_thread)(struct _cef_task_runner_t* self, cef_thread_id_t threadId);
    public var belongs_to_thread: CFunc<(self: CPointer<_cef_task_runner_t>, threadId: cef_thread_id_t) -> Int32> = CFunc<(CPointer<_cef_task_runner_t>,
            cef_thread_id_t) -> Int32>(CPointer<Int8>())
    /// Post a task for execution on the thread associated with this task runner.
    /// Execution will occur asynchronously.
    /// int(CEF_CALLBACK* post_task)(struct _cef_task_runner_t* self,  struct _cef_task_t* task);
    public var post_task: CFunc<(self: CPointer<_cef_task_runner_t>, task: CPointer<_cef_task_t>) -> Int32> = CFunc<(CPointer<_cef_task_runner_t>,
            CPointer<_cef_task_t>) -> Int32>(CPointer<Int8>())

    /// Post a task for delayed execution on the thread associated with this task
    /// runner. Execution will occur asynchronously. Delayed tasks are not
    /// supported on V8 WebWorker threads and will be executed without the
    /// specified delay.
    /// int(CEF_CALLBACK* post_delayed_task)(struct _cef_task_runner_t* self, struct _cef_task_t* task, int64_t delay_ms);
    public var post_delayed_task: CFunc<(self: CPointer<_cef_task_runner_t>, task: CPointer<_cef_task_t>,
        delay_ms: Int64) -> Int32> = CFunc<(CPointer<_cef_task_runner_t>, CPointer<_cef_task_t>, Int64) -> Int32>(
        CPointer<Int8>())
}

type cef_task_runner_t = _cef_task_runner_t
