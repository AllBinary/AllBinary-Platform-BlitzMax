' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses HighScoresBase LogUtil AbeClientInformationInterface SoftwareInformation HighScores GameInfo HighScoresResultsListener SecondaryThreadPool ARunnable RecordStoreHighScores ScoreComparator GameType GameTypeFactory BasicHighScoresGameInfoFactory RemoteHighScores BooleanFactory LastFetchHighScoresFactory Exception HighScoresHelper2 HighScoresHelperBaseInterface

Type BasicHighScoresFactory Extends HighScoresBase
    Field logUtil_t:LogUtil
    Field abeClientInformation_BasicHighScoresFactory:AbeClientInformationInterface
    Field softwareInformation_BasicHighScoresFactory_t:SoftwareInformation
    Field highScoresArray_BasicHighScoresFactory:HighScores[]
    Field TOP_BasicHighScoresFactory:String
    Field SCORES_BasicHighScoresFactory:String
    Field PERSONAL_HIGH_SCORES_BasicHighScoresFactory:String
    Field WORLD_TOP_SCORES_BasicHighScoresFactory:String
    Field FETCH_BasicHighScoresFactory:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicHighScoresFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.highScoresArray_BasicHighScoresFactory = New HighScores[2]
        Self.TOP_BasicHighScoresFactory = "Top"
        Self.SCORES_BasicHighScoresFactory = "Scores"
        Self.PERSONAL_HIGH_SCORES_BasicHighScoresFactory = "Personal Top Scores"
        Self.WORLD_TOP_SCORES_BasicHighScoresFactory = "World Top Scores"
        Self.FETCH_BasicHighScoresFactory = "fetchHighScores"
    End Method
    

    Method jinit_BasicHighScoresFactory:BasicHighScoresFactory(abeClientInformation:AbeClientInformationInterface, softwareInformation_l:SoftwareInformation)
        Self.jinit_HighScoresBase()
        Self.jfields_BasicHighScoresFactory()
        Self.abeClientInformation_BasicHighScoresFactory = abeClientInformation
        Self.softwareInformation_BasicHighScoresFactory_t = softwareInformation_l
        Return Self
    End Method
    

    Method fetchHighScores(gameInfo_l:GameInfo, highScoresResultsListener_l:HighScoresResultsListener)
        Self.logUtil_t.putF("Getting Remote/Local HighScores", Self, Self.FETCH_BasicHighScoresFactory)
        Self.fetchHighScoresPreload(gameInfo_l, highScoresResultsListener_l, True)
    End Method
    

    Method fetchHighScoresPreload(gameInfo_l:GameInfo, highScoresResultsListener_l:HighScoresResultsListener, preload:Int)
        SecondaryThreadPool_S.getInstance().runTask(New BasicHighScoresFactory_j1.jinit_BasicHighScoresFactory_j1(Self, gameInfo_l, preload, highScoresResultsListener_l))
    End Method
    

    Method createHighScoresHelper:HighScoresHelperBaseInterface()
        Return New HighScoresHelper2.jinit_HighScoresHelper2()
    End Method
End Type

Type BasicHighScoresFactory_S
    Global jinst:BasicHighScoresFactory_S

    Function jc:BasicHighScoresFactory_S()
        If jinst = Null Then
            jinst = New BasicHighScoresFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function loaded:Int(index2:Int)
        If index2 >= 0 Then
            Return True
        End If
        Return False
    End Function
End Type

Type BasicHighScoresFactory_j1 Extends ARunnable
    Field jouter:BasicHighScoresFactory
    Field gameInfo_l:GameInfo
    Field preload:Int
    Field highScoresResultsListener_l:HighScoresResultsListener

    Method jinit_BasicHighScoresFactory_j1:BasicHighScoresFactory_j1(jouter:BasicHighScoresFactory, gameInfo_l:GameInfo, preload:Int, highScoresResultsListener_l:HighScoresResultsListener)
        Self.jouter = jouter
        Self.gameInfo_l = gameInfo_l
        Self.preload = preload
        Self.highScoresResultsListener_l = highScoresResultsListener_l
        Self.jinit_ARunnable()
        Return Self
    End Method


            Method run()
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                Try
                    logUtil_l.putF(Self.jouter.commonStrings_t.START, Self, Self.jouter.FETCH_BasicHighScoresFactory)
                    Self.jouter.highScoresArray_BasicHighScoresFactory[0] = RecordStoreHighScores_S.getInstance(Self.jouter.abeClientInformation_BasicHighScoresFactory, Self.gameInfo_l, Self.jouter.TOP_BasicHighScoresFactory, Self.jouter.PERSONAL_HIGH_SCORES_BasicHighScoresFactory, Self.jouter.SCORES_BasicHighScoresFactory, New ScoreComparator.jinit_ScoreComparator(True))
                    Local gameType_l:GameType = Self.gameInfo_l.getGameType()
                    Local gameTypeFactory_l:GameTypeFactory = GameTypeFactory_S.getInstance()
                    Local gameInfo2:GameInfo = Self.gameInfo_l
                    If (gameType_l = gameTypeFactory_l.SINGLE_PLAYER) Or (gameType_l = gameTypeFactory_l.BOT) Then
                        gameInfo2 = BasicHighScoresGameInfoFactory_S.getInstance().SINGLE_PLAYER_SERVER
                    ElseIf gameType_l = gameTypeFactory_l.MULTI_PLAYER Then
                        gameInfo2 = BasicHighScoresGameInfoFactory_S.getInstance().MULTI_PLAYER_SERVER
                    End If
                    Self.jouter.highScoresArray_BasicHighScoresFactory[1] = RemoteHighScores_S.getInstancePreload(Self.jouter.abeClientInformation_BasicHighScoresFactory, Self.jouter.softwareInformation_BasicHighScoresFactory_t, gameInfo2, Self.jouter.WORLD_TOP_SCORES_BasicHighScoresFactory, Self.jouter.SCORES_BasicHighScoresFactory, BooleanFactory_S.getInstance().FALSE_, Self.preload)
                    logUtil_l.putF(Self.jouter.commonStrings_t.END_, Self, Self.jouter.FETCH_BasicHighScoresFactory)
                    LastFetchHighScoresFactory_S.getInstance().highScoresArray = Self.jouter.highScoresArray_BasicHighScoresFactory
                    Self.highScoresResultsListener_l.setHighScoresArray(Self.jouter.highScoresArray_BasicHighScoresFactory)
                Catch e:Exception
                    logUtil_l.put(Self.jouter.commonStrings.EXCEPTION, Self, Self.jouter.FETCH_BasicHighScoresFactory, e)
                End Try
            End Method
End Type

