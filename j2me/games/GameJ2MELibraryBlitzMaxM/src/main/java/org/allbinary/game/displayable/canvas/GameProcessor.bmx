' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses Processor AllBinaryGameCanvas Exception

Type GameProcessor Extends Processor
    Field gameCanvas_GameProcessor:AllBinaryGameCanvas
    

    Method jinit_GameProcessor:GameProcessor(gameCanvas:AllBinaryGameCanvas)
        Self.jinit_Processor()
        Self.gameCanvas_GameProcessor = gameCanvas
        Return Self
    End Method
    

    Method process()
        Self.gameCanvas_GameProcessor.processPlayingGame()
    End Method
End Type

Type GameProcessor_S
    Global jinst:GameProcessor_S

    Function jc:GameProcessor_S()
        If jinst = Null Then
            jinst = New GameProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

