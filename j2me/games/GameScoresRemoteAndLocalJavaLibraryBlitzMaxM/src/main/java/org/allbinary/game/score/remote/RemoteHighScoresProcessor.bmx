' Generated Code Do Not Modify
' package org.allbinary.game.score.remote
' juses RemoteHighScoresProcessorInterface LogUtil CommonStrings NoCrypt GameInfoData ABHashtable HashtableUtil DisplayInfoSingleton BooleanFactory RemoteHighScoresData GameConfigurationCentral XmlRpcAbeClient XmlRpcRemoteHighScoresClient RemoteHighScores AbeClientInformationInterface GameInfo Exception

Type RemoteHighScoresProcessor Extends JObject Implements RemoteHighScoresProcessorInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field noCrypt_RemoteHighScoresProcessor_t:NoCrypt

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RemoteHighScoresProcessor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.noCrypt_RemoteHighScoresProcessor_t = New NoCrypt.jinit_NoCrypt()
    End Method
    

    Method jinit_RemoteHighScoresProcessor:RemoteHighScoresProcessor()
        Self.jfields_RemoteHighScoresProcessor()
        Return Self
    End Method
    

    Method process(remoteHighScores_l:RemoteHighScores, abeClientInformation:AbeClientInformationInterface, gameInfo_l:GameInfo)
        Self.logUtil_t.putF("Begin Remote HighScores Retrieval", Self, Self.commonStrings_t.PROCESS)
        Local gameInfoData_l:GameInfoData = GameInfoData_S.getInstance()
        Local hashtable:ABHashtable = abeClientInformation.toHashtable()
        HashtableUtil_S.getInstance().putAll(gameInfo_l.toHashtable(), hashtable)
        hashtable.put(gameInfoData_l.SOFTWARE_INFORMATION, remoteHighScores_l.getSoftwareInformation().toString())
        hashtable.put(remoteHighScores_l.ASCENDING_u9, remoteHighScores_l.getAscending().toString())
        Local displayInfoSingleton_l:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        hashtable.put(displayInfoSingleton_l.ORIENTATION, BooleanFactory_S.getInstance().toStringb(displayInfoSingleton_l.isPortrait()))
        hashtable.put(RemoteHighScoresData_S.getInstance().GAME_CONFIGURATION, GameConfigurationCentral_S.getInstance().toString())
        If XmlRpcAbeClient_S.jc().isOnline Then
            Local resultHashtable:ABHashtable = ABHashtable(New XmlRpcRemoteHighScoresClient.jinit_XmlRpcRemoteHighScoresClient(abeClientInformation, "highscoresservicessl.php", "HighScoresService.process").get(hashtable, Self.noCrypt_RemoteHighScoresProcessor_t))
            remoteHighScores_l.update(resultHashtable)
        End If
    End Method
End Type

Type RemoteHighScoresProcessor_S
    Global jinst:RemoteHighScoresProcessor_S

    Function jc:RemoteHighScoresProcessor_S()
        If jinst = Null Then
            jinst = New RemoteHighScoresProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

