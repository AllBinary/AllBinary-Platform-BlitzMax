' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison
' juses CacheableInterface JLong ImageComparisonResult StringMaker

Type ImageComparisonResultFrameCacheable Extends JObject Implements CacheableInterface
    Field frame_ImageComparisonResultFrameCacheable:JLong
    Field imageComparisonResult_ImageComparisonResultFrameCacheable_t:ImageComparisonResult
    

    Method jinit_ImageComparisonResultFrameCacheable:ImageComparisonResultFrameCacheable(imageComparisonResult_l:ImageComparisonResult, frame:JLong)
        Self.setImageComparisonResult(imageComparisonResult_l)
        Self.frame_ImageComparisonResultFrameCacheable = frame
        Return Self
    End Method
    

    Method getKey:Object()
        Return Self.frame_ImageComparisonResultFrameCacheable
    End Method
    

    Method getFrame:JLong()
        Return Self.frame_ImageComparisonResultFrameCacheable
    End Method
    

    Method setFrame(frame:JLong)
        Self.frame_ImageComparisonResultFrameCacheable = frame
    End Method
    

    Method getImageComparisonResult:ImageComparisonResult()
        Return Self.imageComparisonResult_ImageComparisonResultFrameCacheable_t
    End Method
    

    Method setImageComparisonResult(imageComparisonResult_l:ImageComparisonResult)
        Self.imageComparisonResult_ImageComparisonResultFrameCacheable_t = imageComparisonResult_l
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(JR.className(Self))
        stringBuffer.append(" Frame: ")
        stringBuffer.appendlong(Self.getFrame())
        Return stringBuffer.toString()
    End Method
End Type

Type ImageComparisonResultFrameCacheable_S
    Global jinst:ImageComparisonResultFrameCacheable_S

    Function jc:ImageComparisonResultFrameCacheable_S()
        If jinst = Null Then
            jinst = New ImageComparisonResultFrameCacheable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

