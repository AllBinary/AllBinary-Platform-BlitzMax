' Generated Code Do Not Modify
' package org.allbinary.view
' juses CenterStaticViewPositionFactory

Type CenterViewPositionFactory Extends CenterStaticViewPositionFactory

    Method jinit_CenterViewPositionFactory:CenterViewPositionFactory()
        Self.jinit_CenterStaticViewPositionFactory()
        Return Self
    End Method
End Type

Type CenterViewPositionFactory_S
    Global jinst:CenterViewPositionFactory_S

    Function jc:CenterViewPositionFactory_S()
        If jinst = Null Then
            jinst = New CenterViewPositionFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

