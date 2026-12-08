namespace Nakama;

public interface IClient
{

	public bool AutoRefreshSession
	{
		 get { } //Length: 0
	}

	public RetryConfiguration GlobalRetryConfiguration
	{
		 get { } //Length: 0
		 set { } //Length: 0
	}

	public string Host
	{
		 get { } //Length: 0
	}

	public int Port
	{
		 get { } //Length: 0
	}

	public int RetryJitterSeed
	{
		 get { } //Length: 0
	}

	public string Scheme
	{
		 get { } //Length: 0
	}

	public string ServerKey
	{
		 get { } //Length: 0
	}

	public int Timeout
	{
		 get { } //Length: 0
		 set { } //Length: 0
	}

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task AddFriendsAsync(ISession session, IEnumerable<String> ids, IEnumerable<String> usernames, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task AddFriendsAsync(ISession session, IEnumerable<String> ids, IEnumerable<String> usernames = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task AddGroupUsersAsync(ISession session, string groupId, IEnumerable<String> ids, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task AddGroupUsersAsync(ISession session, string groupId, IEnumerable<String> ids, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	public Task<ISession> AuthenticateAppleAsync(string token, string username = null, bool create = true, Dictionary<String, String> vars = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<ISession> AuthenticateAppleAsync(string token, string username, bool create, Dictionary<String, String> vars, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<ISession> AuthenticateCustomAsync(string id, string username = null, bool create = true, Dictionary<String, String> vars = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<ISession> AuthenticateCustomAsync(string id, string username, bool create, Dictionary<String, String> vars, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<ISession> AuthenticateDeviceAsync(string id, string username, bool create, Dictionary<String, String> vars, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<ISession> AuthenticateDeviceAsync(string id, string username = null, bool create = true, Dictionary<String, String> vars = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<ISession> AuthenticateEmailAsync(string email, string password, string username, bool create, Dictionary<String, String> vars, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<ISession> AuthenticateEmailAsync(string email, string password, string username = null, bool create = true, Dictionary<String, String> vars = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<ISession> AuthenticateFacebookAsync(string token, string username, bool create, bool import, Dictionary<String, String> vars, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<ISession> AuthenticateFacebookAsync(string token, string username = null, bool create = true, bool import = true, Dictionary<String, String> vars = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<ISession> AuthenticateGameCenterAsync(string bundleId, string playerId, string publicKeyUrl, string salt, string signature, string timestamp, string username, bool create, Dictionary<String, String> vars, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<ISession> AuthenticateGameCenterAsync(string bundleId, string playerId, string publicKeyUrl, string salt, string signature, string timestamp, string username = null, bool create = true, Dictionary<String, String> vars = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<ISession> AuthenticateGoogleAsync(string token, string username, bool create, Dictionary<String, String> vars, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<ISession> AuthenticateGoogleAsync(string token, string username = null, bool create = true, Dictionary<String, String> vars = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<ISession> AuthenticateSteamAsync(string token, string username, bool create, bool import, Dictionary<String, String> vars, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<ISession> AuthenticateSteamAsync(string token, string username = null, bool create = true, bool import = true, Dictionary<String, String> vars = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task BanGroupUsersAsync(ISession session, string groupId, IEnumerable<String> ids, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task BanGroupUsersAsync(ISession session, string groupId, IEnumerable<String> ids, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	public Task BlockFriendsAsync(ISession session, IEnumerable<String> ids, IEnumerable<String> usernames = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task BlockFriendsAsync(ISession session, IEnumerable<String> ids, IEnumerable<String> usernames, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiGroup> CreateGroupAsync(ISession session, string name, string description, string avatarUrl, string langTag, bool open, int maxCount, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiGroup> CreateGroupAsync(ISession session, string name, string description = "", string avatarUrl = null, string langTag = null, bool open = true, int maxCount = 100, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task DeleteFriendsAsync(ISession session, IEnumerable<String> ids, IEnumerable<String> usernames, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task DeleteFriendsAsync(ISession session, IEnumerable<String> ids, IEnumerable<String> usernames = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	public Task DeleteGroupAsync(ISession session, string groupId, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task DeleteGroupAsync(ISession session, string groupId, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task DeleteLeaderboardRecordAsync(ISession session, string leaderboardId, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task DeleteLeaderboardRecordAsync(ISession session, string leaderboardId, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task DeleteNotificationsAsync(ISession session, IEnumerable<String> ids, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task DeleteNotificationsAsync(ISession session, IEnumerable<String> ids, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	public Task DeleteStorageObjectsAsync(ISession session, StorageObjectId[] ids, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task DeleteStorageObjectsAsync(ISession session, StorageObjectId[] ids, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task DemoteGroupUsersAsync(ISession session, string groupId, IEnumerable<String> userIds, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task DemoteGroupUsersAsync(ISession session, string groupId, IEnumerable<String> userIds, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task EventAsync(ISession session, string name, Dictionary<String, String> properties, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task EventAsync(ISession session, string name, Dictionary<String, String> properties, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public bool get_AutoRefreshSession() { }

	public RetryConfiguration get_GlobalRetryConfiguration() { }

	public string get_Host() { }

	public int get_Port() { }

	public int get_RetryJitterSeed() { }

	public string get_Scheme() { }

	public string get_ServerKey() { }

	public int get_Timeout() { }

	public Task<IApiAccount> GetAccountAsync(ISession session, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiAccount> GetAccountAsync(ISession session, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiUsers> GetUsersAsync(ISession session, IEnumerable<String> ids, IEnumerable<String> usernames = null, IEnumerable<String> facebookIds = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiUsers> GetUsersAsync(ISession session, IEnumerable<String> ids, IEnumerable<String> usernames, IEnumerable<String> facebookIds, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task ImportFacebookFriendsAsync(ISession session, string token, Nullable<Boolean> reset = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task ImportFacebookFriendsAsync(ISession session, string token, Nullable<Boolean> reset, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task ImportSteamFriendsAsync(ISession session, string token, Nullable<Boolean> reset, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task ImportSteamFriendsAsync(ISession session, string token, Nullable<Boolean> reset = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task JoinGroupAsync(ISession session, string groupId, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task JoinGroupAsync(ISession session, string groupId, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	public Task JoinTournamentAsync(ISession session, string tournamentId, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task JoinTournamentAsync(ISession session, string tournamentId, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task KickGroupUsersAsync(ISession session, string groupId, IEnumerable<String> ids, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task KickGroupUsersAsync(ISession session, string groupId, IEnumerable<String> ids, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task LeaveGroupAsync(ISession session, string groupId, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task LeaveGroupAsync(ISession session, string groupId, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task LinkAppleAsync(ISession session, string token, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task LinkAppleAsync(ISession session, string token, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	public Task LinkCustomAsync(ISession session, string id, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task LinkCustomAsync(ISession session, string id, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task LinkDeviceAsync(ISession session, string id, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task LinkDeviceAsync(ISession session, string id, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task LinkEmailAsync(ISession session, string email, string password, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task LinkEmailAsync(ISession session, string email, string password, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task LinkFacebookAsync(ISession session, string token, Nullable<Boolean> import = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task LinkFacebookAsync(ISession session, string token, Nullable<Boolean> import, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task LinkGameCenterAsync(ISession session, string bundleId, string playerId, string publicKeyUrl, string salt, string signature, string timestamp, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task LinkGameCenterAsync(ISession session, string bundleId, string playerId, string publicKeyUrl, string salt, string signature, string timestamp, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task LinkGoogleAsync(ISession session, string token, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task LinkGoogleAsync(ISession session, string token, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task LinkSteamAsync(ISession session, string token, bool import, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task LinkSteamAsync(ISession session, string token, bool import, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiChannelMessageList> ListChannelMessagesAsync(ISession session, IChannel channel, int limit, bool forward, string cursor, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiChannelMessageList> ListChannelMessagesAsync(ISession session, string channelId, int limit, bool forward, string cursor, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiChannelMessageList> ListChannelMessagesAsync(ISession session, string channelId, int limit = 1, bool forward = true, string cursor = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	public Task<IApiChannelMessageList> ListChannelMessagesAsync(ISession session, IChannel channel, int limit = 1, bool forward = true, string cursor = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiFriendList> ListFriendsAsync(ISession session, Nullable<Int32> state, int limit, string cursor, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiFriendList> ListFriendsAsync(ISession session, Nullable<Int32> state = null, int limit = 1, string cursor = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiGroupList> ListGroupsAsync(ISession session, string name, int limit, string cursor, string langTag, Nullable<Int32> members, Nullable<Boolean> open, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiGroupList> ListGroupsAsync(ISession session, string name = null, int limit = 1, string cursor = null, string langTag = null, Nullable<Int32> members = null, Nullable<Boolean> open = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiGroupUserList> ListGroupUsersAsync(ISession session, string groupId, Nullable<Int32> state, int limit, string cursor, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiGroupUserList> ListGroupUsersAsync(ISession session, string groupId, Nullable<Int32> state = null, int limit = 1, string cursor = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiLeaderboardRecordList> ListLeaderboardRecordsAroundOwnerAsync(ISession session, string leaderboardId, string ownerId, Nullable<Int64> expiry, int limit, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiLeaderboardRecordList> ListLeaderboardRecordsAroundOwnerAsync(ISession session, string leaderboardId, string ownerId, Nullable<Int64> expiry = null, int limit = 1, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiLeaderboardRecordList> ListLeaderboardRecordsAsync(ISession session, string leaderboardId, IEnumerable<String> ownerIds, Nullable<Int64> expiry, int limit, string cursor, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiLeaderboardRecordList> ListLeaderboardRecordsAsync(ISession session, string leaderboardId, IEnumerable<String> ownerIds = null, Nullable<Int64> expiry = null, int limit = 1, string cursor = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	public Task<IApiMatchList> ListMatchesAsync(ISession session, int min, int max, int limit, bool authoritative, string label, string query, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiMatchList> ListMatchesAsync(ISession session, int min, int max, int limit, bool authoritative, string label, string query, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiNotificationList> ListNotificationsAsync(ISession session, int limit, string cacheableCursor, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiNotificationList> ListNotificationsAsync(ISession session, int limit = 1, string cacheableCursor = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("ListStorageObjects is obsolete, please use ListStorageObjectsAsync instead.", False)]
	public Task<IApiStorageObjectList> ListStorageObjects(ISession session, string collection, int limit = 1, string cursor = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiStorageObjectList> ListStorageObjectsAsync(ISession session, string collection, int limit, string cursor, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiStorageObjectList> ListStorageObjectsAsync(ISession session, string collection, int limit = 1, string cursor = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiTournamentRecordList> ListTournamentRecordsAroundOwnerAsync(ISession session, string tournamentId, string ownerId, Nullable<Int64> expiry, int limit, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiTournamentRecordList> ListTournamentRecordsAroundOwnerAsync(ISession session, string tournamentId, string ownerId, Nullable<Int64> expiry = null, int limit = 1, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiTournamentRecordList> ListTournamentRecordsAsync(ISession session, string tournamentId, IEnumerable<String> ownerIds, Nullable<Int64> expiry, int limit, string cursor, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiTournamentRecordList> ListTournamentRecordsAsync(ISession session, string tournamentId, IEnumerable<String> ownerIds = null, Nullable<Int64> expiry = null, int limit = 1, string cursor = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	public Task<IApiTournamentList> ListTournamentsAsync(ISession session, int categoryStart, int categoryEnd, Nullable<Int32> startTime = null, Nullable<Int32> endTime = null, int limit = 1, string cursor = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiTournamentList> ListTournamentsAsync(ISession session, int categoryStart, int categoryEnd, Nullable<Int32> startTime, Nullable<Int32> endTime, int limit, string cursor, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiUserGroupList> ListUserGroupsAsync(ISession session, string userId, Nullable<Int32> state, int limit, string cursor, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiUserGroupList> ListUserGroupsAsync(ISession session, string userId, Nullable<Int32> state = null, int limit = 1, string cursor = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	public Task<IApiUserGroupList> ListUserGroupsAsync(ISession session, Nullable<Int32> state = null, int limit = 1, string cursor = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiUserGroupList> ListUserGroupsAsync(ISession session, Nullable<Int32> state, int limit, string cursor, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiStorageObjectList> ListUsersStorageObjectsAsync(ISession session, string collection, string userId, int limit, string cursor, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiStorageObjectList> ListUsersStorageObjectsAsync(ISession session, string collection, string userId, int limit = 1, string cursor = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	public Task PromoteGroupUsersAsync(ISession session, string groupId, IEnumerable<String> ids, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task PromoteGroupUsersAsync(ISession session, string groupId, IEnumerable<String> ids, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiStorageObjects> ReadStorageObjectsAsync(ISession session, IApiReadStorageObjectId[] ids, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiStorageObjects> ReadStorageObjectsAsync(ISession session, IApiReadStorageObjectId[] ids, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiRpc> RpcAsync(ISession session, string id, string payload, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiRpc> RpcAsync(ISession session, string id, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiRpc> RpcAsync(string httpKey, string id, string payload, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiRpc> RpcAsync(ISession session, string id, string payload, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	public Task<IApiRpc> RpcAsync(ISession session, string id, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	public Task<IApiRpc> RpcAsync(string httpKey, string id, string payload = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	public Task SessionLogoutAsync(ISession session, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	public Task SessionLogoutAsync(string authToken, string refreshToken, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task SessionLogoutAsync(string authToken, string refreshToken, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task SessionLogoutAsync(ISession session, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<ISession> SessionRefreshAsync(ISession session, Dictionary<String, String> vars = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<ISession> SessionRefreshAsync(ISession session, Dictionary<String, String> vars, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public void set_GlobalRetryConfiguration(RetryConfiguration value) { }

	public void set_Timeout(int value) { }

	public Task UnlinkAppleAsync(ISession session, string token, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task UnlinkAppleAsync(ISession session, string token, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task UnlinkCustomAsync(ISession session, string id, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task UnlinkCustomAsync(ISession session, string id, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task UnlinkDeviceAsync(ISession session, string id, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task UnlinkDeviceAsync(ISession session, string id, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	public Task UnlinkEmailAsync(ISession session, string email, string password, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task UnlinkEmailAsync(ISession session, string email, string password, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task UnlinkFacebookAsync(ISession session, string token, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task UnlinkFacebookAsync(ISession session, string token, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task UnlinkGameCenterAsync(ISession session, string bundleId, string playerId, string publicKeyUrl, string salt, string signature, string timestamp, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task UnlinkGameCenterAsync(ISession session, string bundleId, string playerId, string publicKeyUrl, string salt, string signature, string timestamp, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task UnlinkGoogleAsync(ISession session, string token, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task UnlinkGoogleAsync(ISession session, string token, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task UnlinkSteamAsync(ISession session, string token, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task UnlinkSteamAsync(ISession session, string token, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task UpdateAccountAsync(ISession session, string username, string displayName, string avatarUrl, string langTag, string location, string timezone, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task UpdateAccountAsync(ISession session, string username, string displayName = null, string avatarUrl = null, string langTag = null, string location = null, string timezone = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task UpdateGroupAsync(ISession session, string groupId, string name, bool open, string description, string avatarUrl, string langTag, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task UpdateGroupAsync(ISession session, string groupId, string name, bool open, string description = null, string avatarUrl = null, string langTag = null, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiValidatePurchaseResponse> ValidatePurchaseAppleAsync(ISession session, string receipt, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiValidatePurchaseResponse> ValidatePurchaseAppleAsync(ISession session, string receipt, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	public Task<IApiValidatePurchaseResponse> ValidatePurchaseGoogleAsync(ISession session, string receipt, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiValidatePurchaseResponse> ValidatePurchaseGoogleAsync(ISession session, string receipt, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiValidatePurchaseResponse> ValidatePurchaseHuaweiAsync(ISession session, string receipt, string signature, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiValidatePurchaseResponse> ValidatePurchaseHuaweiAsync(ISession session, string receipt, string signature, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiLeaderboardRecord> WriteLeaderboardRecordAsync(ISession session, string leaderboardId, long score, long subScore = 0, string metadata = null, ApiOperator apiOperator = 0, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiLeaderboardRecord> WriteLeaderboardRecordAsync(ISession session, string leaderboardId, long score, long subScore, string metadata, ApiOperator apiOperator, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiStorageObjectAcks> WriteStorageObjectsAsync(ISession session, IApiWriteStorageObject[] objects, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiStorageObjectAcks> WriteStorageObjectsAsync(ISession session, IApiWriteStorageObject[] objects, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

	public Task<IApiLeaderboardRecord> WriteTournamentRecordAsync(ISession session, string tournamentId, long score, long subScore = 0, string metadata = null, ApiOperator apiOperator = 0, RetryConfiguration retryConfiguration = null, CancellationToken canceller = null) { }

	[Obsolete("Prefer the overload taking a CancellationToken canceller")]
	public Task<IApiLeaderboardRecord> WriteTournamentRecordAsync(ISession session, string tournamentId, long score, long subScore, string metadata, ApiOperator apiOperator, RetryConfiguration retryConfiguration, CancellationTokenSource canceller) { }

}

