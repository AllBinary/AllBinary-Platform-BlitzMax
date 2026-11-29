' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses BasicArrayList Exception

Interface GameInputProcessorInterface
    Method onInput(list:BasicArrayList)
End Interface

Type GameInputProcessorInterface_S
    Global jinst:GameInputProcessorInterface_S

    Function jc:GameInputProcessorInterface_S()
        If jinst = Null Then
            jinst = New GameInputProcessorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

