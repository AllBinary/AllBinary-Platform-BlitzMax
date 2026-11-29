' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http
' juses DefaultFileItemFactory

Type AbFileItemFactory Extends DefaultFileItemFactory
    

    Method jinit_AbFileItemFactory:AbFileItemFactory()
        Self.jinit_DefaultFileItemFactory()
        Return Self
    End Method
End Type

Type AbFileItemFactory_S
    Global jinst:AbFileItemFactory_S

    Function jc:AbFileItemFactory_S()
        If jinst = Null Then
            jinst = New AbFileItemFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

