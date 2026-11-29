' Generated Code Do Not Modify
' package org.allbinary.animation
' juses SequentialAnimationInterface

Interface IndexedAnimationInterface Extends SequentialAnimationInterface
    Method reset()
    Method setFrame(index:Int)
    Method getFrame:Int()
End Interface

Type IndexedAnimationInterface_S
    Global jinst:IndexedAnimationInterface_S

    Function jc:IndexedAnimationInterface_S()
        If jinst = Null Then
            jinst = New IndexedAnimationInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

