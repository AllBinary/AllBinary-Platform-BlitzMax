' Generated Code Do Not Modify
' package org.allbinary.animation
' juses IndexedAnimationInterface ColorCompositeInterface

Interface VectorAnimationInterface Extends IndexedAnimationInterface, ColorCompositeInterface
    Method getPoints:Int[][](frame:Int)
End Interface

Type VectorAnimationInterface_S
    Global jinst:VectorAnimationInterface_S

    Function jc:VectorAnimationInterface_S()
        If jinst = Null Then
            jinst = New VectorAnimationInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

