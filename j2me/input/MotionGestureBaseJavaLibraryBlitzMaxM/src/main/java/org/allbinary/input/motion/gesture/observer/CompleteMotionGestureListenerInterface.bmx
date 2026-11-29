' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture.observer
' juses BasicArrayList Exception

Interface CompleteMotionGestureListenerInterface
    Method onMotionGestureCompleted(list:BasicArrayList)
End Interface

Type CompleteMotionGestureListenerInterface_S
    Global jinst:CompleteMotionGestureListenerInterface_S

    Function jc:CompleteMotionGestureListenerInterface_S()
        If jinst = Null Then
            jinst = New CompleteMotionGestureListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

