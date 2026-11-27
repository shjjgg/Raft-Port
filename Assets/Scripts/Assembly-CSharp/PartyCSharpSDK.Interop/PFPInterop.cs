using System;
using System.Runtime.InteropServices;

namespace PartyCSharpSDK.Interop
{
internal class PFPInterop
{
	private const string ThunkDllName = "PartyWin32";

	internal static uint PartyChatControlSendText(PARTY_CHAT_CONTROL_HANDLE chatControl, uint targetChatControlCount, IntPtr targetChatControls, byte[] chatText, uint dataBufferCount, IntPtr dataBuffers)
	{
		global::PartyStub.Log("PartyChatControlSendText");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetAudioEncoderBitrate(PARTY_CHAT_CONTROL_HANDLE chatControl, out uint bitrate)
	{
		global::PartyStub.Log("PartyChatControlGetAudioEncoderBitrate");
		bitrate = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlSetAudioEncoderBitrate(PARTY_CHAT_CONTROL_HANDLE chatControl, uint bitrate, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyChatControlSetAudioEncoderBitrate");
		return PartyError.UnsupportedPartyOption;
	}


	internal unsafe static uint PartyChatControlConfigureAudioManipulationCaptureStream(PARTY_CHAT_CONTROL_HANDLE chatControl, PARTY_AUDIO_MANIPULATION_SINK_STREAM_CONFIGURATION* configuration, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyChatControlConfigureAudioManipulationCaptureStream");
		return PartyError.UnsupportedPartyOption;
	}


	internal unsafe static uint PartyChatControlGetSharedPropertyKeys(PARTY_CHAT_CONTROL_HANDLE chatControl, out uint propertyCount, out UTF8StringPtr* keys)
	{
		global::PartyStub.Log("PartyChatControlGetSharedPropertyKeys");
		propertyCount = default;
		keys = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlSetTextToSpeechProfile(PARTY_CHAT_CONTROL_HANDLE chatControl, PARTY_SYNTHESIZE_TEXT_TO_SPEECH_TYPE type, byte[] profileIdentifier, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyChatControlSetTextToSpeechProfile");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetTextToSpeechProfile(PARTY_CHAT_CONTROL_HANDLE chatControl, PARTY_SYNTHESIZE_TEXT_TO_SPEECH_TYPE type, out PARTY_TEXT_TO_SPEECH_PROFILE_HANDLE profile)
	{
		global::PartyStub.Log("PartyChatControlGetTextToSpeechProfile");
		profile = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyTextToSpeechProfileGetName(PARTY_TEXT_TO_SPEECH_PROFILE_HANDLE profile, out UTF8StringPtr name)
	{
		global::PartyStub.Log("PartyTextToSpeechProfileGetName");
		name = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyTextToSpeechProfileGetGender(PARTY_TEXT_TO_SPEECH_PROFILE_HANDLE profile, out PARTY_GENDER gender)
	{
		global::PartyStub.Log("PartyTextToSpeechProfileGetGender");
		gender = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetLanguage(PARTY_CHAT_CONTROL_HANDLE chatControl, out UTF8StringPtr languageCode)
	{
		global::PartyStub.Log("PartyChatControlGetLanguage");
		languageCode = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlSetAudioOutput(PARTY_CHAT_CONTROL_HANDLE chatControl, PARTY_AUDIO_DEVICE_SELECTION_TYPE audioDeviceSelectionType, byte[] audioDeviceSelectionContext, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyChatControlSetAudioOutput");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetAudioOutput(PARTY_CHAT_CONTROL_HANDLE chatControl, out PARTY_AUDIO_DEVICE_SELECTION_TYPE audioDeviceSelectionType, out UTF8StringPtr audioDeviceSelectionContext, out UTF8StringPtr deviceId)
	{
		global::PartyStub.Log("PartyChatControlGetAudioOutput");
		audioDeviceSelectionType = default;
		audioDeviceSelectionContext = default;
		deviceId = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlSetLanguage(PARTY_CHAT_CONTROL_HANDLE chatControl, byte[] languageCode, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyChatControlSetLanguage");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetDevice(PARTY_CHAT_CONTROL_HANDLE chatControl, out PARTY_DEVICE_HANDLE device)
	{
		global::PartyStub.Log("PartyChatControlGetDevice");
		device = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlSetSharedProperties(PARTY_CHAT_CONTROL_HANDLE chatControl, uint propertyCount, [In] UTF8StringPtr[] keys, [In] PARTY_DATA_BUFFER[] values)
	{
		global::PartyStub.Log("PartyChatControlSetSharedProperties");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetAvailableTextToSpeechProfiles(PARTY_CHAT_CONTROL_HANDLE chatControl, out uint profileCount, out IntPtr profiles)
	{
		global::PartyStub.Log("PartyChatControlGetAvailableTextToSpeechProfiles");
		profileCount = default;
		profiles = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetCustomContext(PARTY_CHAT_CONTROL_HANDLE chatControl, out IntPtr customContext)
	{
		global::PartyStub.Log("PartyChatControlGetCustomContext");
		customContext = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyTextToSpeechProfileGetLanguageCode(PARTY_TEXT_TO_SPEECH_PROFILE_HANDLE profile, out UTF8StringPtr languageCode)
	{
		global::PartyStub.Log("PartyTextToSpeechProfileGetLanguageCode");
		languageCode = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlSetCustomContext(PARTY_CHAT_CONTROL_HANDLE chatControl, IntPtr customContext)
	{
		global::PartyStub.Log("PartyChatControlSetCustomContext");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlIsLocal(PARTY_CHAT_CONTROL_HANDLE chatControl, out byte isLocal)
	{
		global::PartyStub.Log("PartyChatControlIsLocal");
		isLocal = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetIncomingTextMuted(PARTY_CHAT_CONTROL_HANDLE chatControl, PARTY_CHAT_CONTROL_HANDLE targetChatControl, out byte muted)
	{
		global::PartyStub.Log("PartyChatControlGetIncomingTextMuted");
		muted = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlSetIncomingTextMuted(PARTY_CHAT_CONTROL_HANDLE chatControl, PARTY_CHAT_CONTROL_HANDLE targetChatControl, byte muted)
	{
		global::PartyStub.Log("PartyChatControlSetIncomingTextMuted");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlSetPermissions(PARTY_CHAT_CONTROL_HANDLE chatControl, PARTY_CHAT_CONTROL_HANDLE targetChatControl, PARTY_CHAT_PERMISSION_OPTIONS chatPermissionOptions)
	{
		global::PartyStub.Log("PartyChatControlSetPermissions");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetPermissions(PARTY_CHAT_CONTROL_HANDLE chatControl, PARTY_CHAT_CONTROL_HANDLE targetChatControl, out PARTY_CHAT_PERMISSION_OPTIONS chatPermissionOptions)
	{
		global::PartyStub.Log("PartyChatControlGetPermissions");
		chatPermissionOptions = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetNetworks(PARTY_CHAT_CONTROL_HANDLE chatControl, out uint networkCount, out IntPtr networks)
	{
		global::PartyStub.Log("PartyChatControlGetNetworks");
		networkCount = default;
		networks = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal unsafe static uint PartyChatControlConfigureAudioManipulationVoiceStream(PARTY_CHAT_CONTROL_HANDLE chatControl, PARTY_AUDIO_MANIPULATION_SOURCE_STREAM_CONFIGURATION* configuration, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyChatControlConfigureAudioManipulationVoiceStream");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetLocalChatIndicator(PARTY_CHAT_CONTROL_HANDLE chatControl, out PARTY_LOCAL_CHAT_CONTROL_CHAT_INDICATOR chatIndicator)
	{
		global::PartyStub.Log("PartyChatControlGetLocalChatIndicator");
		chatIndicator = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal unsafe static uint PartyChatControlGetSharedProperty(PARTY_CHAT_CONTROL_HANDLE chatControl, byte[] key, out PARTY_DATA_BUFFER* value)
	{
		global::PartyStub.Log("PartyChatControlGetSharedProperty");
		value = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetAudioInputMuted(PARTY_CHAT_CONTROL_HANDLE chatControl, out byte muted)
	{
		global::PartyStub.Log("PartyChatControlGetAudioInputMuted");
		muted = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlSetAudioInputMuted(PARTY_CHAT_CONTROL_HANDLE chatControl, byte muted)
	{
		global::PartyStub.Log("PartyChatControlSetAudioInputMuted");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlSetAudioRenderVolume(PARTY_CHAT_CONTROL_HANDLE chatControl, PARTY_CHAT_CONTROL_HANDLE targetChatControl, float volume)
	{
		global::PartyStub.Log("PartyChatControlSetAudioRenderVolume");
		return PartyError.UnsupportedPartyOption;
	}


	internal unsafe static uint PartyChatControlConfigureAudioManipulationRenderStream(PARTY_CHAT_CONTROL_HANDLE chatControl, PARTY_AUDIO_MANIPULATION_SINK_STREAM_CONFIGURATION* configuration, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyChatControlConfigureAudioManipulationRenderStream");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetAudioRenderVolume(PARTY_CHAT_CONTROL_HANDLE chatControl, PARTY_CHAT_CONTROL_HANDLE targetChatControl, out float volume)
	{
		global::PartyStub.Log("PartyChatControlGetAudioRenderVolume");
		volume = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetEntityId(PARTY_CHAT_CONTROL_HANDLE chatControl, out UTF8StringPtr entityId)
	{
		global::PartyStub.Log("PartyChatControlGetEntityId");
		entityId = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetTranscriptionOptions(PARTY_CHAT_CONTROL_HANDLE chatControl, out PARTY_VOICE_CHAT_TRANSCRIPTION_OPTIONS options)
	{
		global::PartyStub.Log("PartyChatControlGetTranscriptionOptions");
		options = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyTextToSpeechProfileGetIdentifier(PARTY_TEXT_TO_SPEECH_PROFILE_HANDLE profile, out UTF8StringPtr identifier)
	{
		global::PartyStub.Log("PartyTextToSpeechProfileGetIdentifier");
		identifier = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlSetTranscriptionOptions(PARTY_CHAT_CONTROL_HANDLE chatControl, PARTY_VOICE_CHAT_TRANSCRIPTION_OPTIONS options, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyChatControlSetTranscriptionOptions");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyTextToSpeechProfileSetCustomContext(PARTY_TEXT_TO_SPEECH_PROFILE_HANDLE profile, IntPtr customContext)
	{
		global::PartyStub.Log("PartyTextToSpeechProfileSetCustomContext");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyTextToSpeechProfileGetCustomContext(PARTY_TEXT_TO_SPEECH_PROFILE_HANDLE profile, out IntPtr customContext)
	{
		global::PartyStub.Log("PartyTextToSpeechProfileGetCustomContext");
		customContext = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlPopulateAvailableTextToSpeechProfiles(PARTY_CHAT_CONTROL_HANDLE chatControl, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyChatControlPopulateAvailableTextToSpeechProfiles");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetChatIndicator(PARTY_CHAT_CONTROL_HANDLE chatControl, PARTY_CHAT_CONTROL_HANDLE targetChatControl, out PARTY_CHAT_CONTROL_CHAT_INDICATOR chatIndicator)
	{
		global::PartyStub.Log("PartyChatControlGetChatIndicator");
		chatIndicator = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlSetTextChatOptions(PARTY_CHAT_CONTROL_HANDLE chatControl, PARTY_TEXT_CHAT_OPTIONS options, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyChatControlSetTextChatOptions");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetTextChatOptions(PARTY_CHAT_CONTROL_HANDLE chatControl, out PARTY_TEXT_CHAT_OPTIONS options)
	{
		global::PartyStub.Log("PartyChatControlGetTextChatOptions");
		options = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetIncomingAudioMuted(PARTY_CHAT_CONTROL_HANDLE chatControl, PARTY_CHAT_CONTROL_HANDLE targetChatControl, out byte muted)
	{
		global::PartyStub.Log("PartyChatControlGetIncomingAudioMuted");
		muted = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlSetIncomingAudioMuted(PARTY_CHAT_CONTROL_HANDLE chatControl, PARTY_CHAT_CONTROL_HANDLE targetChatControl, byte muted)
	{
		global::PartyStub.Log("PartyChatControlSetIncomingAudioMuted");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetLocalUser(PARTY_CHAT_CONTROL_HANDLE chatControl, out PARTY_LOCAL_USER_HANDLE localUser)
	{
		global::PartyStub.Log("PartyChatControlGetLocalUser");
		localUser = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlSetAudioInput(PARTY_CHAT_CONTROL_HANDLE chatControl, PARTY_AUDIO_DEVICE_SELECTION_TYPE audioDeviceSelectionType, byte[] audioDeviceSelectionContext, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyChatControlSetAudioInput");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlGetAudioInput(PARTY_CHAT_CONTROL_HANDLE chatControl, out PARTY_AUDIO_DEVICE_SELECTION_TYPE audioDeviceSelectionType, out UTF8StringPtr audioDeviceSelectionContext, out UTF8StringPtr deviceId)
	{
		global::PartyStub.Log("PartyChatControlGetAudioInput");
		audioDeviceSelectionType = default;
		audioDeviceSelectionContext = default;
		deviceId = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyChatControlSynthesizeTextToSpeech(PARTY_CHAT_CONTROL_HANDLE chatControl, PARTY_SYNTHESIZE_TEXT_TO_SPEECH_TYPE type, byte[] textToSynthesize, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyChatControlSynthesizeTextToSpeech");
		return PartyError.UnsupportedPartyOption;
	}


	internal unsafe static uint PartyDeviceGetSharedProperty(PARTY_DEVICE_HANDLE device, byte[] key, out PARTY_DATA_BUFFER* value)
	{
		global::PartyStub.Log("PartyDeviceGetSharedProperty");
		value = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyDeviceGetChatControls(PARTY_DEVICE_HANDLE device, out uint chatControlCount, out IntPtr chatControls)
	{
		global::PartyStub.Log("PartyDeviceGetChatControls");
		chatControlCount = default;
		chatControls = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyDeviceCreateChatControl(PARTY_DEVICE_HANDLE device, PARTY_LOCAL_USER_HANDLE localUser, byte[] languageCode, IntPtr asyncIdentifier, out PARTY_CHAT_CONTROL_HANDLE chatControl)
	{
		global::PartyStub.Log("PartyDeviceCreateChatControl");
		chatControl = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyDeviceIsLocal(PARTY_DEVICE_HANDLE device, out byte isLocal)
	{
		global::PartyStub.Log("PartyDeviceIsLocal");
		isLocal = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyDeviceSetCustomContext(PARTY_DEVICE_HANDLE device, IntPtr customContext)
	{
		global::PartyStub.Log("PartyDeviceSetCustomContext");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyDeviceSetSharedProperties(PARTY_DEVICE_HANDLE device, uint propertyCount, [In] UTF8StringPtr[] keys, [In] PARTY_DATA_BUFFER[] values)
	{
		global::PartyStub.Log("PartyDeviceSetSharedProperties");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyDeviceGetSharedPropertyKeys(PARTY_DEVICE_HANDLE device, out uint propertyCount, out UTF8StringPtr[] keys)
	{
		keys = default;
		global::PartyStub.Log("PartyDeviceGetSharedPropertyKeys");
		propertyCount = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyDeviceGetCustomContext(PARTY_DEVICE_HANDLE device, out IntPtr customContext)
	{
		global::PartyStub.Log("PartyDeviceGetCustomContext");
		customContext = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyDeviceDestroyChatControl(PARTY_DEVICE_HANDLE device, PARTY_CHAT_CONTROL_HANDLE chatControl, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyDeviceDestroyChatControl");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyEndpointGetUniqueIdentifier(PARTY_ENDPOINT_HANDLE endpoint, out ushort uniqueIdentifier)
	{
		global::PartyStub.Log("PartyEndpointGetUniqueIdentifier");
		uniqueIdentifier = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyEndpointSetCustomContext(PARTY_ENDPOINT_HANDLE endpoint, IntPtr customContext)
	{
		global::PartyStub.Log("PartyEndpointSetCustomContext");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyEndpointCancelMessages(PARTY_ENDPOINT_HANDLE endpoint, uint targetEndpointCount, IntPtr targetEndpoints, PARTY_CANCEL_MESSAGES_FILTER_EXPRESSION filterExpression, uint messageIdentityFilterMask, uint filteredMessageIdentitiesToMatch, out uint canceledMessagesCount)
	{
		global::PartyStub.Log("PartyEndpointCancelMessages");
		canceledMessagesCount = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyEndpointGetDevice(PARTY_ENDPOINT_HANDLE endpoint, out PARTY_DEVICE_HANDLE device)
	{
		global::PartyStub.Log("PartyEndpointGetDevice");
		device = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyEndpointIsLocal(PARTY_ENDPOINT_HANDLE endpoint, out byte isLocal)
	{
		global::PartyStub.Log("PartyEndpointIsLocal");
		isLocal = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal unsafe static uint PartyEndpointSendMessage(PARTY_ENDPOINT_HANDLE endpoint, uint targetEndpointCount, IntPtr targetEndpoints, PARTY_SEND_MESSAGE_OPTIONS options, PARTY_SEND_MESSAGE_QUEUING_CONFIGURATION* queuingConfiguration, uint dataBufferCount, PARTY_DATA_BUFFER* dataBuffers, IntPtr messageIdentifier)
	{
		global::PartyStub.Log("PartyEndpointSendMessage");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyEndpointGetCustomContext(PARTY_ENDPOINT_HANDLE endpoint, out IntPtr customContext)
	{
		global::PartyStub.Log("PartyEndpointGetCustomContext");
		customContext = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal unsafe static uint PartyEndpointGetSharedPropertyKeys(PARTY_ENDPOINT_HANDLE endpoint, out uint propertyCount, out UTF8StringPtr* keys)
	{
		global::PartyStub.Log("PartyEndpointGetSharedPropertyKeys");
		propertyCount = default;
		keys = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyEndpointGetEntityId(PARTY_ENDPOINT_HANDLE endpoint, out UTF8StringPtr entityId)
	{
		global::PartyStub.Log("PartyEndpointGetEntityId");
		entityId = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyEndpointGetEndpointStatistics(PARTY_ENDPOINT_HANDLE endpoint, uint targetEndpointCount, IntPtr targetEndpoints, uint statisticCount, PARTY_ENDPOINT_STATISTIC[] statisticTypes, ulong[] statisticValues)
	{
		global::PartyStub.Log("PartyEndpointGetEndpointStatistics");
		return PartyError.UnsupportedPartyOption;
	}


	internal unsafe static uint PartyEndpointGetSharedProperty(PARTY_ENDPOINT_HANDLE endpoint, byte[] key, out PARTY_DATA_BUFFER* value)
	{
		global::PartyStub.Log("PartyEndpointGetSharedProperty");
		value = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyEndpointGetNetwork(PARTY_ENDPOINT_HANDLE endpoint, out PARTY_NETWORK_HANDLE network)
	{
		global::PartyStub.Log("PartyEndpointGetNetwork");
		network = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyEndpointFlushMessages(PARTY_ENDPOINT_HANDLE endpoint, uint targetEndpointCount, IntPtr targetEndpoints)
	{
		global::PartyStub.Log("PartyEndpointFlushMessages");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyEndpointGetLocalUser(PARTY_ENDPOINT_HANDLE endpoint, out PARTY_LOCAL_USER_HANDLE localUser)
	{
		global::PartyStub.Log("PartyEndpointGetLocalUser");
		localUser = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyEndpointSetSharedProperties(PARTY_ENDPOINT_HANDLE endpoint, uint propertyCount, [In] UTF8StringPtr[] keys, [In] PARTY_DATA_BUFFER[] values)
	{
		global::PartyStub.Log("PartyEndpointSetSharedProperties");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkSetSharedProperties(PARTY_NETWORK_HANDLE network, uint propertyCount, [In] UTF8StringPtr[] keys, [In] PARTY_DATA_BUFFER[] values)
	{
		global::PartyStub.Log("PartyNetworkSetSharedProperties");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkLeaveNetwork(PARTY_NETWORK_HANDLE network, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyNetworkLeaveNetwork");
		return PartyError.UnsupportedPartyOption;
	}


	internal unsafe static uint PartyNetworkCreateInvitation(PARTY_NETWORK_HANDLE network, PARTY_LOCAL_USER_HANDLE localUser, PARTY_INVITATION_CONFIGURATION* invitationConfiguration, IntPtr asyncIdentifier, out PARTY_INVITATION_HANDLE invitation)
	{
		global::PartyStub.Log("PartyNetworkCreateInvitation");
		invitation = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkGetNetworkConfiguration(PARTY_NETWORK_HANDLE network, out IntPtr networkConfiguration)
	{
		global::PartyStub.Log("PartyNetworkGetNetworkConfiguration");
		networkConfiguration = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal unsafe static uint PartySerializeNetworkDescriptor(PARTY_NETWORK_DESCRIPTOR* networkDescriptor, IntPtr serializedNetworkDescriptorString)
	{
		global::PartyStub.Log("PartySerializeNetworkDescriptor");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyDeserializeNetworkDescriptor(byte[] serializedNetworkDescriptorString, out PARTY_NETWORK_DESCRIPTOR networkDescriptor)
	{
		global::PartyStub.Log("PartyDeserializeNetworkDescriptor");
		networkDescriptor = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkDestroyEndpoint(PARTY_NETWORK_HANDLE network, PARTY_ENDPOINT_HANDLE localEndpoint, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyNetworkDestroyEndpoint");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkDisconnectChatControl(PARTY_NETWORK_HANDLE network, PARTY_CHAT_CONTROL_HANDLE chatControl, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyNetworkDisconnectChatControl");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkGetCustomContext(PARTY_NETWORK_HANDLE network, out IntPtr customContext)
	{
		global::PartyStub.Log("PartyNetworkGetCustomContext");
		customContext = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkGetDevices(PARTY_NETWORK_HANDLE network, out uint deviceCount, out IntPtr devices)
	{
		global::PartyStub.Log("PartyNetworkGetDevices");
		deviceCount = default;
		devices = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkSetCustomContext(PARTY_NETWORK_HANDLE network, IntPtr customContext)
	{
		global::PartyStub.Log("PartyNetworkSetCustomContext");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkKickUser(PARTY_NETWORK_HANDLE network, byte[] targetEntityId, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyNetworkKickUser");
		return PartyError.UnsupportedPartyOption;
	}


	internal unsafe static uint PartyNetworkGetSharedPropertyKeys(PARTY_NETWORK_HANDLE network, out uint propertyCount, out UTF8StringPtr* keys)
	{
		global::PartyStub.Log("PartyNetworkGetSharedPropertyKeys");
		propertyCount = default;
		keys = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkConnectChatControl(PARTY_NETWORK_HANDLE network, PARTY_CHAT_CONTROL_HANDLE chatControl, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyNetworkConnectChatControl");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkRevokeInvitation(PARTY_NETWORK_HANDLE network, PARTY_LOCAL_USER_HANDLE localUser, PARTY_INVITATION_HANDLE invitation, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyNetworkRevokeInvitation");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkGetChatControls(PARTY_NETWORK_HANDLE network, out uint chatControlCount, out IntPtr chatControls)
	{
		global::PartyStub.Log("PartyNetworkGetChatControls");
		chatControlCount = default;
		chatControls = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkFindEndpointByUniqueIdentifier(PARTY_NETWORK_HANDLE network, ushort uniqueIdentifier, out PARTY_ENDPOINT_HANDLE endpoint)
	{
		global::PartyStub.Log("PartyNetworkFindEndpointByUniqueIdentifier");
		endpoint = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkGetLocalUsers(PARTY_NETWORK_HANDLE network, out uint userCount, out IntPtr users)
	{
		global::PartyStub.Log("PartyNetworkGetLocalUsers");
		userCount = default;
		users = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkCreateEndpoint(PARTY_NETWORK_HANDLE network, PARTY_LOCAL_USER_HANDLE localUser, uint sharedPropertyCount, IntPtr keys, IntPtr values, IntPtr asyncIdentifier, out PARTY_ENDPOINT_HANDLE endpoint)
	{
		global::PartyStub.Log("PartyNetworkCreateEndpoint");
		endpoint = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkGetInvitations(PARTY_NETWORK_HANDLE network, out uint invitationCount, out IntPtr invitations)
	{
		global::PartyStub.Log("PartyNetworkGetInvitations");
		invitationCount = default;
		invitations = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkGetEndpoints(PARTY_NETWORK_HANDLE network, out uint endpointCount, out IntPtr endpoints)
	{
		global::PartyStub.Log("PartyNetworkGetEndpoints");
		endpointCount = default;
		endpoints = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal unsafe static uint PartyNetworkGetSharedProperty(PARTY_NETWORK_HANDLE network, byte[] key, out PARTY_DATA_BUFFER* value)
	{
		global::PartyStub.Log("PartyNetworkGetSharedProperty");
		value = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkKickDevice(PARTY_NETWORK_HANDLE network, PARTY_DEVICE_HANDLE targetDevice, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyNetworkKickDevice");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkGetNetworkStatistics(PARTY_NETWORK_HANDLE network, uint statisticCount, PARTY_NETWORK_STATISTIC[] statisticTypes, ulong[] statisticValues)
	{
		global::PartyStub.Log("PartyNetworkGetNetworkStatistics");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkGetNetworkDescriptor(PARTY_NETWORK_HANDLE network, out PARTY_NETWORK_DESCRIPTOR networkDescriptor)
	{
		global::PartyStub.Log("PartyNetworkGetNetworkDescriptor");
		networkDescriptor = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkRemoveLocalUser(PARTY_NETWORK_HANDLE network, PARTY_LOCAL_USER_HANDLE localUser, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyNetworkRemoveLocalUser");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkAuthenticateLocalUser(PARTY_NETWORK_HANDLE network, PARTY_LOCAL_USER_HANDLE localUser, byte[] invitationIdentifier, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyNetworkAuthenticateLocalUser");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyNetworkGetDeviceConnectionType(PARTY_NETWORK_HANDLE network, PARTY_DEVICE_HANDLE targetDevice, out PARTY_DEVICE_CONNECTION_TYPE deviceConnectionType)
	{
		global::PartyStub.Log("PartyNetworkGetDeviceConnectionType");
		deviceConnectionType = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyInitialize(byte[] titleId, out PARTY_HANDLE handle)
	{
		global::PartyStub.Log("PartyInitialize");
		handle = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyCleanup(PARTY_HANDLE handle)
	{
		global::PartyStub.Log("PartyCleanup");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyCreateLocalUser(PARTY_HANDLE handle, byte[] entityId, byte[] titlePlayerEntityToken, out PARTY_LOCAL_USER_HANDLE localUser)
	{
		global::PartyStub.Log("PartyCreateLocalUser");
		localUser = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal unsafe static uint PartyCreateNewNetwork(PARTY_HANDLE handle, PARTY_LOCAL_USER_HANDLE localUser, PARTY_NETWORK_CONFIGURATION* networkConfiguration, uint regionCount, IntPtr regions, PARTY_INVITATION_CONFIGURATION* initialInvitationConfiguration, IntPtr asyncIdentifier, out PARTY_NETWORK_DESCRIPTOR networkDescriptor, IntPtr appliedInitialInvitationIdentifier)
	{
		global::PartyStub.Log("PartyCreateNewNetwork");
		networkDescriptor = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyGetNetworks(PARTY_HANDLE handle, out uint networkCount, out IntPtr networks)
	{
		global::PartyStub.Log("PartyGetNetworks");
		networkCount = default;
		networks = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyInvitationGetCreatorEntityId(PARTY_INVITATION_HANDLE invitation, out UTF8StringPtr entityId)
	{
		global::PartyStub.Log("PartyInvitationGetCreatorEntityId");
		entityId = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartySynchronizeMessagesBetweenEndpoints(PARTY_HANDLE handle, uint endpointCount, [In] PARTY_ENDPOINT_HANDLE[] endpoints, PARTY_SYNCHRONIZE_MESSAGES_BETWEEN_ENDPOINTS_OPTIONS options, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartySynchronizeMessagesBetweenEndpoints");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyInvitationSetCustomContext(PARTY_INVITATION_HANDLE invitation, IntPtr customContext)
	{
		global::PartyStub.Log("PartyInvitationSetCustomContext");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyGetChatControls(PARTY_HANDLE handle, out uint chatControlCount, out IntPtr chatControls)
	{
		global::PartyStub.Log("PartyGetChatControls");
		chatControlCount = default;
		chatControls = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyInvitationGetInvitationConfiguration(PARTY_INVITATION_HANDLE invitation, out IntPtr configuration)
	{
		global::PartyStub.Log("PartyInvitationGetInvitationConfiguration");
		configuration = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyInvitationGetCustomContext(PARTY_INVITATION_HANDLE invitation, out IntPtr customContext)
	{
		global::PartyStub.Log("PartyInvitationGetCustomContext");
		customContext = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyFinishProcessingStateChanges(PARTY_HANDLE handle, uint stateChangeCount, IntPtr stateChanges)
	{
		global::PartyStub.Log("PartyFinishProcessingStateChanges");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartySetOption(IntPtr Object, PARTY_OPTION option, IntPtr value)
	{
		global::PartyStub.Log("PartySetOption");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyLocalUserGetEntityId(PARTY_LOCAL_USER_HANDLE localUser, out UTF8StringPtr entityId)
	{
		global::PartyStub.Log("PartyLocalUserGetEntityId");
		entityId = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal unsafe static uint PartyConnectToNetwork(PARTY_HANDLE handle, PARTY_NETWORK_DESCRIPTOR* networkDescriptor, IntPtr asyncIdentifier, out PARTY_NETWORK_HANDLE network)
	{
		global::PartyStub.Log("PartyConnectToNetwork");
		network = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyGetRegions(PARTY_HANDLE handle, out uint regionListCount, out IntPtr regionList)
	{
		global::PartyStub.Log("PartyGetRegions");
		regionListCount = default;
		regionList = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyLocalUserUpdateEntityToken(PARTY_LOCAL_USER_HANDLE localUser, byte[] titlePlayerEntityToken)
	{
		global::PartyStub.Log("PartyLocalUserUpdateEntityToken");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyDestroyLocalUser(PARTY_HANDLE handle, PARTY_LOCAL_USER_HANDLE localUser, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyDestroyLocalUser");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartySetThreadAffinityMask(PARTY_THREAD_ID threadId, ulong threadAffinityMask)
	{
		global::PartyStub.Log("PartySetThreadAffinityMask");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartySetWorkMode(PARTY_THREAD_ID threadId, PARTY_WORK_MODE workMode)
	{
		global::PartyStub.Log("PartySetWorkMode");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyDoWork(PARTY_HANDLE handle, PARTY_THREAD_ID threadId)
	{
		global::PartyStub.Log("PartyDoWork");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyGetOption(IntPtr Object, PARTY_OPTION option, IntPtr value)
	{
		global::PartyStub.Log("PartyGetOption");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyLocalUserGetCustomContext(PARTY_LOCAL_USER_HANDLE localUser, out IntPtr customContext)
	{
		global::PartyStub.Log("PartyLocalUserGetCustomContext");
		customContext = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyGetErrorMessage(uint error, out UTF8StringPtr errorMessage)
	{
		global::PartyStub.Log("PartyGetErrorMessage");
		errorMessage = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyGetThreadAffinityMask(PARTY_THREAD_ID threadId, out ulong threadAffinityMask)
	{
		global::PartyStub.Log("PartyGetThreadAffinityMask");
		threadAffinityMask = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyGetWorkMode(PARTY_THREAD_ID threadId, out PARTY_WORK_MODE workMode)
	{
		global::PartyStub.Log("PartyGetWorkMode");
		workMode = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyStartProcessingStateChanges(PARTY_HANDLE handle, out uint stateChangeCount, out IntPtr stateChanges)
	{
		global::PartyStub.Log("PartyStartProcessingStateChanges");
		stateChangeCount = default;
		stateChanges = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyGetLocalDevice(PARTY_HANDLE handle, out PARTY_DEVICE_HANDLE localDevice)
	{
		global::PartyStub.Log("PartyGetLocalDevice");
		localDevice = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyLocalUserSetCustomContext(PARTY_LOCAL_USER_HANDLE localUser, IntPtr customContext)
	{
		global::PartyStub.Log("PartyLocalUserSetCustomContext");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyGetLocalUsers(PARTY_HANDLE handle, out uint userCount, out IntPtr users)
	{
		global::PartyStub.Log("PartyGetLocalUsers");
		userCount = default;
		users = default;
		return PartyError.UnsupportedPartyOption;
	}

}
}
