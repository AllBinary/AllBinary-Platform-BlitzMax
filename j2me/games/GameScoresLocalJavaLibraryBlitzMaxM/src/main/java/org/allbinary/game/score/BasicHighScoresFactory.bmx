' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses HighScoresBase LogUtil AbeClientInformationInterface SoftwareInformation HighScores GameInfo HighScoresResultsListener RecordStoreHighScores ScoreComparator Exception HighScoresHelper2 HighScoresHelperBaseInterface

Type BasicHighScoresFactory Extends HighScoresBase
    Field logUtil_t:LogUtil
    Field abeClientInformation_BasicHighScoresFactory:AbeClientInformationInterface
    Field highScoresArray_BasicHighScoresFactory:HighScores[]
    Field TOP_BasicHighScoresFactory:String
    Field SCORES_BasicHighScoresFactory:String
    Field PERSONAL_HIGH_SCORES_BasicHighScoresFactory:String
    Field FETCH_BasicHighScoresFactory:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicHighScoresFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.highScoresArray_BasicHighScoresFactory = New HighScores[1]
        Self.TOP_BasicHighScoresFactory = "Top"
        Self.SCORES_BasicHighScoresFactory = "Scores"
        Self.PERSONAL_HIGH_SCORES_BasicHighScoresFactory = "Personal Top Scores"
        Self.FETCH_BasicHighScoresFactory = "fetchHighScores"
    End Method
    

    Method jinit_BasicHighScoresFactory:BasicHighScoresFactory(abeClientInformation:AbeClientInformationInterface, softwareInformation_l:SoftwareInformation)
        Self.jinit_HighScoresBase()
        Self.jfields_BasicHighScoresFactory()
        Self.abeClientInformation_BasicHighScoresFactory = abeClientInformation
        Return Self
    End Method
    

    Method fetchHighScores(gameInfo_l:GameInfo, highScoresResultsListener_l:HighScoresResultsListener)
        Self.logUtil_t.putF("Getting Local HighScores", Self, Self.FETCH_BasicHighScoresFactory)
        Self.fetchHighScoresPreload(gameInfo_l, highScoresResultsListener_l, True)
    End Method
    

    Method fetchHighScoresPreload(gameInfo_l:GameInfo, highScoresResultsListener_l:HighScoresResultsListener, preload:Int)
        Try
            Self.highScoresArray_BasicHighScoresFactory[0] = RecordStoreHighScores_S.getInstance(Self.abeClientInformation_BasicHighScoresFactory, gameInfo_l, Self.TOP_BasicHighScoresFactory, Self.PERSONAL_HIGH_SCORES_BasicHighScoresFactory, Self.SCORES_BasicHighScoresFactory, New ScoreComparator.jinit_ScoreComparator(True))
            highScoresResultsListener_l.setHighScoresArray(Self.highScoresArray_BasicHighScoresFactory)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.FETCH_BasicHighScoresFactory, e)
        End Try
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

