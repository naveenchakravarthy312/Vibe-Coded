namespace Firebase.Auth;

internal class AuthUtilPINVOKE
{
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

		public static void SWIGRegisterExceptionCallbacks_AuthUtil(ExceptionDelegate applicationDelegate, ExceptionDelegate arithmeticDelegate, ExceptionDelegate divideByZeroDelegate, ExceptionDelegate indexOutOfRangeDelegate, ExceptionDelegate invalidCastDelegate, ExceptionDelegate invalidOperationDelegate, ExceptionDelegate ioDelegate, ExceptionDelegate nullReferenceDelegate, ExceptionDelegate outOfMemoryDelegate, ExceptionDelegate overflowDelegate, ExceptionDelegate systemExceptionDelegate) { }

		public static void SWIGRegisterExceptionCallbacksArgument_AuthUtil(ExceptionArgumentDelegate argumentDelegate, ExceptionArgumentDelegate argumentNullDelegate, ExceptionArgumentDelegate argumentOutOfRangeDelegate) { }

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

		public static void SWIGRegisterStringCallback_AuthUtil(SWIGStringDelegate stringDelegate) { }

	}

	protected static SWIGExceptionHelper swigExceptionHelper; //Field offset: 0x0
	protected static SWIGStringHelper swigStringHelper; //Field offset: 0x8

	private static AuthUtilPINVOKE() { }

	public AuthUtilPINVOKE() { }

	public static IntPtr AdditionalUserInfo_ProfileInternal_get(HandleRef jarg1) { }

	public static string AdditionalUserInfo_ProviderId_get(HandleRef jarg1) { }

	public static IntPtr AdditionalUserInfo_UpdatedCredential_get(HandleRef jarg1) { }

	public static void AdditionalUserInfo_UpdatedCredential_set(HandleRef jarg1, HandleRef jarg2) { }

	public static string AdditionalUserInfo_UserName_get(HandleRef jarg1) { }

	public static IntPtr AuthResult_AdditionalUserInfoInternal_get(HandleRef jarg1) { }

	public static IntPtr AuthResult_CredentialInternal_get(HandleRef jarg1) { }

	public static IntPtr AuthResult_UserInternal_get(HandleRef jarg1) { }

	public static void AuthResult_UserInternal_set(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr CreateAuthStateListener(HandleRef jarg1, StateChangedDelegate jarg2) { }

	public static IntPtr CreateIdTokenListener(HandleRef jarg1, StateChangedDelegate jarg2) { }

	public static bool Credential_IsValid(HandleRef jarg1) { }

	public static string Credential_Provider_get(HandleRef jarg1) { }

	public static void delete_AdditionalUserInfo(HandleRef jarg1) { }

	public static void delete_AuthResult(HandleRef jarg1) { }

	public static void delete_Credential(HandleRef jarg1) { }

	public static void delete_EmailAuthProvider(HandleRef jarg1) { }

	public static void delete_FacebookAuthProvider(HandleRef jarg1) { }

	public static void delete_FederatedAuthProvider(HandleRef jarg1) { }

	public static void delete_FederatedOAuthProvider(HandleRef jarg1) { }

	public static void delete_FederatedOAuthProviderData(HandleRef jarg1) { }

	public static void delete_FederatedProviderData(HandleRef jarg1) { }

	public static void delete_FetchProvidersResult(HandleRef jarg1) { }

	public static void delete_FirebaseAuth(HandleRef jarg1) { }

	internal static void delete_FirebaseUserInternal(HandleRef jarg1) { }

	public static void delete_ForceResendingToken(HandleRef jarg1) { }

	public static void delete_Future_AuthResult(HandleRef jarg1) { }

	public static void delete_Future_Credential(HandleRef jarg1) { }

	public static void delete_Future_FetchProvidersResult(HandleRef jarg1) { }

	public static void delete_Future_User(HandleRef jarg1) { }

	public static void delete_Future_User_Value(HandleRef jarg1) { }

	public static void delete_GameCenterAuthProvider(HandleRef jarg1) { }

	public static void delete_GitHubAuthProvider(HandleRef jarg1) { }

	public static void delete_GoogleAuthProvider(HandleRef jarg1) { }

	public static void delete_MicrosoftAuthProvider(HandleRef jarg1) { }

	public static void delete_OAuthProvider(HandleRef jarg1) { }

	public static void delete_PhoneAuthCredential(HandleRef jarg1) { }

	public static void delete_PhoneAuthOptions(HandleRef jarg1) { }

	public static void delete_PlayGamesAuthProvider(HandleRef jarg1) { }

	public static void delete_TwitterAuthProvider(HandleRef jarg1) { }

	public static void delete_UserInfoInterface(HandleRef jarg1) { }

	public static void delete_UserInfoInterfaceList(HandleRef jarg1) { }

	public static void delete_UserMetadata(HandleRef jarg1) { }

	public static void delete_UserProfile(HandleRef jarg1) { }

	public static void DestroyAuthStateListener(HandleRef jarg1, IntPtr jarg2) { }

	public static void DestroyIdTokenListener(HandleRef jarg1, IntPtr jarg2) { }

	public static IntPtr EmailAuthProvider_GetCredential(string jarg1, string jarg2) { }

	public static string EmailAuthProvider_ProviderId_get() { }

	public static void ExportFix() { }

	public static IntPtr FacebookAuthProvider_GetCredential(string jarg1) { }

	public static string FacebookAuthProvider_ProviderId_get() { }

	public static void FederatedOAuthProvider_SetProviderData(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr FederatedOAuthProvider_SWIGUpcast(IntPtr jarg1) { }

	public static IntPtr FederatedOAuthProviderData_CustomParameters_get(HandleRef jarg1) { }

	public static void FederatedOAuthProviderData_CustomParameters_set(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr FederatedOAuthProviderData_Scopes_get(HandleRef jarg1) { }

	public static void FederatedOAuthProviderData_Scopes_set(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr FederatedOAuthProviderData_SWIGUpcast(IntPtr jarg1) { }

	public static string FederatedProviderData_ProviderId_get(HandleRef jarg1) { }

	public static void FederatedProviderData_ProviderId_set(HandleRef jarg1, string jarg2) { }

	public static IntPtr FetchProvidersResult_Providers_get(HandleRef jarg1) { }

	internal static IntPtr FirebaseAuth_CreateUserWithEmailAndPasswordInternalAsync(HandleRef jarg1, string jarg2, string jarg3) { }

	public static IntPtr FirebaseAuth_CurrentUserInternal_get(HandleRef jarg1) { }

	internal static IntPtr FirebaseAuth_FetchProvidersForEmailInternal(HandleRef jarg1, string jarg2) { }

	internal static IntPtr FirebaseAuth_GetAuthInternal(HandleRef jarg1, out int jarg2) { }

	internal static string FirebaseAuth_LanguageCodeInternal(HandleRef jarg1) { }

	internal static void FirebaseAuth_LogHeartbeatInternal(HandleRef jarg1) { }

	internal static void FirebaseAuth_ReleaseReferenceInternal(HandleRef jarg1) { }

	public static IntPtr FirebaseAuth_SendPasswordResetEmail(HandleRef jarg1, string jarg2) { }

	internal static void FirebaseAuth_SetLanguageCodeInternal(HandleRef jarg1, string jarg2) { }

	internal static IntPtr FirebaseAuth_SignInAndRetrieveDataWithCredentialInternalAsync(HandleRef jarg1, HandleRef jarg2) { }

	internal static IntPtr FirebaseAuth_SignInAnonymouslyInternalAsync(HandleRef jarg1) { }

	internal static IntPtr FirebaseAuth_SignInWithCredentialInternalAsync(HandleRef jarg1, HandleRef jarg2) { }

	internal static IntPtr FirebaseAuth_SignInWithCustomTokenInternalAsync(HandleRef jarg1, string jarg2) { }

	internal static IntPtr FirebaseAuth_SignInWithEmailAndPasswordInternalAsync(HandleRef jarg1, string jarg2, string jarg3) { }

	internal static IntPtr FirebaseAuth_SignInWithProviderInternalAsync(HandleRef jarg1, HandleRef jarg2) { }

	public static void FirebaseAuth_SignOut(HandleRef jarg1) { }

	public static void FirebaseAuth_UseAppLanguage(HandleRef jarg1) { }

	public static IntPtr FirebaseUserInternal_Delete(HandleRef jarg1) { }

	public static string FirebaseUserInternal_DisplayName_get(HandleRef jarg1) { }

	public static string FirebaseUserInternal_Email_get(HandleRef jarg1) { }

	internal static bool FirebaseUserInternal_EqualToInternal(HandleRef jarg1, HandleRef jarg2) { }

	public static bool FirebaseUserInternal_IsAnonymous_get(HandleRef jarg1) { }

	public static bool FirebaseUserInternal_IsEmailVerified_get(HandleRef jarg1) { }

	public static bool FirebaseUserInternal_IsValid(HandleRef jarg1) { }

	internal static IntPtr FirebaseUserInternal_LinkWithCredentialInternalAsync(HandleRef jarg1, HandleRef jarg2) { }

	internal static IntPtr FirebaseUserInternal_LinkWithProviderInternalAsync(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr FirebaseUserInternal_Metadata_get(HandleRef jarg1) { }

	public static string FirebaseUserInternal_PhoneNumber_get(HandleRef jarg1) { }

	public static string FirebaseUserInternal_PhotoUrlInternal_get(HandleRef jarg1) { }

	public static IntPtr FirebaseUserInternal_ProviderData_get(HandleRef jarg1) { }

	public static string FirebaseUserInternal_ProviderId_get(HandleRef jarg1) { }

	public static IntPtr FirebaseUserInternal_Reauthenticate(HandleRef jarg1, HandleRef jarg2) { }

	internal static IntPtr FirebaseUserInternal_ReauthenticateAndRetrieveDataInternalAsync(HandleRef jarg1, HandleRef jarg2) { }

	internal static IntPtr FirebaseUserInternal_ReauthenticateWithProviderInternalAsync(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr FirebaseUserInternal_Reload(HandleRef jarg1) { }

	public static IntPtr FirebaseUserInternal_SendEmailVerification(HandleRef jarg1) { }

	public static IntPtr FirebaseUserInternal_SendEmailVerificationBeforeUpdatingEmail(HandleRef jarg1, string jarg2) { }

	public static IntPtr FirebaseUserInternal_SWIGUpcast(IntPtr jarg1) { }

	public static IntPtr FirebaseUserInternal_Token(HandleRef jarg1, bool jarg2) { }

	internal static IntPtr FirebaseUserInternal_UnlinkInternalAsync(HandleRef jarg1, string jarg2) { }

	public static IntPtr FirebaseUserInternal_UpdatePassword(HandleRef jarg1, string jarg2) { }

	internal static IntPtr FirebaseUserInternal_UpdatePhoneNumberCredentialInternalAsync(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr FirebaseUserInternal_UpdateUserProfile(HandleRef jarg1, HandleRef jarg2) { }

	public static string FirebaseUserInternal_UserId_get(HandleRef jarg1) { }

	public static IntPtr Future_AuthResult_GetResult(HandleRef jarg1) { }

	public static void Future_AuthResult_SWIG_FreeCompletionData(IntPtr jarg1) { }

	public static IntPtr Future_AuthResult_SWIG_OnCompletion(HandleRef jarg1, SWIG_CompletionDelegate jarg2, int jarg3) { }

	public static IntPtr Future_AuthResult_SWIGUpcast(IntPtr jarg1) { }

	public static IntPtr Future_Credential_GetResult(HandleRef jarg1) { }

	public static void Future_Credential_SWIG_FreeCompletionData(IntPtr jarg1) { }

	public static IntPtr Future_Credential_SWIG_OnCompletion(HandleRef jarg1, SWIG_CompletionDelegate jarg2, int jarg3) { }

	public static IntPtr Future_Credential_SWIGUpcast(IntPtr jarg1) { }

	public static IntPtr Future_FetchProvidersResult_GetResult(HandleRef jarg1) { }

	public static void Future_FetchProvidersResult_SWIG_FreeCompletionData(IntPtr jarg1) { }

	public static IntPtr Future_FetchProvidersResult_SWIG_OnCompletion(HandleRef jarg1, SWIG_CompletionDelegate jarg2, int jarg3) { }

	public static IntPtr Future_FetchProvidersResult_SWIGUpcast(IntPtr jarg1) { }

	public static IntPtr Future_User_GetResult(HandleRef jarg1) { }

	public static void Future_User_SWIG_FreeCompletionData(IntPtr jarg1) { }

	public static IntPtr Future_User_SWIG_OnCompletion(HandleRef jarg1, SWIG_CompletionDelegate jarg2, int jarg3) { }

	public static IntPtr Future_User_SWIGUpcast(IntPtr jarg1) { }

	public static IntPtr Future_User_Value_GetResult(HandleRef jarg1) { }

	public static void Future_User_Value_SWIG_FreeCompletionData(IntPtr jarg1) { }

	public static IntPtr Future_User_Value_SWIG_OnCompletion(HandleRef jarg1, SWIG_CompletionDelegate jarg2, int jarg3) { }

	public static IntPtr Future_User_Value_SWIGUpcast(IntPtr jarg1) { }

	public static IntPtr GameCenterAuthProvider_GetCredential() { }

	public static bool GameCenterAuthProvider_IsPlayerAuthenticated() { }

	public static string GameCenterAuthProvider_ProviderId_get() { }

	public static IntPtr GitHubAuthProvider_GetCredential(string jarg1) { }

	public static string GitHubAuthProvider_ProviderId_get() { }

	public static IntPtr GoogleAuthProvider_GetCredential(string jarg1, string jarg2) { }

	public static string GoogleAuthProvider_ProviderId_get() { }

	public static string MicrosoftAuthProvider_ProviderId_get() { }

	public static IntPtr new_AuthResult() { }

	public static IntPtr new_Credential() { }

	public static IntPtr new_FederatedOAuthProvider__SWIG_0() { }

	public static IntPtr new_FederatedOAuthProvider__SWIG_1(HandleRef jarg1) { }

	public static IntPtr new_FederatedOAuthProviderData__SWIG_0() { }

	public static IntPtr new_FederatedOAuthProviderData__SWIG_1(string jarg1) { }

	public static IntPtr new_FederatedProviderData() { }

	public static IntPtr new_FetchProvidersResult() { }

	public static IntPtr new_FirebaseUserInternal__SWIG_0() { }

	public static IntPtr new_FirebaseUserInternal__SWIG_1(HandleRef jarg1) { }

	public static IntPtr new_Future_AuthResult() { }

	public static IntPtr new_Future_Credential() { }

	public static IntPtr new_Future_FetchProvidersResult() { }

	public static IntPtr new_Future_User() { }

	public static IntPtr new_Future_User_Value() { }

	public static IntPtr new_MicrosoftAuthProvider() { }

	public static IntPtr new_PhoneAuthCredential__SWIG_0() { }

	public static IntPtr new_PhoneAuthCredential__SWIG_1(HandleRef jarg1) { }

	public static IntPtr new_PhoneAuthOptions() { }

	public static IntPtr new_UserInfoInterface() { }

	public static IntPtr new_UserInfoInterfaceList__SWIG_0() { }

	public static IntPtr new_UserInfoInterfaceList__SWIG_1(HandleRef jarg1) { }

	public static IntPtr new_UserInfoInterfaceList__SWIG_2(int jarg1) { }

	public static IntPtr new_UserMetadata() { }

	public static IntPtr new_UserProfile() { }

	public static IntPtr OAuthProvider_GetCredential__SWIG_0(string jarg1, string jarg2, string jarg3) { }

	public static IntPtr OAuthProvider_GetCredential__SWIG_1(string jarg1, string jarg2, string jarg3, string jarg4) { }

	public static string PhoneAuthCredential_SmsCodeInternal_get(HandleRef jarg1) { }

	public static IntPtr PhoneAuthCredential_SWIGUpcast(IntPtr jarg1) { }

	public static IntPtr PhoneAuthOptions_ForceResendingToken_get(HandleRef jarg1) { }

	public static void PhoneAuthOptions_ForceResendingToken_set(HandleRef jarg1, HandleRef jarg2) { }

	public static string PhoneAuthOptions_PhoneNumber_get(HandleRef jarg1) { }

	public static void PhoneAuthOptions_PhoneNumber_set(HandleRef jarg1, string jarg2) { }

	public static uint PhoneAuthOptions_TimeoutInMilliseconds_get(HandleRef jarg1) { }

	public static void PhoneAuthOptions_TimeoutInMilliseconds_set(HandleRef jarg1, uint jarg2) { }

	internal static void PhoneAuthProviderInternal_DestroyListenerImplInternal(HandleRef jarg1, IntPtr jarg2) { }

	public static IntPtr PhoneAuthProviderInternal_GetCredential(HandleRef jarg1, string jarg2, string jarg3) { }

	public static IntPtr PhoneAuthProviderInternal_GetInstance(HandleRef jarg1) { }

	public static string PhoneAuthProviderInternal_ProviderId_get() { }

	public static void PhoneAuthProviderInternal_SetCallbacks(VerificationCompletedDelegate jarg1, VerificationFailedDelegate jarg2, CodeSentDelegate jarg3, TimeOutDelegate jarg4) { }

	internal static IntPtr PhoneAuthProviderInternal_VerifyPhoneNumberInternal(HandleRef jarg1, HandleRef jarg2, int jarg3) { }

	public static IntPtr PlayGamesAuthProvider_GetCredential(string jarg1) { }

	public static string PlayGamesAuthProvider_ProviderId_get() { }

	public static IntPtr TwitterAuthProvider_GetCredential(string jarg1, string jarg2) { }

	public static string TwitterAuthProvider_ProviderId_get() { }

	public static string UserInfoInterface_DisplayName_get(HandleRef jarg1) { }

	public static string UserInfoInterface_Email_get(HandleRef jarg1) { }

	public static string UserInfoInterface_PhoneNumberInternal_get(HandleRef jarg1) { }

	public static string UserInfoInterface_PhotoUrlInternal_get(HandleRef jarg1) { }

	public static string UserInfoInterface_ProviderId_get(HandleRef jarg1) { }

	public static string UserInfoInterface_UserId_get(HandleRef jarg1) { }

	public static void UserInfoInterfaceList_Add(HandleRef jarg1, HandleRef jarg2) { }

	public static void UserInfoInterfaceList_AddRange(HandleRef jarg1, HandleRef jarg2) { }

	public static uint UserInfoInterfaceList_capacity(HandleRef jarg1) { }

	public static void UserInfoInterfaceList_Clear(HandleRef jarg1) { }

	public static IntPtr UserInfoInterfaceList_getitem(HandleRef jarg1, int jarg2) { }

	public static IntPtr UserInfoInterfaceList_getitemcopy(HandleRef jarg1, int jarg2) { }

	public static IntPtr UserInfoInterfaceList_GetRange(HandleRef jarg1, int jarg2, int jarg3) { }

	public static void UserInfoInterfaceList_Insert(HandleRef jarg1, int jarg2, HandleRef jarg3) { }

	public static void UserInfoInterfaceList_InsertRange(HandleRef jarg1, int jarg2, HandleRef jarg3) { }

	public static void UserInfoInterfaceList_RemoveAt(HandleRef jarg1, int jarg2) { }

	public static void UserInfoInterfaceList_RemoveRange(HandleRef jarg1, int jarg2, int jarg3) { }

	public static IntPtr UserInfoInterfaceList_Repeat(HandleRef jarg1, int jarg2) { }

	public static void UserInfoInterfaceList_reserve(HandleRef jarg1, uint jarg2) { }

	public static void UserInfoInterfaceList_Reverse__SWIG_0(HandleRef jarg1) { }

	public static void UserInfoInterfaceList_Reverse__SWIG_1(HandleRef jarg1, int jarg2, int jarg3) { }

	public static void UserInfoInterfaceList_setitem(HandleRef jarg1, int jarg2, HandleRef jarg3) { }

	public static void UserInfoInterfaceList_SetRange(HandleRef jarg1, int jarg2, HandleRef jarg3) { }

	public static uint UserInfoInterfaceList_size(HandleRef jarg1) { }

	public static ulong UserMetadata_CreationTimestamp_get(HandleRef jarg1) { }

	public static ulong UserMetadata_LastSignInTimestamp_get(HandleRef jarg1) { }

	public static string UserProfile_DisplayName_get(HandleRef jarg1) { }

	public static void UserProfile_DisplayName_set(HandleRef jarg1, string jarg2) { }

	public static string UserProfile_PhotoUrlInternal_get(HandleRef jarg1) { }

	public static void UserProfile_PhotoUrlInternal_set(HandleRef jarg1, string jarg2) { }

}

