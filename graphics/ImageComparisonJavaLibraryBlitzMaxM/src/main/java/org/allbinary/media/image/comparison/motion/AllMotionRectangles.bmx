' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison.motion
' juses MotionRectangles ImageComparisonResult Exception BasicArrayList PixelDelta MotionRectangle Rectangle

Type AllMotionRectangles Extends MotionRectangles
    

    Method jinit_AllMotionRectangles:AllMotionRectangles(imageComparisonResult_l:ImageComparisonResult)
        Self.jinit_MotionRectangles(AllMotionRectangles_S.jc().NAME, imageComparisonResult_l)
        Self.createMotionRectangles(imageComparisonResult_l)
        Return Self
    End Method
    

    Method createMotionRectangles(imageComparisonInfo:ImageComparisonResult)
        Local vector:BasicArrayList = imageComparisonInfo.getNonMatchingPixelVector()
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local pixelDelta_l:PixelDelta = PixelDelta(vector.get(index))
            Self.addPixelDeltaToAMotionRectangle(pixelDelta_l)
                index :+ 1
            Wend
        End If
    End Method
    

    Method addPixelDeltaToExistingMotionRectangle:Int(pixelDelta_l:PixelDelta)
        Local vector:BasicArrayList = Self.getVector()
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local motionRectangle_l:MotionRectangle = MotionRectangle(vector.get(index))
            If Self.shouldPixelDeltaPartOfMotionRectangle(motionRectangle_l, pixelDelta_l) Then
                Local newWidth:Int = pixelDelta_l.getPoint().getX() - motionRectangle_l.getRectangle().x
                Local newHeight:Int = pixelDelta_l.getPoint().getY() - motionRectangle_l.getRectangle().y
                If newWidth < motionRectangle_l.getRectangle().width Then
                    newWidth = motionRectangle_l.getRectangle().width
                End If
                If newHeight < motionRectangle_l.getRectangle().height Then
                    newHeight = motionRectangle_l.getRectangle().height
                End If
                motionRectangle_l.getRectangle().setSize(newWidth, newHeight)
                Return True
            End If
                index :+ 1
            Wend
        End If
        Return False
    End Method
    

    Method addPixelDeltaToAMotionRectangle(pixelDelta_l:PixelDelta)
        If (Not Self.addPixelDeltaToExistingMotionRectangle(pixelDelta_l)) Then
            Local newRectangle:Rectangle = New Rectangle.jinit_Rectangle(pixelDelta_l.getPoint().getX(), pixelDelta_l.getPoint().getY(), 1, 1)
            Local motionRectangle_l:MotionRectangle = New MotionRectangle.jinit_MotionRectangle(newRectangle)
            motionRectangle_l.getPixelDeltaVector().add(pixelDelta_l)
            Self.getVector().add(motionRectangle_l)
        End If
    End Method
    

    Method shouldPixelDeltaPartOfMotionRectangle:Int(motionRectangle_l:MotionRectangle, pixelDelta_l:PixelDelta)
        Local isPixelLeftOfTheRectangle:Int = False
        If motionRectangle_l.getRectangle().y > pixelDelta_l.getPoint().getY() Then
            Throw New Exception.jinit_Exception("PixelAboveTheRectangle")
        End If
        If motionRectangle_l.getRectangle().x > pixelDelta_l.getPoint().getX() Then
            isPixelLeftOfTheRectangle = True
        End If
        If (Not isPixelLeftOfTheRectangle) Then
            Return Self.isPixelDeltaLikelyPartOfMotionRectangle(motionRectangle_l, pixelDelta_l)
        End If
        Return False
    End Method
    

    Method isPixelDeltaLikelyPartOfMotionRectangle:Int(motionRectangle_l:MotionRectangle, pixelDelta_l:PixelDelta)
        Local maxX:Int = motionRectangle_l.getRectangle().x + motionRectangle_l.getRectangle().width
        Local maxY:Int = motionRectangle_l.getRectangle().y + motionRectangle_l.getRectangle().height
        Local horizontalDistance:Int = pixelDelta_l.getPoint().getX() - maxX
        Local verticalDistance:Int = pixelDelta_l.getPoint().getY() - maxY
        If (horizontalDistance < Self.MAX_PIXEL_DISTANCE_THRESHOLD) And (verticalDistance < Self.MAX_PIXEL_DISTANCE_THRESHOLD) Then
            Return True
        End If
        Return False
    End Method
End Type

Type AllMotionRectangles_S
    Global jinst:AllMotionRectangles_S
    Field NAME:String

    Function jc:AllMotionRectangles_S()
        If jinst = Null Then
            jinst = New AllMotionRectangles_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "allMotionRectangles_"
    End Method
End Type

