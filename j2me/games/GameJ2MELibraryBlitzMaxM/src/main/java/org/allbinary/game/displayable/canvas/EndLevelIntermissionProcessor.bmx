' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses Processor AllBinaryGameCanvas Exception

Type EndLevelIntermissionProcessor Extends Processor
    Field gameCanvas_EndLevelIntermissionProcessor:AllBinaryGameCanvas
    

    Method jinit_EndLevelIntermissionProcessor:EndLevelIntermissionProcessor(gameCanvas:AllBinaryGameCanvas)
        Self.jinit_Processor()
        Self.gameCanvas_EndLevelIntermissionProcessor = gameCanvas
        Return Self
    End Method
    

    Method process()
        Self.gameCanvas_EndLevelIntermissionProcessor.processEndLevelIntermissionGameState()
    End Method
End Type

Type EndLevelIntermissionProcessor_S
    Global jinst:EndLevelIntermissionProcessor_S

    Function jc:EndLevelIntermissionProcessor_S()
        If jinst = Null Then
            jinst = New EndLevelIntermissionProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

