' Generated Code Do Not Modify
' package org.allbinary.animation
' juses VectorAnimation BasicColor

Interface VectorAnimationFactoryInterface
    Method getInstance:VectorAnimation(points:Int[][][], basicColor_l:BasicColor)
End Interface

Type VectorAnimationFactoryInterface_S
    Global jinst:VectorAnimationFactoryInterface_S

    Function jc:VectorAnimationFactoryInterface_S()
        If jinst = Null Then
            jinst = New VectorAnimationFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

