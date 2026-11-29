' Generated Code Do Not Modify
' package org.allbinary.graphics.canvas.transition.progress
' juses

Type ProgressEndListener Extends JObject

    Method jinit_ProgressEndListener:ProgressEndListener()
        Return Self
    End Method
    

    Method onEndEvent()
    End Method
End Type

Type ProgressEndListener_S
    Global jinst:ProgressEndListener_S
    Field instance:ProgressEndListener

    Function jc:ProgressEndListener_S()
        If jinst = Null Then
            jinst = New ProgressEndListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ProgressEndListener.jinit_ProgressEndListener()
    End Method
End Type

