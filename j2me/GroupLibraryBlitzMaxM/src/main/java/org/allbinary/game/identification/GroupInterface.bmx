' Generated Code Do Not Modify
' package org.allbinary.game.identification
' juses

Interface GroupInterface
    Method getGroupName:String()
    Method getGroupId:Int()
End Interface

Type GroupInterface_S
    Global jinst:GroupInterface_S

    Function jc:GroupInterface_S()
        If jinst = Null Then
            jinst = New GroupInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

