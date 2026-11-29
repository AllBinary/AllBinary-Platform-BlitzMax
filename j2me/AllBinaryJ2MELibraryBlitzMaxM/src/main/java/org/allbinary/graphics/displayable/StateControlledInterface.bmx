' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable
' juses

Interface StateControlledInterface
    Method setState(state:Int)
End Interface

Type StateControlledInterface_S
    Global jinst:StateControlledInterface_S

    Function jc:StateControlledInterface_S()
        If jinst = Null Then
            jinst = New StateControlledInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

