' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison.motion
' juses CacheableInterface MotionRectangles JLong StringMaker

Type MotionRectanglesResultsFrameCacheable Extends JObject Implements CacheableInterface
    Field motionRectangles_MotionRectanglesResultsFrameCacheable_t:MotionRectangles
    Field frame_MotionRectanglesResultsFrameCacheable:JLong
    

    Method jinit_MotionRectanglesResultsFrameCacheable:MotionRectanglesResultsFrameCacheable(motionRectangles_l:MotionRectangles, frame:JLong)
        Self.frame_MotionRectanglesResultsFrameCacheable = frame
        Self.setMotionRectangles(motionRectangles_l)
        Return Self
    End Method
    

    Method getKey:Object()
        Return Self.frame_MotionRectanglesResultsFrameCacheable
    End Method
    

    Method getMotionRectangles:MotionRectangles()
        Return Self.motionRectangles_MotionRectanglesResultsFrameCacheable_t
    End Method
    

    Method setMotionRectangles(motionRectangles_l:MotionRectangles)
        Self.motionRectangles_MotionRectanglesResultsFrameCacheable_t = motionRectangles_l
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(JR.className(Self))
        stringBuffer.append(" Frame: ")
        stringBuffer.append(Self.getKey().toString())
        Return stringBuffer.toString()
    End Method
End Type

Type MotionRectanglesResultsFrameCacheable_S
    Global jinst:MotionRectanglesResultsFrameCacheable_S

    Function jc:MotionRectanglesResultsFrameCacheable_S()
        If jinst = Null Then
            jinst = New MotionRectanglesResultsFrameCacheable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

