' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison.motion
' juses AllBinaryEventObject JLong MotionRectangles

Type MotionRectanglesResultsEvent Extends AllBinaryEventObject
    Field frame_MotionRectanglesResultsEvent:JLong
    Field motionRectangles_MotionRectanglesResultsEvent_t:MotionRectangles
    

    Method jinit_MotionRectanglesResultsEvent:MotionRectanglesResultsEvent(anyType:Object, frame:JLong, motionRectangles_l:MotionRectangles)
        Self.jinit_AllBinaryEventObject(anyType)
        Self.frame_MotionRectanglesResultsEvent = frame
        Self.setMotionRectangles(motionRectangles_l)
        Return Self
    End Method
    

    Method getMotionRectangles:MotionRectangles()
        Return Self.motionRectangles_MotionRectanglesResultsEvent_t
    End Method
    

    Method setMotionRectangles(motionRectangles_l:MotionRectangles)
        Self.motionRectangles_MotionRectanglesResultsEvent_t = motionRectangles_l
    End Method
    

    Method getFrame:JLong()
        Return Self.frame_MotionRectanglesResultsEvent
    End Method
End Type

Type MotionRectanglesResultsEvent_S
    Global jinst:MotionRectanglesResultsEvent_S

    Function jc:MotionRectanglesResultsEvent_S()
        If jinst = Null Then
            jinst = New MotionRectanglesResultsEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

