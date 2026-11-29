' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison.motion
' juses MotionRectangles LogUtil MotionRectangleConstraintsInterface Exception BufferedImage BasicArrayListD BasicArrayList MotionRectangle Rectangle

Type ConstrainedMotionRectangles Extends MotionRectangles
    Field logUtil_t:LogUtil
    Field motionRectangleConstraintsInterface_ConstrainedMotionRectangles_t:MotionRectangleConstraintsInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ConstrainedMotionRectangles()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ConstrainedMotionRectangles:ConstrainedMotionRectangles(motionRectangleConstraintsInterface_l:MotionRectangleConstraintsInterface, motionRectangles_l:MotionRectangles)
        Self.jinit_MotionRectangles(ConstrainedMotionRectangles_S.jc().NAME, motionRectangles_l.getImageComparisonResult())
        Self.jfields_ConstrainedMotionRectangles()
        Self.setMotionRectangleConstraintsInterface(motionRectangleConstraintsInterface_l)
        Return Self
    End Method
    

    Method applyMotionRectangleConstraints(motionRectangles_l:MotionRectangles)
        Self.logUtil_t.putF("Start - Size Before: " + String(motionRectangles_l.getVector().size()), Self, "applyMotionRectangleConstraints")
        Local bufferedImageArray:BufferedImage[] = motionRectangles_l.getImageComparisonResult().getBufferedImages()
        Local bufferedImage_l:BufferedImage = bufferedImageArray[1]
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local vector2:BasicArrayList = motionRectangles_l.getVector()
        Local size:Int = vector2.size()
        If 1 Then
            Local index:Int = 0
            Local jfirst_jl1:Int = 1
            #jl1
            While jr_true
                If jfirst_jl1 Then
                    jfirst_jl1 = 0
                Else
                    index :+ 1
                End If
                If Not (index < size) Then Exit jl1
            Local motionRectangle_l:MotionRectangle = MotionRectangle(vector2.get(index))
            Local rectangle_l:Rectangle = motionRectangle_l.getRectangle()
            Local isTooSmall:Int = Self.getMotionRectangleConstraintsInterface().isTooSmall(rectangle_l)
            If isTooSmall Then
                Continue jl1
            End If
            Local isAreaTooSmall:Int = Self.getMotionRectangleConstraintsInterface().isAreaTooSmall(rectangle_l)
            If isAreaTooSmall Then
                Continue jl1
            End If
            Local isTooBig:Int = Self.getMotionRectangleConstraintsInterface().isTooBig(rectangle_l)
            If isTooBig Then
                Continue jl1
            End If
            Local isValid:Int = Self.getMotionRectangleConstraintsInterface().isValid(Self.getImageComparisonResult().getFrameTwo(), bufferedImage_l, motionRectangle_l.getRectangle())
            If (Not isValid) Then
                Continue jl1
            End If
            If (((Not isTooSmall) And (Not isAreaTooSmall)) And (Not isTooBig)) And isValid Then
                vector.add(motionRectangle_l)
            End If
            Wend
        End If
        Self.setVector(vector)
    End Method
    

    Method getMotionRectangleConstraintsInterface:MotionRectangleConstraintsInterface()
        Return Self.motionRectangleConstraintsInterface_ConstrainedMotionRectangles_t
    End Method
    

    Method setMotionRectangleConstraintsInterface(motionRectangleConstraintsInterface_l:MotionRectangleConstraintsInterface)
        Self.motionRectangleConstraintsInterface_ConstrainedMotionRectangles_t = motionRectangleConstraintsInterface_l
    End Method
End Type

Type ConstrainedMotionRectangles_S
    Global jinst:ConstrainedMotionRectangles_S
    Field NAME:String

    Function jc:ConstrainedMotionRectangles_S()
        If jinst = Null Then
            jinst = New ConstrainedMotionRectangles_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "constrainedMotionRectangles_"
    End Method
End Type

