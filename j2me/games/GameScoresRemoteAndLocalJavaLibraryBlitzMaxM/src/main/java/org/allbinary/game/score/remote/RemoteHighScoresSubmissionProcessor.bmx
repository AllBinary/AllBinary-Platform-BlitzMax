' Generated Code Do Not Modify
' package org.allbinary.game.score.remote
' juses RemoteHighScoresSubmissionProcessorInterface LogUtil CommonStrings NoCrypt GameInfoData ABHashtable HashtableUtil RemoteHighScoresData DisplayInfoSingleton BooleanFactory GameConfigurationCentral JLong XmlRpcAbeClient XmlRpcRemoteHighScoresClient Exception RemoteHighScores AbeClientInformationInterface HighScore

Type RemoteHighScoresSubmissionProcessor Extends JObject Implements RemoteHighScoresSubmissionProcessorInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field noCrypt_RemoteHighScoresSubmissionProcessor_t:NoCrypt

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RemoteHighScoresSubmissionProcessor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.noCrypt_RemoteHighScoresSubmissionProcessor_t = New NoCrypt.jinit_NoCrypt()
    End Method
    

    Method jinit_RemoteHighScoresSubmissionProcessor:RemoteHighScoresSubmissionProcessor()
        Self.jfields_RemoteHighScoresSubmissionProcessor()
        Return Self
    End Method
    

    Method process(remoteHighScores_l:RemoteHighScores, abeClientInformation:AbeClientInformationInterface, highScore_l:HighScore)
        Try
            Self.logUtil_t.putF("Begin Remote HighScores Submission", Self, Self.commonStrings_t.PROCESS)
            Local gameInfoData_l:GameInfoData = GameInfoData_S.getInstance()
            Local hashtable:ABHashtable = abeClientInformation.toHashtable()
            HashtableUtil_S.getInstance().putAll(highScore_l.getGameInfo().toHashtable(), hashtable)
            hashtable.put(RemoteHighScoresData_S.getInstance().CUSTOMER_USER_NAME, "None")
            hashtable.put(RemoteHighScoresData_S.getInstance().DISPLAY_NAME, highScore_l.getName())
            hashtable.put(gameInfoData_l.SOFTWARE_INFORMATION, remoteHighScores_l.getSoftwareInformation().toString())
            hashtable.put(remoteHighScores_l.ASCENDING_u9, remoteHighScores_l.getAscending().toString())
            Local displayInfoSingleton_l:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
            hashtable.put(displayInfoSingleton_l.ORIENTATION, BooleanFactory_S.getInstance().toStringb(displayInfoSingleton_l.isPortrait()))
            hashtable.put(RemoteHighScoresData_S.getInstance().GAME_CONFIGURATION, GameConfigurationCentral_S.getInstance().toString())
            hashtable.put(RemoteHighScoresData_S.getInstance().SCORE, JLong_S.toString(highScore_l.getScore()))
            If XmlRpcAbeClient_S.jc().isOnline Then
                Local resultHashtable:ABHashtable = ABHashtable(New XmlRpcRemoteHighScoresClient.jinit_XmlRpcRemoteHighScoresClient(abeClientInformation, "highscoresubmissionservicessl.php", "HighScoreSubmissionService.process").get(hashtable, Self.noCrypt_RemoteHighScoresSubmissionProcessor_t))
                remoteHighScores_l.update(resultHashtable)
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.PROCESS, e)
        End Try
    End Method
End Type

Type RemoteHighScoresSubmissionProcessor_S
    Global jinst:RemoteHighScoresSubmissionProcessor_S

    Function jc:RemoteHighScoresSubmissionProcessor_S()
        If jinst = Null Then
            jinst = New RemoteHighScoresSubmissionProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

