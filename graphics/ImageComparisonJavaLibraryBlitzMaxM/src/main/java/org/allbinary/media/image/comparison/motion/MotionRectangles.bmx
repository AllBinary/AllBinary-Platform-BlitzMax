' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison.motion
' juses BasicArrayList ImageComparisonResult BasicArrayListD Exception

Type MotionRectangles Extends JObject
    Field name_MotionRectangles:String
    Field rectangleVector_MotionRectangles:BasicArrayList
    Field imageComparisonResult_MotionRectangles_t:ImageComparisonResult
    Field MAX_PIXEL_DISTANCE_THRESHOLD:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MotionRectangles()
        Self.MAX_PIXEL_DISTANCE_THRESHOLD = 2
    End Method
    

    Method jinit_MotionRectangles:MotionRectangles(name:String, imageComparisonResult_l:ImageComparisonResult)
        Self.jfields_MotionRectangles()
        Self.name_MotionRectangles = name
        Self.setImageComparisonResult(imageComparisonResult_l)
        Self.setVector(New BasicArrayListD.jinit_BasicArrayListD())
        Return Self
    End Method
    

    Method getVector:BasicArrayList()
        Return Self.rectangleVector_MotionRectangles
    End Method
    

    Method setVector(rectangleVector:BasicArrayList)
        Self.rectangleVector_MotionRectangles = rectangleVector
    End Method
    

    Method getName:String()
        Return Self.name_MotionRectangles
    End Method
    

    Method getImageComparisonResult:ImageComparisonResult()
        Return Self.imageComparisonResult_MotionRectangles_t
    End Method
    

    Method setImageComparisonResult(imageComparisonResult_l:ImageComparisonResult)
        Self.imageComparisonResult_MotionRectangles_t = imageComparisonResult_l
    End Method
End Type

Type MotionRectangles_S
    Global jinst:MotionRectangles_S

    Function jc:MotionRectangles_S()
        If jinst = Null Then
            jinst = New MotionRectangles_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

