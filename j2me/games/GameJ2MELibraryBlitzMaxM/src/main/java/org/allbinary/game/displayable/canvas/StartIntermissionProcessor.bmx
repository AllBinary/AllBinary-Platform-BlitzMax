' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses Processor LogUtil CommonStrings AllBinaryGameCanvas Exception

Type StartIntermissionProcessor Extends Processor
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field gameCanvas_StartIntermissionProcessor:AllBinaryGameCanvas
    Field WAIT_StartIntermissionProcessor:Long

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StartIntermissionProcessor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.WAIT_StartIntermissionProcessor = 5000:Long
    End Method
    

    Method jinit_StartIntermissionProcessor:StartIntermissionProcessor(gameCanvas:AllBinaryGameCanvas)
        Self.jinit_Processor()
        Self.jfields_StartIntermissionProcessor()
        Self.gameCanvas_StartIntermissionProcessor = gameCanvas
        Return Self
    End Method
    

    Method process()
        If Self.gameCanvas_StartIntermissionProcessor.getStartIntermissionInterface().getTimeDelayHelper().isElapsedTNT(Self.WAIT_StartIntermissionProcessor) Then
            Self.logUtil_t.putF("Intermission End", Self, Self.commonStrings_t.PROCESS_t)
            Self.gameCanvas_StartIntermissionProcessor.getStartIntermissionInterface().setEnabled(False)
        End If
    End Method
End Type

Type StartIntermissionProcessor_S
    Global jinst:StartIntermissionProcessor_S

    Function jc:StartIntermissionProcessor_S()
        If jinst = Null Then
            jinst = New StartIntermissionProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

