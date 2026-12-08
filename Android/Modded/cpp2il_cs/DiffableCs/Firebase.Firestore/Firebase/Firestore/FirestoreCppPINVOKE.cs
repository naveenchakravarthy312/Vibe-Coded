namespace Firebase.Firestore;

internal class FirestoreCppPINVOKE
{
	private class FirestoreExceptionHelper
	{
		internal sealed class FirestoreExceptionDelegate : MulticastDelegate
		{

			public FirestoreExceptionDelegate(object object, IntPtr method) { }

			public override IAsyncResult BeginInvoke(string message, AsyncCallback callback, object object) { }

			public override void EndInvoke(IAsyncResult result) { }

			public override void Invoke(string message) { }

		}

		private static FirestoreExceptionDelegate firestoreDelegate; //Field offset: 0x0

		private static FirestoreExceptionHelper() { }

		public FirestoreExceptionHelper() { }

		public static void FirestoreExceptionRegisterCallback(FirestoreExceptionDelegate firestoreCallback) { }

		[MonoPInvokeCallback(typeof(FirestoreExceptionDelegate))]
		private static void SetPendingFirestoreException(string message) { }

	}

	internal class SWIGExceptionHelper
	{
		internal sealed class ExceptionArgumentDelegate : MulticastDelegate
		{

			public ExceptionArgumentDelegate(object object, IntPtr method) { }

			public override IAsyncResult BeginInvoke(string message, string paramName, AsyncCallback callback, object object) { }

			public override void EndInvoke(IAsyncResult result) { }

			public override void Invoke(string message, string paramName) { }

		}

		internal sealed class ExceptionDelegate : MulticastDelegate
		{

			public ExceptionDelegate(object object, IntPtr method) { }

			public override IAsyncResult BeginInvoke(string message, AsyncCallback callback, object object) { }

			public override void EndInvoke(IAsyncResult result) { }

			public override void Invoke(string message) { }

		}

		private static ExceptionDelegate applicationDelegate; //Field offset: 0x0
		private static ExceptionDelegate arithmeticDelegate; //Field offset: 0x8
		private static ExceptionDelegate divideByZeroDelegate; //Field offset: 0x10
		private static ExceptionDelegate indexOutOfRangeDelegate; //Field offset: 0x18
		private static ExceptionDelegate invalidCastDelegate; //Field offset: 0x20
		private static ExceptionDelegate invalidOperationDelegate; //Field offset: 0x28
		private static ExceptionDelegate ioDelegate; //Field offset: 0x30
		private static ExceptionDelegate nullReferenceDelegate; //Field offset: 0x38
		private static ExceptionDelegate outOfMemoryDelegate; //Field offset: 0x40
		private static ExceptionDelegate overflowDelegate; //Field offset: 0x48
		private static ExceptionDelegate systemDelegate; //Field offset: 0x50
		private static ExceptionArgumentDelegate argumentDelegate; //Field offset: 0x58
		private static ExceptionArgumentDelegate argumentNullDelegate; //Field offset: 0x60
		private static ExceptionArgumentDelegate argumentOutOfRangeDelegate; //Field offset: 0x68

		private static SWIGExceptionHelper() { }

		public SWIGExceptionHelper() { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingApplicationException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionArgumentDelegate))]
		private static void SetPendingArgumentException(string message, string paramName) { }

		[MonoPInvokeCallback(typeof(ExceptionArgumentDelegate))]
		private static void SetPendingArgumentNullException(string message, string paramName) { }

		[MonoPInvokeCallback(typeof(ExceptionArgumentDelegate))]
		private static void SetPendingArgumentOutOfRangeException(string message, string paramName) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingArithmeticException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingDivideByZeroException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingIndexOutOfRangeException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingInvalidCastException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingInvalidOperationException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingIOException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingNullReferenceException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingOutOfMemoryException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingOverflowException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingSystemException(string message) { }

		public static void SWIGRegisterExceptionCallbacks_FirestoreCpp(ExceptionDelegate applicationDelegate, ExceptionDelegate arithmeticDelegate, ExceptionDelegate divideByZeroDelegate, ExceptionDelegate indexOutOfRangeDelegate, ExceptionDelegate invalidCastDelegate, ExceptionDelegate invalidOperationDelegate, ExceptionDelegate ioDelegate, ExceptionDelegate nullReferenceDelegate, ExceptionDelegate outOfMemoryDelegate, ExceptionDelegate overflowDelegate, ExceptionDelegate systemExceptionDelegate) { }

		public static void SWIGRegisterExceptionCallbacksArgument_FirestoreCpp(ExceptionArgumentDelegate argumentDelegate, ExceptionArgumentDelegate argumentNullDelegate, ExceptionArgumentDelegate argumentOutOfRangeDelegate) { }

	}

	internal class SWIGPendingException
	{
		[ThreadStatic]
		private static Exception pendingException; //Field offset: 0x80000000
		private static int numExceptionsPending; //Field offset: 0x0
		private static object exceptionsLock; //Field offset: 0x8

		public static bool Pending
		{
			 get { } //Length: 136
		}

		private static SWIGPendingException() { }

		public SWIGPendingException() { }

		public static bool get_Pending() { }

		public static Exception Retrieve() { }

		public static void Set(Exception e) { }

	}

	internal class SWIGStringHelper
	{
		internal sealed class SWIGStringDelegate : MulticastDelegate
		{

			public SWIGStringDelegate(object object, IntPtr method) { }

			public override IAsyncResult BeginInvoke(string message, AsyncCallback callback, object object) { }

			public override string EndInvoke(IAsyncResult result) { }

			public override string Invoke(string message) { }

		}

		private static SWIGStringDelegate stringDelegate; //Field offset: 0x0

		private static SWIGStringHelper() { }

		public SWIGStringHelper() { }

		[MonoPInvokeCallback(typeof(SWIGStringDelegate))]
		private static string CreateString(string cString) { }

		public static void SWIGRegisterStringCallback_FirestoreCpp(SWIGStringDelegate stringDelegate) { }

	}

	protected static SWIGExceptionHelper swigExceptionHelper; //Field offset: 0x0
	protected static SWIGStringHelper swigStringHelper; //Field offset: 0x8
	private static FirestoreExceptionHelper exceptionHelper; //Field offset: 0x10

	private static FirestoreCppPINVOKE() { }

	public FirestoreCppPINVOKE() { }

	public static IntPtr AddDocumentSnapshotListener(HandleRef jarg1, int jarg2, int jarg3, ListenerDelegate jarg4) { }

	public static IntPtr AddQuerySnapshotListener(HandleRef jarg1, int jarg2, int jarg3, ListenerDelegate jarg4) { }

	public static IntPtr AddSnapshotsInSyncListener(HandleRef jarg1, int jarg2, SnapshotsInSyncDelegate jarg3) { }

	public static bool AggregateQueryEquals(HandleRef jarg1, HandleRef jarg2) { }

	public static int AggregateQueryHashCode(HandleRef jarg1) { }

	public static IntPtr AggregateQueryProxy_Get(HandleRef jarg1, int jarg2) { }

	public static IntPtr AggregateQueryProxy_query(HandleRef jarg1) { }

	public static bool AggregateQuerySnapshotEquals(HandleRef jarg1, HandleRef jarg2) { }

	public static int AggregateQuerySnapshotHashCode(HandleRef jarg1) { }

	public static long AggregateQuerySnapshotProxy_count(HandleRef jarg1) { }

	public static IntPtr AggregateQuerySnapshotProxy_query(HandleRef jarg1) { }

	public static void ApiHeaders_SetClientLanguage(string jarg1) { }

	public static IntPtr CollectionReferenceProxy_Document__SWIG_0(HandleRef jarg1) { }

	public static IntPtr CollectionReferenceProxy_Document__SWIG_1(HandleRef jarg1, string jarg2) { }

	public static string CollectionReferenceProxy_id(HandleRef jarg1) { }

	public static IntPtr CollectionReferenceProxy_Parent(HandleRef jarg1) { }

	public static string CollectionReferenceProxy_path(HandleRef jarg1) { }

	public static IntPtr CollectionReferenceProxy_SWIGUpcast(IntPtr jarg1) { }

	public static IntPtr ConvertFieldValueToMap(HandleRef jarg1) { }

	public static IntPtr ConvertFieldValueToVector(HandleRef jarg1) { }

	public static IntPtr ConvertMapToFieldValue(HandleRef jarg1) { }

	public static IntPtr ConvertSnapshotToFieldValue(HandleRef jarg1, int jarg2) { }

	public static IntPtr ConvertVectorToFieldValue(HandleRef jarg1) { }

	public static void delete_AggregateQueryProxy(HandleRef jarg1) { }

	public static void delete_AggregateQuerySnapshotProxy(HandleRef jarg1) { }

	public static void delete_ApiHeaders(HandleRef jarg1) { }

	public static void delete_CollectionReferenceProxy(HandleRef jarg1) { }

	public static void delete_DocumentChangeProxy(HandleRef jarg1) { }

	public static void delete_DocumentChangeVector(HandleRef jarg1) { }

	public static void delete_DocumentReferenceProxy(HandleRef jarg1) { }

	public static void delete_DocumentSnapshotProxy(HandleRef jarg1) { }

	public static void delete_DocumentSnapshotVector(HandleRef jarg1) { }

	public static void delete_FieldPathProxy(HandleRef jarg1) { }

	public static void delete_FieldPathToValueMap(HandleRef jarg1) { }

	public static void delete_FieldPathToValueMapIterator(HandleRef jarg1) { }

	public static void delete_FieldPathVector(HandleRef jarg1) { }

	public static void delete_FieldToValueMap(HandleRef jarg1) { }

	public static void delete_FieldToValueMapIterator(HandleRef jarg1) { }

	public static void delete_FieldValueProxy(HandleRef jarg1) { }

	public static void delete_FieldValueVector(HandleRef jarg1) { }

	public static void delete_FilterProxy(HandleRef jarg1) { }

	public static void delete_FilterVector(HandleRef jarg1) { }

	public static void delete_FirestoreProxy(HandleRef jarg1) { }

	public static void delete_Future_AggregateQuerySnapshot(HandleRef jarg1) { }

	public static void delete_Future_DocumentReference(HandleRef jarg1) { }

	public static void delete_Future_DocumentSnapshot(HandleRef jarg1) { }

	public static void delete_Future_FirestoreVoid(HandleRef jarg1) { }

	public static void delete_Future_LoadBundleTaskProgress(HandleRef jarg1) { }

	public static void delete_Future_Query(HandleRef jarg1) { }

	public static void delete_Future_QuerySnapshot(HandleRef jarg1) { }

	public static void delete_GeoPointProxy(HandleRef jarg1) { }

	public static void delete_ListenerRegistrationProxy(HandleRef jarg1) { }

	public static void delete_LoadBundleTaskProgressProxy(HandleRef jarg1) { }

	public static void delete_QueryProxy(HandleRef jarg1) { }

	public static void delete_QuerySnapshotProxy(HandleRef jarg1) { }

	public static void delete_SetOptionsProxy(HandleRef jarg1) { }

	public static void delete_SettingsProxy(HandleRef jarg1) { }

	public static void delete_SnapshotMetadataProxy(HandleRef jarg1) { }

	public static void delete_TimestampProxy(HandleRef jarg1) { }

	public static void delete_TransactionCallbackProxy(HandleRef jarg1) { }

	public static void delete_TransactionManagerProxy(HandleRef jarg1) { }

	public static void delete_TransactionOptionsProxy(HandleRef jarg1) { }

	public static void delete_TransactionResultOfGetProxy(HandleRef jarg1) { }

	public static void delete_WriteBatchProxy(HandleRef jarg1) { }

	public static bool DocumentChangeEquals(HandleRef jarg1, HandleRef jarg2) { }

	public static int DocumentChangeHashCode(HandleRef jarg1) { }

	public static IntPtr DocumentChangeProxy_document(HandleRef jarg1) { }

	public static uint DocumentChangeProxy_new_index(HandleRef jarg1) { }

	public static uint DocumentChangeProxy_npos_get() { }

	public static uint DocumentChangeProxy_old_index(HandleRef jarg1) { }

	public static int DocumentChangeProxy_type(HandleRef jarg1) { }

	public static IntPtr DocumentChangeVector_GetCopy(HandleRef jarg1, uint jarg2) { }

	public static IntPtr DocumentChangeVector_GetUnsafeView(HandleRef jarg1, uint jarg2) { }

	public static void DocumentChangeVector_PushBack(HandleRef jarg1, HandleRef jarg2) { }

	public static uint DocumentChangeVector_Size(HandleRef jarg1) { }

	public static IntPtr DocumentReferenceProxy_Collection__SWIG_0(HandleRef jarg1, string jarg2) { }

	public static IntPtr DocumentReferenceProxy_Delete(HandleRef jarg1) { }

	public static IntPtr DocumentReferenceProxy_Get__SWIG_0(HandleRef jarg1, int jarg2) { }

	public static IntPtr DocumentReferenceProxy_Get__SWIG_1(HandleRef jarg1) { }

	public static string DocumentReferenceProxy_id(HandleRef jarg1) { }

	public static bool DocumentReferenceProxy_is_valid(HandleRef jarg1) { }

	public static IntPtr DocumentReferenceProxy_Parent(HandleRef jarg1) { }

	public static string DocumentReferenceProxy_path(HandleRef jarg1) { }

	public static IntPtr DocumentReferenceSet(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3) { }

	public static IntPtr DocumentReferenceUpdate__SWIG_0(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr DocumentReferenceUpdate__SWIG_1(HandleRef jarg1, HandleRef jarg2) { }

	public static bool DocumentSnapshotEquals(HandleRef jarg1, HandleRef jarg2) { }

	public static int DocumentSnapshotHashCode(HandleRef jarg1) { }

	public static bool DocumentSnapshotProxy_exists(HandleRef jarg1) { }

	public static IntPtr DocumentSnapshotProxy_Get__SWIG_0(HandleRef jarg1, string jarg2, int jarg3) { }

	public static IntPtr DocumentSnapshotProxy_Get__SWIG_1(HandleRef jarg1, string jarg2) { }

	public static IntPtr DocumentSnapshotProxy_Get__SWIG_4(HandleRef jarg1, HandleRef jarg2, int jarg3) { }

	public static IntPtr DocumentSnapshotProxy_Get__SWIG_5(HandleRef jarg1, HandleRef jarg2) { }

	public static string DocumentSnapshotProxy_id(HandleRef jarg1) { }

	public static IntPtr DocumentSnapshotProxy_metadata(HandleRef jarg1) { }

	public static IntPtr DocumentSnapshotProxy_reference(HandleRef jarg1) { }

	public static IntPtr DocumentSnapshotVector_GetCopy(HandleRef jarg1, uint jarg2) { }

	public static IntPtr DocumentSnapshotVector_GetUnsafeView(HandleRef jarg1, uint jarg2) { }

	public static void DocumentSnapshotVector_PushBack(HandleRef jarg1, HandleRef jarg2) { }

	public static uint DocumentSnapshotVector_Size(HandleRef jarg1) { }

	public static void ExportFix() { }

	public static IntPtr FieldPathToValueMap_GetCopy(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr FieldPathToValueMap_GetUnsafeView(HandleRef jarg1, HandleRef jarg2) { }

	public static void FieldPathToValueMap_Insert(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3) { }

	public static IntPtr FieldPathToValueMap_Iterator(HandleRef jarg1) { }

	public static uint FieldPathToValueMap_Size(HandleRef jarg1) { }

	public static void FieldPathToValueMapIterator_Advance(HandleRef jarg1) { }

	public static bool FieldPathToValueMapIterator_HasMore(HandleRef jarg1) { }

	public static IntPtr FieldPathToValueMapIterator_KeyCopy(HandleRef jarg1) { }

	public static IntPtr FieldPathToValueMapIterator_UnsafeKeyView(HandleRef jarg1) { }

	public static IntPtr FieldPathToValueMapIterator_UnsafeValueView(HandleRef jarg1) { }

	public static IntPtr FieldPathToValueMapIterator_ValueCopy(HandleRef jarg1) { }

	public static IntPtr FieldPathVector_GetCopy(HandleRef jarg1, uint jarg2) { }

	public static IntPtr FieldPathVector_GetUnsafeView(HandleRef jarg1, uint jarg2) { }

	public static void FieldPathVector_PushBack(HandleRef jarg1, HandleRef jarg2) { }

	public static uint FieldPathVector_Size(HandleRef jarg1) { }

	public static IntPtr FieldToValueMap_GetCopy(HandleRef jarg1, string jarg2) { }

	public static IntPtr FieldToValueMap_GetUnsafeView(HandleRef jarg1, string jarg2) { }

	public static void FieldToValueMap_Insert(HandleRef jarg1, string jarg2, HandleRef jarg3) { }

	public static IntPtr FieldToValueMap_Iterator(HandleRef jarg1) { }

	public static uint FieldToValueMap_Size(HandleRef jarg1) { }

	public static void FieldToValueMapIterator_Advance(HandleRef jarg1) { }

	public static bool FieldToValueMapIterator_HasMore(HandleRef jarg1) { }

	public static string FieldToValueMapIterator_KeyCopy(HandleRef jarg1) { }

	public static string FieldToValueMapIterator_UnsafeKeyView(HandleRef jarg1) { }

	public static IntPtr FieldToValueMapIterator_UnsafeValueView(HandleRef jarg1) { }

	public static IntPtr FieldToValueMapIterator_ValueCopy(HandleRef jarg1) { }

	public static IntPtr FieldValueArrayRemove(HandleRef jarg1) { }

	public static IntPtr FieldValueArrayUnion(HandleRef jarg1) { }

	public static IntPtr FieldValueProxy_Blob(HandleRef jarg1, uint jarg2) { }

	public static uint FieldValueProxy_blob_size(HandleRef jarg1) { }

	public static IntPtr FieldValueProxy_blob_value(HandleRef jarg1) { }

	public static IntPtr FieldValueProxy_Boolean(bool jarg1) { }

	public static bool FieldValueProxy_boolean_value(HandleRef jarg1) { }

	public static IntPtr FieldValueProxy_Delete() { }

	public static IntPtr FieldValueProxy_Double(double jarg1) { }

	public static double FieldValueProxy_double_value(HandleRef jarg1) { }

	public static IntPtr FieldValueProxy_DoubleIncrement(double jarg1) { }

	public static IntPtr FieldValueProxy_geo_point_value(HandleRef jarg1) { }

	public static IntPtr FieldValueProxy_GeoPoint(HandleRef jarg1) { }

	public static IntPtr FieldValueProxy_Integer(long jarg1) { }

	public static long FieldValueProxy_integer_value(HandleRef jarg1) { }

	public static IntPtr FieldValueProxy_IntegerIncrement(long jarg1) { }

	public static bool FieldValueProxy_is_array(HandleRef jarg1) { }

	public static bool FieldValueProxy_is_map(HandleRef jarg1) { }

	public static bool FieldValueProxy_is_null(HandleRef jarg1) { }

	public static bool FieldValueProxy_is_valid(HandleRef jarg1) { }

	public static IntPtr FieldValueProxy_Null() { }

	public static IntPtr FieldValueProxy_Reference(HandleRef jarg1) { }

	public static IntPtr FieldValueProxy_reference_value(HandleRef jarg1) { }

	public static IntPtr FieldValueProxy_ServerTimestamp() { }

	public static IntPtr FieldValueProxy_String(string jarg1) { }

	public static string FieldValueProxy_string_value(HandleRef jarg1) { }

	public static IntPtr FieldValueProxy_Timestamp(HandleRef jarg1) { }

	public static IntPtr FieldValueProxy_timestamp_value(HandleRef jarg1) { }

	public static int FieldValueProxy_type(HandleRef jarg1) { }

	public static IntPtr FieldValueVector_GetCopy(HandleRef jarg1, uint jarg2) { }

	public static IntPtr FieldValueVector_GetUnsafeView(HandleRef jarg1, uint jarg2) { }

	public static void FieldValueVector_PushBack(HandleRef jarg1, HandleRef jarg2) { }

	public static uint FieldValueVector_Size(HandleRef jarg1) { }

	public static IntPtr FilterAnd(HandleRef jarg1) { }

	public static IntPtr FilterArrayContainsAny__SWIG_0(string jarg1, HandleRef jarg2) { }

	public static IntPtr FilterArrayContainsAny__SWIG_1(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr FilterIn__SWIG_0(string jarg1, HandleRef jarg2) { }

	public static IntPtr FilterIn__SWIG_1(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr FilterNotIn__SWIG_0(string jarg1, HandleRef jarg2) { }

	public static IntPtr FilterNotIn__SWIG_1(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr FilterOr(HandleRef jarg1) { }

	public static IntPtr FilterProxy_ArrayContains__SWIG_0(string jarg1, HandleRef jarg2) { }

	public static IntPtr FilterProxy_ArrayContains__SWIG_1(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr FilterProxy_EqualTo__SWIG_0(string jarg1, HandleRef jarg2) { }

	public static IntPtr FilterProxy_EqualTo__SWIG_1(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr FilterProxy_GreaterThan__SWIG_0(string jarg1, HandleRef jarg2) { }

	public static IntPtr FilterProxy_GreaterThan__SWIG_1(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr FilterProxy_GreaterThanOrEqualTo__SWIG_0(string jarg1, HandleRef jarg2) { }

	public static IntPtr FilterProxy_GreaterThanOrEqualTo__SWIG_1(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr FilterProxy_LessThan__SWIG_0(string jarg1, HandleRef jarg2) { }

	public static IntPtr FilterProxy_LessThan__SWIG_1(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr FilterProxy_LessThanOrEqualTo__SWIG_0(string jarg1, HandleRef jarg2) { }

	public static IntPtr FilterProxy_LessThanOrEqualTo__SWIG_1(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr FilterProxy_NotEqualTo__SWIG_0(string jarg1, HandleRef jarg2) { }

	public static IntPtr FilterProxy_NotEqualTo__SWIG_1(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr FilterVector_GetCopy(HandleRef jarg1, uint jarg2) { }

	public static IntPtr FilterVector_GetUnsafeView(HandleRef jarg1, uint jarg2) { }

	public static void FilterVector_PushBack(HandleRef jarg1, HandleRef jarg2) { }

	public static uint FilterVector_Size(HandleRef jarg1) { }

	public static IntPtr FirestoreProxy_app__SWIG_0(HandleRef jarg1) { }

	public static IntPtr FirestoreProxy_batch(HandleRef jarg1) { }

	public static IntPtr FirestoreProxy_ClearPersistence(HandleRef jarg1) { }

	public static IntPtr FirestoreProxy_Collection__SWIG_0(HandleRef jarg1, string jarg2) { }

	public static IntPtr FirestoreProxy_CollectionGroup__SWIG_0(HandleRef jarg1, string jarg2) { }

	public static IntPtr FirestoreProxy_DisableNetwork(HandleRef jarg1) { }

	public static IntPtr FirestoreProxy_Document__SWIG_0(HandleRef jarg1, string jarg2) { }

	public static IntPtr FirestoreProxy_EnableNetwork(HandleRef jarg1) { }

	public static IntPtr FirestoreProxy_GetInstance__SWIG_0(HandleRef jarg1, out int jarg2) { }

	public static IntPtr FirestoreProxy_GetInstance__SWIG_1(HandleRef jarg1) { }

	public static IntPtr FirestoreProxy_GetInstance__SWIG_2(out int jarg1) { }

	public static IntPtr FirestoreProxy_GetInstance__SWIG_3() { }

	public static IntPtr FirestoreProxy_GetInstance__SWIG_4(HandleRef jarg1, string jarg2, out int jarg3) { }

	public static IntPtr FirestoreProxy_GetInstance__SWIG_5(HandleRef jarg1, string jarg2) { }

	public static IntPtr FirestoreProxy_GetInstance__SWIG_6(string jarg1, out int jarg2) { }

	public static IntPtr FirestoreProxy_GetInstance__SWIG_7(string jarg1) { }

	public static IntPtr FirestoreProxy_NamedQuery(HandleRef jarg1, string jarg2) { }

	public static void FirestoreProxy_set_log_level(int jarg1) { }

	public static void FirestoreProxy_set_settings(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr FirestoreProxy_settings(HandleRef jarg1) { }

	public static IntPtr FirestoreProxy_Terminate(HandleRef jarg1) { }

	public static IntPtr FirestoreProxy_WaitForPendingWrites(HandleRef jarg1) { }

	public static IntPtr Future_AggregateQuerySnapshot_GetResult(HandleRef jarg1) { }

	public static void Future_AggregateQuerySnapshot_SWIG_FreeCompletionData(IntPtr jarg1) { }

	public static IntPtr Future_AggregateQuerySnapshot_SWIG_OnCompletion(HandleRef jarg1, SWIG_CompletionDelegate jarg2, int jarg3) { }

	public static IntPtr Future_AggregateQuerySnapshot_SWIGUpcast(IntPtr jarg1) { }

	public static IntPtr Future_DocumentReference_GetResult(HandleRef jarg1) { }

	public static void Future_DocumentReference_SWIG_FreeCompletionData(IntPtr jarg1) { }

	public static IntPtr Future_DocumentReference_SWIG_OnCompletion(HandleRef jarg1, SWIG_CompletionDelegate jarg2, int jarg3) { }

	public static IntPtr Future_DocumentReference_SWIGUpcast(IntPtr jarg1) { }

	public static IntPtr Future_DocumentSnapshot_GetResult(HandleRef jarg1) { }

	public static void Future_DocumentSnapshot_SWIG_FreeCompletionData(IntPtr jarg1) { }

	public static IntPtr Future_DocumentSnapshot_SWIG_OnCompletion(HandleRef jarg1, SWIG_CompletionDelegate jarg2, int jarg3) { }

	public static IntPtr Future_DocumentSnapshot_SWIGUpcast(IntPtr jarg1) { }

	public static void Future_FirestoreVoid_SWIG_FreeCompletionData(IntPtr jarg1) { }

	public static IntPtr Future_FirestoreVoid_SWIG_OnCompletion(HandleRef jarg1, SWIG_CompletionDelegate jarg2, int jarg3) { }

	public static IntPtr Future_FirestoreVoid_SWIGUpcast(IntPtr jarg1) { }

	public static IntPtr Future_LoadBundleTaskProgress_GetResult(HandleRef jarg1) { }

	public static void Future_LoadBundleTaskProgress_SWIG_FreeCompletionData(IntPtr jarg1) { }

	public static IntPtr Future_LoadBundleTaskProgress_SWIG_OnCompletion(HandleRef jarg1, SWIG_CompletionDelegate jarg2, int jarg3) { }

	public static IntPtr Future_LoadBundleTaskProgress_SWIGUpcast(IntPtr jarg1) { }

	public static IntPtr Future_Query_GetResult(HandleRef jarg1) { }

	public static void Future_Query_SWIG_FreeCompletionData(IntPtr jarg1) { }

	public static IntPtr Future_Query_SWIG_OnCompletion(HandleRef jarg1, SWIG_CompletionDelegate jarg2, int jarg3) { }

	public static IntPtr Future_Query_SWIGUpcast(IntPtr jarg1) { }

	public static IntPtr Future_QuerySnapshot_GetResult(HandleRef jarg1) { }

	public static void Future_QuerySnapshot_SWIG_FreeCompletionData(IntPtr jarg1) { }

	public static IntPtr Future_QuerySnapshot_SWIG_OnCompletion(HandleRef jarg1, SWIG_CompletionDelegate jarg2, int jarg3) { }

	public static IntPtr Future_QuerySnapshot_SWIGUpcast(IntPtr jarg1) { }

	public static double GeoPointProxy_latitude(HandleRef jarg1) { }

	public static double GeoPointProxy_longitude(HandleRef jarg1) { }

	public static string kDefaultDatabase_get() { }

	public static void kDefaultDatabase_set(string jarg1) { }

	public static void ListenerRegistrationProxy_Remove(HandleRef jarg1) { }

	public static IntPtr LoadBundle__SWIG_0(HandleRef jarg1, string jarg2) { }

	public static IntPtr LoadBundle__SWIG_1(HandleRef jarg1, string jarg2, int jarg3, LoadBundleTaskProgressDelegate jarg4) { }

	public static long LoadBundleTaskProgressProxy_bytes_loaded(HandleRef jarg1) { }

	public static int LoadBundleTaskProgressProxy_documents_loaded(HandleRef jarg1) { }

	public static int LoadBundleTaskProgressProxy_state(HandleRef jarg1) { }

	public static long LoadBundleTaskProgressProxy_total_bytes(HandleRef jarg1) { }

	public static int LoadBundleTaskProgressProxy_total_documents(HandleRef jarg1) { }

	public static IntPtr new_ApiHeaders() { }

	public static IntPtr new_DocumentChangeVector() { }

	public static IntPtr new_DocumentSnapshotVector() { }

	public static IntPtr new_FieldPathProxy(HandleRef jarg1) { }

	public static IntPtr new_FieldPathToValueMap() { }

	public static IntPtr new_FieldPathVector() { }

	public static IntPtr new_FieldToValueMap() { }

	public static IntPtr new_FieldValueVector() { }

	public static IntPtr new_FilterVector() { }

	public static IntPtr new_Future_AggregateQuerySnapshot() { }

	public static IntPtr new_Future_DocumentReference() { }

	public static IntPtr new_Future_DocumentSnapshot() { }

	public static IntPtr new_Future_FirestoreVoid() { }

	public static IntPtr new_Future_LoadBundleTaskProgress() { }

	public static IntPtr new_Future_Query() { }

	public static IntPtr new_Future_QuerySnapshot() { }

	public static IntPtr new_GeoPointProxy(double jarg1, double jarg2) { }

	public static IntPtr new_SetOptionsProxy() { }

	public static IntPtr new_SettingsProxy__SWIG_0() { }

	public static IntPtr new_SettingsProxy__SWIG_1(HandleRef jarg1) { }

	public static IntPtr new_SnapshotMetadataProxy__SWIG_0() { }

	public static IntPtr new_SnapshotMetadataProxy__SWIG_1(bool jarg1, bool jarg2) { }

	public static IntPtr new_SnapshotMetadataProxy__SWIG_2(HandleRef jarg1) { }

	public static IntPtr new_TimestampProxy__SWIG_0() { }

	public static IntPtr new_TimestampProxy__SWIG_1(long jarg1, int jarg2) { }

	public static IntPtr new_TimestampProxy__SWIG_2(HandleRef jarg1) { }

	public static IntPtr new_TransactionManagerProxy(HandleRef jarg1) { }

	public static IntPtr new_TransactionOptionsProxy__SWIG_0() { }

	public static IntPtr new_TransactionOptionsProxy__SWIG_1(HandleRef jarg1) { }

	public static IntPtr QueryEndAt(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr QueryEndBefore(HandleRef jarg1, HandleRef jarg2) { }

	public static bool QueryEquals(HandleRef jarg1, HandleRef jarg2) { }

	public static int QueryHashCode(HandleRef jarg1) { }

	public static IntPtr QueryProxy_Count(HandleRef jarg1) { }

	public static IntPtr QueryProxy_EndAt(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr QueryProxy_EndBefore(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr QueryProxy_Get__SWIG_0(HandleRef jarg1, int jarg2) { }

	public static IntPtr QueryProxy_Get__SWIG_1(HandleRef jarg1) { }

	public static IntPtr QueryProxy_Limit(HandleRef jarg1, int jarg2) { }

	public static IntPtr QueryProxy_LimitToLast(HandleRef jarg1, int jarg2) { }

	public static IntPtr QueryProxy_OrderBy__SWIG_0(HandleRef jarg1, string jarg2, int jarg3) { }

	public static IntPtr QueryProxy_OrderBy__SWIG_1(HandleRef jarg1, string jarg2) { }

	public static IntPtr QueryProxy_OrderBy__SWIG_2(HandleRef jarg1, HandleRef jarg2, int jarg3) { }

	public static IntPtr QueryProxy_OrderBy__SWIG_3(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr QueryProxy_StartAfter(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr QueryProxy_StartAt(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr QueryProxy_Where(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr QueryProxy_WhereArrayContains__SWIG_0(HandleRef jarg1, string jarg2, HandleRef jarg3) { }

	public static IntPtr QueryProxy_WhereArrayContains__SWIG_1(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3) { }

	public static IntPtr QueryProxy_WhereEqualTo__SWIG_0(HandleRef jarg1, string jarg2, HandleRef jarg3) { }

	public static IntPtr QueryProxy_WhereEqualTo__SWIG_1(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3) { }

	public static IntPtr QueryProxy_WhereGreaterThan__SWIG_0(HandleRef jarg1, string jarg2, HandleRef jarg3) { }

	public static IntPtr QueryProxy_WhereGreaterThan__SWIG_1(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3) { }

	public static IntPtr QueryProxy_WhereGreaterThanOrEqualTo__SWIG_0(HandleRef jarg1, string jarg2, HandleRef jarg3) { }

	public static IntPtr QueryProxy_WhereGreaterThanOrEqualTo__SWIG_1(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3) { }

	public static IntPtr QueryProxy_WhereLessThan__SWIG_0(HandleRef jarg1, string jarg2, HandleRef jarg3) { }

	public static IntPtr QueryProxy_WhereLessThan__SWIG_1(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3) { }

	public static IntPtr QueryProxy_WhereLessThanOrEqualTo__SWIG_0(HandleRef jarg1, string jarg2, HandleRef jarg3) { }

	public static IntPtr QueryProxy_WhereLessThanOrEqualTo__SWIG_1(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3) { }

	public static IntPtr QueryProxy_WhereNotEqualTo__SWIG_0(HandleRef jarg1, string jarg2, HandleRef jarg3) { }

	public static IntPtr QueryProxy_WhereNotEqualTo__SWIG_1(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3) { }

	public static IntPtr QuerySnapshotDocumentChanges(HandleRef jarg1, int jarg2) { }

	public static IntPtr QuerySnapshotDocuments(HandleRef jarg1) { }

	public static bool QuerySnapshotEquals(HandleRef jarg1, HandleRef jarg2) { }

	public static int QuerySnapshotHashCode(HandleRef jarg1) { }

	public static IntPtr QuerySnapshotProxy_metadata(HandleRef jarg1) { }

	public static IntPtr QuerySnapshotProxy_query(HandleRef jarg1) { }

	public static uint QuerySnapshotProxy_size(HandleRef jarg1) { }

	public static IntPtr QueryStartAfter(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr QueryStartAt(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr QueryWhereArrayContainsAny__SWIG_0(HandleRef jarg1, string jarg2, HandleRef jarg3) { }

	public static IntPtr QueryWhereArrayContainsAny__SWIG_1(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3) { }

	public static IntPtr QueryWhereIn__SWIG_0(HandleRef jarg1, string jarg2, HandleRef jarg3) { }

	public static IntPtr QueryWhereIn__SWIG_1(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3) { }

	public static IntPtr QueryWhereNotIn__SWIG_0(HandleRef jarg1, string jarg2, HandleRef jarg3) { }

	public static IntPtr QueryWhereNotIn__SWIG_1(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3) { }

	public static IntPtr SetOptionsMergeFieldPaths(HandleRef jarg1) { }

	public static IntPtr SetOptionsProxy_Merge() { }

	public static IntPtr SetOptionsProxy_MergeFields(HandleRef jarg1) { }

	public static long SettingsProxy_cache_size_bytes(HandleRef jarg1) { }

	public static string SettingsProxy_host(HandleRef jarg1) { }

	public static bool SettingsProxy_is_persistence_enabled(HandleRef jarg1) { }

	public static bool SettingsProxy_is_ssl_enabled(HandleRef jarg1) { }

	public static long SettingsProxy_kCacheSizeUnlimited_get() { }

	public static void SettingsProxy_set_cache_size_bytes(HandleRef jarg1, long jarg2) { }

	public static void SettingsProxy_set_host(HandleRef jarg1, string jarg2) { }

	public static void SettingsProxy_set_persistence_enabled(HandleRef jarg1, bool jarg2) { }

	public static void SettingsProxy_set_ssl_enabled(HandleRef jarg1, bool jarg2) { }

	public static bool SnapshotMetadataProxy_has_pending_writes(HandleRef jarg1) { }

	public static bool SnapshotMetadataProxy_is_from_cache(HandleRef jarg1) { }

	public static string SnapshotMetadataProxy_ToString(HandleRef jarg1) { }

	public static int TimestampProxy_nanoseconds(HandleRef jarg1) { }

	public static IntPtr TimestampProxy_Now() { }

	public static long TimestampProxy_seconds(HandleRef jarg1) { }

	public static string TimestampProxy_ToString(HandleRef jarg1) { }

	public static int TransactionCallbackProxy_callback_id(HandleRef jarg1) { }

	public static bool TransactionCallbackProxy_Delete(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr TransactionCallbackProxy_Get(HandleRef jarg1, HandleRef jarg2) { }

	public static void TransactionCallbackProxy_OnCompletion(HandleRef jarg1, bool jarg2) { }

	public static bool TransactionCallbackProxy_Set(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3, HandleRef jarg4) { }

	public static bool TransactionCallbackProxy_Update__SWIG_0(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3) { }

	public static bool TransactionCallbackProxy_Update__SWIG_1(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3) { }

	public static bool TransactionCallbackProxy_Update__SWIG_2(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3) { }

	public static void TransactionManagerProxy_CppDispose(HandleRef jarg1) { }

	public static IntPtr TransactionManagerProxy_RunTransaction(HandleRef jarg1, int jarg2, HandleRef jarg3, TransactionCallbackDelegate jarg4) { }

	public static int TransactionOptionsProxy_max_attempts(HandleRef jarg1) { }

	public static void TransactionOptionsProxy_set_max_attempts(HandleRef jarg1, int jarg2) { }

	public static int TransactionResultOfGetProxy_error_code(HandleRef jarg1) { }

	public static string TransactionResultOfGetProxy_error_message(HandleRef jarg1) { }

	public static bool TransactionResultOfGetProxy_is_valid(HandleRef jarg1) { }

	public static IntPtr TransactionResultOfGetProxy_TakeSnapshot(HandleRef jarg1) { }

	public static int USE_FIRESTORE_FUTURE_VOID_get() { }

	public static IntPtr WriteBatchProxy_Commit(HandleRef jarg1) { }

	public static IntPtr WriteBatchProxy_Delete(HandleRef jarg1, HandleRef jarg2) { }

	public static void WriteBatchSet(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3, HandleRef jarg4) { }

	public static void WriteBatchUpdate__SWIG_0(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3) { }

	public static void WriteBatchUpdate__SWIG_1(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3) { }

	public static void WriteBatchUpdate__SWIG_2(HandleRef jarg1, HandleRef jarg2, HandleRef jarg3) { }

}

