' Generated Code Do Not Modify
' package org.allbinary.vector
' juses

Interface VectorInterface
    Method getPoints:Int[][](frame:Int)
    Method setPoints(currentPoints:Int[][][])
End Interface

Type VectorInterface_S
    Global jinst:VectorInterface_S

    Function jc:VectorInterface_S()
        If jinst = Null Then
            jinst = New VectorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

