' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison.motion
' juses BasicEventListenerInterface MotionRectanglesResultsEvent

Interface MotionRectanglesResultsListener Extends BasicEventListenerInterface
    Method onMotionRectanglesImageComparisonResultsEvent(motionRectanglesImageComparisonResultsEvent:MotionRectanglesResultsEvent)
End Interface

Type MotionRectanglesResultsListener_S
    Global jinst:MotionRectanglesResultsListener_S

    Function jc:MotionRectanglesResultsListener_S()
        If jinst = Null Then
            jinst = New MotionRectanglesResultsListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

