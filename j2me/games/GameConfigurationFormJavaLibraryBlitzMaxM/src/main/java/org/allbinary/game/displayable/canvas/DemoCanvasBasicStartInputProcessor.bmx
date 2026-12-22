' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses BasicMenuInputProcessor BasicArrayList RunnableCanvas GameKeyEvent StringMaker StringUtil GameInputStrings GameCommandsFactory NullCanvas Exception

Type DemoCanvasBasicStartInputProcessor Extends BasicMenuInputProcessor
    

    Method jinit_DemoCanvasBasicStartInputProcessor:DemoCanvasBasicStartInputProcessor(gameKeyEventList:BasicArrayList, gameCanvas:RunnableCanvas)
        Self.jinit_BasicMenuInputProcessor(gameKeyEventList, -1, gameCanvas)
        Return Self
    End Method
    

    Method processInputList:Int()
        Local list:BasicArrayList = Self.getGameKeyEventList()
        Local size:Int = list.size()
        Local gameKeyEvent_l:GameKeyEvent
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            gameKeyEvent_l = GameKeyEvent(list.objectArray[index])
            Local jhaN76916:String = New StringMaker.jinit_StringMaker().append("Start GameKey: ").append(StringUtil_S.getInstance().toString(gameKeyEvent_l)).toString(); Self.logUtil_t.putF(jhaN76916, Self, GameInputStrings_S.getInstance().PROCESS_INPUT)
                index :+ 1
            Wend
        End If
        Self.getCanvas().getCustomCommandListener().commandAction(GameCommandsFactory_S.getInstance().START_COMMAND, NullCanvas_S.jc().NULL_CANVAS)
        Return size
    End Method
End Type

Type DemoCanvasBasicStartInputProcessor_S
    Global jinst:DemoCanvasBasicStartInputProcessor_S

    Function jc:DemoCanvasBasicStartInputProcessor_S()
        If jinst = Null Then
            jinst = New DemoCanvasBasicStartInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

