' Generated Code Do Not Modify
' package org.eclipse.swt.widgets
' juses

Type SwtDisplay Extends JObject

    Method jinit_SwtDisplay:SwtDisplay()
        Return Self
    End Method
    

    Method sleep()
    End Method
End Type

Type SwtDisplay_S
    Global jinst:SwtDisplay_S

    Function jc:SwtDisplay_S()
        If jinst = Null Then
            jinst = New SwtDisplay_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

