/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:crowdpulse_client/src/protocol/copilot_action_result.dart'
    as _ijlaejd3;
import 'package:crowdpulse_client/src/protocol/copilot_log.dart' as _i0v6nca4;
import 'package:crowdpulse_client/src/protocol/greetings/greeting.dart'
    as _iort4qbw;
import 'package:crowdpulse_client/src/protocol/join_room_response.dart'
    as _ii6f47qs;
import 'package:crowdpulse_client/src/protocol/pulse_mark.dart' as _ibv0o79x;
import 'package:crowdpulse_client/src/protocol/room.dart' as _ic59lxg0;
import 'package:crowdpulse_client/src/protocol/room_event.dart' as _ivmw0y7t;
import 'package:crowdpulse_client/src/protocol/room_snapshot.dart' as _iakit13s;
import 'package:crowdpulse_client/src/protocol/round_tally.dart' as _ikmbecon;
import 'package:crowdpulse_client/src/protocol/voice_narration_result.dart'
    as _ii30kgzb;
import 'package:crowdpulse_client/src/protocol/voice_status.dart' as _ion0z5gf;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Host-authorized Agentic AI Stage Co-Pilot endpoint.
///
/// Observes live PostgreSQL room state, plans the highest-impact next action,
/// executes it autonomously across connected devices, and records an auditable
/// reasoning trace in `crowd_copilot_log`.
/// {@category Endpoint}
class EndpointCopilot extends _isc.EndpointRef {
  EndpointCopilot(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'copilot';

  /// Host-only: runs one Observe -> Reason -> Act cycle for the room.
  _ida.Future<_ijlaejd3.CopilotActionResult> runStageCopilot({
    required String roomCode,
    String? goalPrompt,
    required bool autoExecute,
    required bool announceWithVoice,
  }) => caller.callServerEndpoint<_ijlaejd3.CopilotActionResult>(
    'copilot',
    'runStageCopilot',
    {
      'roomCode': roomCode,
      'goalPrompt': goalPrompt,
      'autoExecute': autoExecute,
      'announceWithVoice': announceWithVoice,
    },
  );

  /// Returns recent autonomous AI Co-Pilot decision traces for a room.
  _ida.Future<List<_i0v6nca4.CopilotLog>> getCopilotLogs(String roomCode) =>
      caller.callServerEndpoint<List<_i0v6nca4.CopilotLog>>(
        'copilot',
        'getCopilotLogs',
        {'roomCode': roomCode},
      );
}

/// Core real-time room, synchronized pulse canvas, and live blitz quiz/poll
/// endpoint for CrowdPulse (Track 01: Here, Together).
/// {@category Endpoint}
class EndpointRoom extends _isc.EndpointRef {
  EndpointRoom(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'room';

  /// Creates a new live room hosted by the currently authenticated user.
  _ida.Future<_ii6f47qs.JoinRoomResponse> createRoom({
    required String title,
    required String hostDisplayName,
    String? hostColorHex,
    String? voiceLanguage,
    String? voiceName,
  }) => caller.callServerEndpoint<_ii6f47qs.JoinRoomResponse>(
    'room',
    'createRoom',
    {
      'title': title,
      'hostDisplayName': hostDisplayName,
      'hostColorHex': hostColorHex,
      'voiceLanguage': voiceLanguage,
      'voiceName': voiceName,
    },
  );

  /// Lists rooms hosted by the signed-in user.
  _ida.Future<List<_ic59lxg0.Room>> listMyHostedRooms() =>
      caller.callServerEndpoint<List<_ic59lxg0.Room>>(
        'room',
        'listMyHostedRooms',
        {},
      );

  /// Re-enters an existing room as its verified host.
  _ida.Future<_ii6f47qs.JoinRoomResponse> rejoinAsHost(String roomCode) =>
      caller.callServerEndpoint<_ii6f47qs.JoinRoomResponse>(
        'room',
        'rejoinAsHost',
        {'roomCode': roomCode},
      );

  /// Joins an active room via its 6-character code, issuing a per-device
  /// participant token verified server-side on every subsequent action.
  _ida.Future<_ii6f47qs.JoinRoomResponse> joinRoom({
    required String roomCode,
    required String displayName,
    String? colorHex,
  }) => caller.callServerEndpoint<_ii6f47qs.JoinRoomResponse>(
    'room',
    'joinRoom',
    {
      'roomCode': roomCode,
      'displayName': displayName,
      'colorHex': colorHex,
    },
  );

  /// Fetches a safe snapshot of the room state (no tokens or secrets).
  _ida.Future<_iakit13s.RoomSnapshot> getRoomSnapshot(String roomCode) =>
      caller.callServerEndpoint<_iakit13s.RoomSnapshot>(
        'room',
        'getRoomSnapshot',
        {'roomCode': roomCode},
      );

  /// Streams live room events over a managed Serverpod WebSocket.
  _ida.Stream<_ivmw0y7t.RoomEvent> watchRoom(String roomCode) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_ivmw0y7t.RoomEvent>,
        _ivmw0y7t.RoomEvent
      >(
        'room',
        'watchRoom',
        {'roomCode': roomCode},
        {},
      );

  /// Host-only: switches every connected phone's active stage tab in sync.
  _ida.Future<_ic59lxg0.Room> setRoomMode({
    required String roomCode,
    required String mode,
  }) => caller.callServerEndpoint<_ic59lxg0.Room>(
    'room',
    'setRoomMode',
    {
      'roomCode': roomCode,
      'mode': mode,
    },
  );

  /// Participant-authorized: sends a synchronized pulse ripple or canvas stroke.
  _ida.Future<_ibv0o79x.PulseMark> sendPulseMark({
    required String roomCode,
    required int participantId,
    required String joinToken,
    required String kind,
    required double x,
    required double y,
    double? endX,
    double? endY,
  }) => caller.callServerEndpoint<_ibv0o79x.PulseMark>(
    'room',
    'sendPulseMark',
    {
      'roomCode': roomCode,
      'participantId': participantId,
      'joinToken': joinToken,
      'kind': kind,
      'x': x,
      'y': y,
      'endX': endX,
      'endY': endY,
    },
  );

  /// Host-only: clears the shared collaborative pulse canvas.
  _ida.Future<void> clearCanvas(String roomCode) =>
      caller.callServerEndpoint<void>(
        'room',
        'clearCanvas',
        {'roomCode': roomCode},
      );

  /// Host-only: starts a synchronized live quiz or crowd poll round.
  _ida.Future<_ikmbecon.RoundTally> startRound({
    required String roomCode,
    required String prompt,
    required String roundType,
    required List<String> options,
    int? correctOptionIndex,
    required int durationSeconds,
    required bool announceWithVoice,
  }) => caller.callServerEndpoint<_ikmbecon.RoundTally>(
    'room',
    'startRound',
    {
      'roomCode': roomCode,
      'prompt': prompt,
      'roundType': roundType,
      'options': options,
      'correctOptionIndex': correctOptionIndex,
      'durationSeconds': durationSeconds,
      'announceWithVoice': announceWithVoice,
    },
  );

  /// Participant-authorized: submits a single vote/answer for an active round.
  _ida.Future<_ikmbecon.RoundTally> submitVote({
    required String roomCode,
    required int roundId,
    required int participantId,
    required String joinToken,
    required int optionIndex,
  }) => caller.callServerEndpoint<_ikmbecon.RoundTally>(
    'room',
    'submitVote',
    {
      'roomCode': roomCode,
      'roundId': roundId,
      'participantId': participantId,
      'joinToken': joinToken,
      'optionIndex': optionIndex,
    },
  );

  /// Host-only: reveals the answer and streams updated leaderboard scores.
  _ida.Future<_ikmbecon.RoundTally> revealRound({
    required String roomCode,
    required int roundId,
  }) => caller.callServerEndpoint<_ikmbecon.RoundTally>(
    'room',
    'revealRound',
    {
      'roomCode': roomCode,
      'roundId': roundId,
    },
  );

  /// Host-only: closes the room and locks final podium standings.
  _ida.Future<_ic59lxg0.Room> closeRoom(String roomCode) =>
      caller.callServerEndpoint<_ic59lxg0.Room>(
        'room',
        'closeRoom',
        {'roomCode': roomCode},
      );
}

/// Optional Gnani.ai Voice (Timbre v3.0) endpoint backed strictly by
/// Serverpod passwords/secrets (`gnaniApiKey`).
/// {@category Endpoint}
class EndpointVoice extends _isc.EndpointRef {
  EndpointVoice(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'voice';

  /// Returns public voice capabilities and whether a Gnani Cloud secret is set.
  _ida.Future<_ion0z5gf.VoiceStatus> getVoiceStatus() =>
      caller.callServerEndpoint<_ion0z5gf.VoiceStatus>(
        'voice',
        'getVoiceStatus',
        {},
      );

  /// Host-only: updates the default voice language and speaker for a room.
  _ida.Future<_ic59lxg0.Room> updateRoomVoiceConfig({
    required String roomCode,
    required String languageCode,
    required String voiceName,
  }) => caller.callServerEndpoint<_ic59lxg0.Room>(
    'voice',
    'updateRoomVoiceConfig',
    {
      'roomCode': roomCode,
      'languageCode': languageCode,
      'voiceName': voiceName,
    },
  );

  /// Host-only: synthesizes a live announcement via Gnani Timbre v3.0 (or
  /// device speech fallback) and broadcasts the cue to every phone in the room.
  _ida.Future<_ii30kgzb.VoiceNarrationResult> narrateToRoom({
    required String roomCode,
    required String text,
    String? languageCode,
    String? voiceName,
  }) => caller.callServerEndpoint<_ii30kgzb.VoiceNarrationResult>(
    'voice',
    'narrateToRoom',
    {
      'roomCode': roomCode,
      'text': text,
      'languageCode': languageCode,
      'voiceName': voiceName,
    },
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_iort4qbw.Greeting> hello(String name) =>
      caller.callServerEndpoint<_iort4qbw.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointCopilot copilot = EndpointCopilot(this);

  late final EndpointRoom room = EndpointRoom(this);

  late final EndpointVoice voice = EndpointVoice(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'copilot': copilot,
    'room': room,
    'voice': voice,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
