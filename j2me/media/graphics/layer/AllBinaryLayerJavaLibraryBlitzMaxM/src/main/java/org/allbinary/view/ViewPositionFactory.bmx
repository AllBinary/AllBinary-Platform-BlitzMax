' Generated Code Do Not Modify
' package org.allbinary.view
' juses ViewPositionFactoryInterface ViewPosition ViewPositionBase

Type ViewPositionFactory Extends JObject Implements ViewPositionFactoryInterface

    Method jinit_ViewPositionFactory:ViewPositionFactory()
        Return Self
    End Method
    

    Method getInstance:ViewPositionBase()
        Return ViewPosition_S.getInstanceD()
    End Method
End Type

Type ViewPositionFactory_S
    Global jinst:ViewPositionFactory_S

    Function jc:ViewPositionFactory_S()
        If jinst = Null Then
            jinst = New ViewPositionFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

