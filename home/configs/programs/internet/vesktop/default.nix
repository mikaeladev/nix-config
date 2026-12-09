{ lib, ... }:

let
  inherit (lib) mergeAttrsList;

  mkEnabledPlugin = name: { ${name}.enabled = true; };
in

{
  programs.vesktop = {
    enable = true;

    mutableSettings = false;

    settings = {
      discordBranch = "stable";

      # behaviour
      arRPC = true;
      checkUpdates = false;
      disableSmoothScroll = false;
      openLinksWithElectron = false;
      webRTCIPHandlingPolicy = "default";

      # hardware acceleration
      hardwareAcceleration = true;
      hardwareVideoAcceleration = true;
      hardwareVideoEncoding = true;

      # splash screen
      enableSplashScreen = true;
      splashTheming = true;
      splashBackground = "rgb(26, 24, 37)";
      splashColor = "rgb(192, 189, 219)";
      splashPixelated = false;

      # window
      disableMinSize = true;
      autoStartMinimized = false;
      enableRoundedCorners = true;
      enableShadow = true;
      enableMenu = false;
      staticTitle = false;
      customTitleBar = false;
      nativeTitleBar = true;
      transparencyOption = "none";

      # taskbar
      appBadge = true;
      enableTaskbarFlashing = false;

      # system tray
      tray = true;
      minimizeToTray = true;
      clickTrayToShowHide = true;

      # spell check
      spellCheckLanguages = [
        "en-GB"
        "en"
      ];
    };

    vencord = {
      themes.system24 = ./theme.css;

      mutableSettings = true;

      settings = {
        # updates
        autoUpdate = false;
        autoUpdateNotification = false;
        notifyAboutUpdates = false;

        # window
        winCtrlQ = true;
        disableMinSize = true;
        enableReactDevtools = true;

        # theme
        useQuickCss = false;
        enabledThemes = [ "system24.css" ];

        notifications = {
          timeout = 5000;
          useNative = "always";
          position = "bottom-right";
          logLimit = 50;
        };

        cloud = {
          authenticated = false;
          settingsSync = false;
        };

        plugins = {
          AnonymiseFileNames = {
            enabled = true;
            anonymiseByDefault = true;
          };
          CallTimer = {
            enabled = true;
            format = "stopwatch";
          };
          ConsoleJanitor = {
            enabled = true;
            disableLoggers = true;
            disableSpotifyLogger = true;
          };
          FakeNitro = {
            enabled = true;
            enableEmojiBypass = true;
            enableStickerBypass = true;
            enableStreamQualityBypass = true;
            transformEmojis = true;
            transformStickers = true;
          };
          FixSpotifyEmbeds = {
            enabled = true;
            volume = 10;
          };
          MemberCount = {
            enabled = true;
            tooltip = true;
            memberList = true;
            voiceActivity = true;
          };
          MessageLogger = {
            enabled = true;
            ignoreBots = false;
            ignoreSelf = false;
            logEdits = true;
            logDeletes = true;
            inlineEdits = true;
            collapseDeleted = true;
            deleteStyle = "overlay";
          };
          NewGuildSettings = {
            enabled = true;
            showAllChannels = true;
          };
          NoTrack = {
            enabled = true;
            disableAnalytics = true;
          };
          PlatformIndicators = {
            enabled = true;
            badges = true;
            list = true;
            messages = false;
            colorMobileIndicator = true;
          };
          RelationshipNotifier = {
            enabled = true;
            groups = true;
            servers = true;
            friends = true;
            notices = true;
            offlineRemovals = true;
            friendRequestCancels = true;
          };
          RoleColorEverywhere = {
            enabled = true;
            chatMentions = true;
            memberList = true;
            pollResults = true;
            reactorsList = true;
            voiceUsers = true;
            colorChatMessages = false;
          };
          Settings = {
            enabled = true;
            settingsLocation = "aboveActivity";
          };
          ShowHiddenChannels = {
            enabled = true;
            showMode = 1;
            hideUnreads = true;
            defaultAllowedUsersAndRolesDropdownState = true;
          };
          ShowHiddenThings = {
            enabled = true;
            showTimeouts = true;
            showInvitesPaused = true;
            showModView = true;
          };
          SilentTyping = {
            enabled = true;
            showIcon = true;
            isEnabled = false;
            contextMenu = true;
          };
          SortFriendRequests = {
            enabled = true;
            showDates = true;
          };
          Translate = {
            enabled = true;
            autoTranslate = false;
            showChatBarButton = true;
            recievedInput = "auto";
            receivedOutput = "en";
            service = "google";
          };
          TypingIndicator = {
            enabled = true;
            indicatorMode = 3;
          };
          TypingTweaks = {
            enabled = true;
            showRoleColors = true;
            showAvatars = true;
          };
          UserMessagesPronouns = {
            enabled = true;
            pronounSource = 1;
            pronounsFormat = "LOWERCASE";
            showInMessages = true;
            showInProfile = true;
            showSelf = true;
          };
          UserVoiceShow = {
            enabled = true;
            showInUserProfileModal = true;
            showVoiceChannelSectionHeader = true;
            showInMemberList = true;
            showInMessages = true;
          };
          ViewIcons = {
            enabled = true;
            format = "webp";
            imgSize = "1024";
          };
          ViewRaw = {
            enabled = true;
            clickMethod = "Left";
          };
          VolumeBooster = {
            enabled = true;
            multiplier = 2;
          };
        }
        // (mergeAttrsList (
          map mkEnabledPlugin [
            "AlwaysAnimate"
            "AutomodContext"
            "BadgeAPI"
            "BetterGifAltText"
            "BetterRoleContext"
            "BetterRoleDot"
            "BiggerStreamPreview"
            "ChatInputButtonAPI"
            "CommandsAPI"
            "ContextMenuAPI"
            "CopyEmojiMarkdown"
            "CopyUserURLs"
            "CrashHandler"
            "Decor"
            "DisableCallIdle"
            "DynamicImageModalAPI"
            "ExpressionCloner"
            "F8Break"
            "FavoriteEmojiFirst"
            "FavoriteGifSearch"
            "FixInbox"
            "ForceOwnerCrown"
            "FriendInvites"
            "FriendsSince"
            "FullSearchContext"
            "KeepCurrentChannel"
            "MemberListDecoratorsAPI"
            "MessageAccessoriesAPI"
            "MessageDecorationsAPI"
            "MessageEventsAPI"
            "MessagePopoverAPI"
            "MessageUpdaterAPI"
            "MutualGroupDMs"
            "NSFWGateBypass"
            "NoDevtoolsWarning"
            "NoOnboardingDelay"
            "NoticesAPI"
            "PermissionsViewer"
            "PictureInPicture"
            "PreviewMessage"
            "QuickMention"
            "QuickReply"
            "ReverseImageSearch"
            "SendTimestamps"
            "ServerInfo"
            "ServerListAPI"
            "SettingsStoreAPI"
            "ShikiCodeblocks"
            "ShowTimeoutDuration"
            "StartupTimings"
            "SupportHelper"
            "ThemeAttributes"
            "TimeBarAllActivities"
            "UserSettingsAPI"
            "ValidReply"
            "ValidUser"
            "VoiceDownload"
            "VoiceMessages"
            "WebContextMenus"
            "WebKeybinds"
            "WebScreenShareFixes"
            "YoutubeAdblock"
            "petpet"
          ]
        ));
      };
    };
  };
}
