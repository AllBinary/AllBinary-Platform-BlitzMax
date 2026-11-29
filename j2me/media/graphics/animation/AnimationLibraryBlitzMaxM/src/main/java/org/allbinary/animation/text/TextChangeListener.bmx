' Generated Code Do Not Modify
' package org.allbinary.animation.text
' juses

Type TextChangeListener Extends JObject

    Method jinit_TextChangeListener:TextChangeListener()
        Return Self
    End Method
    

    Method onMeasure()
    End Method
End Type

Type TextChangeListener_S
    Global jinst:TextChangeListener_S
    Field instance:TextChangeListener

    Function jc:TextChangeListener_S()
        If jinst = Null Then
            jinst = New TextChangeListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TextChangeListener.jinit_TextChangeListener()
    End Method
    

    Function getInstance:TextChangeListener()
        Return TextChangeListener_S.jc().instance
    End Function
End Type

