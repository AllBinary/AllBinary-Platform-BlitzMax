' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses GameInputProcessor InputFactory

Type GameInputProcessorUtil Extends JObject

    Method jinit_GameInputProcessorUtil:GameInputProcessorUtil()
        Return Self
    End Method
End Type

Type GameInputProcessorUtil_S
    Global jinst:GameInputProcessorUtil_S

    Function jc:GameInputProcessorUtil_S()
        If jinst = Null Then
            jinst = New GameInputProcessorUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function init(inputProcessorArray:GameInputProcessor[])
        Local noInputProcessor:GameInputProcessor = GameInputProcessor_S.getInstance()
        Local total:Int = InputFactory_S.getInstance().MAX
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < total
            Local inputProcessorCanBeNull:GameInputProcessor = inputProcessorArray[index]
            If inputProcessorCanBeNull = Null Then
                inputProcessorArray[index] = noInputProcessor
            End If
                index :+ 1
            Wend
        End If
    End Function
End Type

