' Generated Code Do Not Modify
' package org.allbinary.game.score.displayable
' juses HighScoresResultsListener LogUtil CommonStrings Command StringUtil HighScoresFactoryInterface HighScores HighScore AbeClientInformationInterface GameInfo HighScoresHelperBaseInterface CommandListener Exception HighScoreNamePersistanceSingleton StringMaker MyCanvas

Type HighScoreUtil Extends JObject Implements HighScoresResultsListener
    Field logUtil_t:LogUtil
    Field commonStrings_HighScoreUtil_t:CommonStrings
    Field highScoresFactoryInterface_HighScoreUtil_t:HighScoresFactoryInterface
    Field highScoresArray_HighScoreUtil:HighScores[]
    Field highScore_HighScoreUtil_t:HighScore
    Field abeClientInformation_HighScoreUtil:AbeClientInformationInterface
    Field gameInfo_HighScoreUtil_t:GameInfo
    Field highScoresHelper_HighScoreUtil:HighScoresHelperBaseInterface
    Field firstTime_HighScoreUtil:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HighScoreUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_HighScoreUtil_t = CommonStrings_S.getInstance()
        Self.firstTime_HighScoreUtil = True
    End Method
    

    Method jinit_HighScoreUtil:HighScoreUtil(highScoresFactoryInterface_l:HighScoresFactoryInterface, highScoresHelper:HighScoresHelperBaseInterface, abeClientInformation:AbeClientInformationInterface, gameInfo_l:GameInfo, cmdListener:CommandListener, name:String, highScore_l:HighScore)
        Self.jfields_HighScoreUtil()
        Self.highScoresFactoryInterface_HighScoreUtil_t = highScoresFactoryInterface_l
        Self.highScoresHelper_HighScoreUtil = highScoresHelper
        Self.highScoresArray_HighScoreUtil = Self.highScoresHelper_HighScoreUtil.getHighScoresArray()
        Self.highScore_HighScoreUtil_t = highScore_l
        Self.abeClientInformation_HighScoreUtil = abeClientInformation
        Self.gameInfo_HighScoreUtil_t = gameInfo_l
        Return Self
    End Method
    

    Method setHighScoresArray(highScoresArray:HighScores[])
        Self.highScoresArray_HighScoreUtil = highScoresArray
        Self.firstTime_HighScoreUtil = False
        Self.saveHighScore()
    End Method
    

    Method update(name:String)
        HighScoreNamePersistanceSingleton_S.getInstance().save(Self.abeClientInformation_HighScoreUtil, Self.gameInfo_HighScoreUtil_t, name)
        Self.highScore_HighScoreUtil_t.setName(name)
    End Method
    

    Method saveHighScore()
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.commonStrings_HighScoreUtil_t.START).append(StringUtil_S.getInstance().toString(Self.highScore_HighScoreUtil_t)).toString(), Self, "saveHighScore")
        Local size:Int = Self.highScoresArray_HighScoreUtil.Length
        If Self.firstTime_HighScoreUtil And (size = 0) Then
            Self.logUtil_t.putF("Games canvas did not give us any HighScores", Self, "saveHighScore")
            Self.highScoresFactoryInterface_HighScoreUtil_t.fetchHighScores(Self.gameInfo_HighScoreUtil_t, Self)
            Return
        End If
        Local highScores_l:HighScores
        Local highScoresAsString:String = ""
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            highScores_l = Self.highScoresArray_HighScoreUtil[index]
            highScores_l.addHighScore(Self.highScore_HighScoreUtil_t)
            highScoresAsString = highScores_l.toString()
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Added/Adding Score: ").append(highScoresAsString).toString(), Self, "saveHighScore")
                index :+ 1
            Wend
        End If
        Self.highScoresHelper_HighScoreUtil.setHighScoresArray(Self.highScoresArray_HighScoreUtil)
    End Method
    

    Method submit(myCanvas_l:MyCanvas)
        Local commandListener_l:CommandListener = myCanvas_l.getCustomCommandListener()
        commandListener_l.commandAction(HighScoreUtil_S.jc().SUBMIT_TEXTBOX_COMMAND, myCanvas_l)
    End Method
End Type

Type HighScoreUtil_S
    Global jinst:HighScoreUtil_S
    Field SUBMIT_TEXTBOX_COMMAND:Command

    Function jc:HighScoreUtil_S()
        If jinst = Null Then
            jinst = New HighScoreUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SUBMIT_TEXTBOX_COMMAND = New Command.jinit_Command("Submit", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
    End Method
End Type

