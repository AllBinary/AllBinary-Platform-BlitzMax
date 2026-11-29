' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses Processor AllBinaryGameCanvas ProgressCanvasFactory Exception

Type InitGameProcessor Extends Processor
    Field gameCanvas_InitGameProcessor:AllBinaryGameCanvas
    

    Method jinit_InitGameProcessor:InitGameProcessor(gameCanvas:AllBinaryGameCanvas)
        Self.jinit_Processor()
        Self.gameCanvas_InitGameProcessor = gameCanvas
        Return Self
    End Method
    

    Method process()
        If ProgressCanvasFactory_S.getInstance().isInGame() Then
            Self.gameCanvas_InitGameProcessor.setProcessGameProcessorInit()
        End If
    End Method
End Type

Type InitGameProcessor_S
    Global jinst:InitGameProcessor_S

    Function jc:InitGameProcessor_S()
        If jinst = Null Then
            jinst = New InitGameProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

