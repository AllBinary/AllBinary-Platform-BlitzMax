' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses ResizableListenerInterface

Type ResizableEmptyListener Extends JObject Implements ResizableListenerInterface

    Method jinit_ResizableEmptyListener:ResizableEmptyListener()
        Return Self
    End Method
    

    Method onResizable(isResizable:Int)
    End Method
End Type

Type ResizableEmptyListener_S
    Global jinst:ResizableEmptyListener_S

    Function jc:ResizableEmptyListener_S()
        If jinst = Null Then
            jinst = New ResizableEmptyListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

