' Generated Code Do Not Modify
' package org.allbinary.input.automation.module
' juses ImageComparatorConstraintsInterface LogUtil BasicArrayList BasicArrayListD RuntimeException GPoint Color Rectangle RectangleCollisionUtil BufferedImage Exception

Type ImageComparatorConstraints Extends JObject Implements ImageComparatorConstraintsInterface
    Field logUtil_t:LogUtil
    Field avoidVector_ImageComparatorConstraints:BasicArrayList
    Field maxNonMatchingPixelDeltas_ImageComparatorConstraints:Int
    Field doImageComparisonEveryNthFrame_ImageComparatorConstraints:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageComparatorConstraints()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ImageComparatorConstraints:ImageComparatorConstraints(doImageComparisonEveryNthFrame:Int)
        Self.jfields_ImageComparatorConstraints()
        Self.doImageComparisonEveryNthFrame_ImageComparatorConstraints = doImageComparisonEveryNthFrame
        Self.setAvoidVector(New BasicArrayListD.jinit_BasicArrayListD())
        Return Self
    End Method
    

    Method getAvoidVector:BasicArrayList()
        Return Self.avoidVector_ImageComparatorConstraints
    End Method
    

    Method isColorAllowed:Int(frame:Int, point:GPoint, color_l:Color)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method isCollisionWithAvoidRectangles:Int(rectangle_l:Rectangle)
        Local isCollsionWithAvoidRectangles:Int = False
        Local avoidVector:BasicArrayList = Self.getAvoidVector()
        Local size:Int = avoidVector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local avoidRectangle:Rectangle = Rectangle(avoidVector.get(index))
            If RectangleCollisionUtil_S.isCollision(avoidRectangle, rectangle_l) Then
                isCollsionWithAvoidRectangles = True
            End If
                index :+ 1
            Wend
        End If
        Return isCollsionWithAvoidRectangles
    End Method
    

    Method isCollisionWithAvoidRectangles:Int(point:GPoint)
        Local isCollsionWithAvoidRectangles:Int = False
        Local avoidVector:BasicArrayList = Self.getAvoidVector()
        Local size:Int = avoidVector.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local avoidRectangle:Rectangle = Rectangle(avoidVector.get(index))
            If RectangleCollisionUtil_S.isCollision(avoidRectangle, point) Then
                isCollsionWithAvoidRectangles = True
                Exit jl2
            End If
                index :+ 1
            Wend
        End If
        Return isCollsionWithAvoidRectangles
    End Method
    

    Method setAvoidVector(avoidVector:BasicArrayList)
        Self.avoidVector_ImageComparatorConstraints = avoidVector
    End Method
    

    Method getMaxNonMatchingPixelDeltas:Int()
        Return Self.maxNonMatchingPixelDeltas_ImageComparatorConstraints
    End Method
    

    Method setMaxNonMatchingPixelDeltas(maxNonMatchingPixelDeltas:Int)
        Self.maxNonMatchingPixelDeltas_ImageComparatorConstraints = maxNonMatchingPixelDeltas
    End Method
    

    Method isFrameAllowed:Int(frame:Int)
        Local remainder:Int = ((frame + 1) Mod Self.doImageComparisonEveryNthFrame_ImageComparatorConstraints)
        Self.logUtil_t.putF(((((" Frame: " + String(frame)) + " remainder: ") + String(remainder)) + " this.doImageComparisonEveryNthFrame: ") + String(Self.doImageComparisonEveryNthFrame_ImageComparatorConstraints), Self, "isCollisionWithAvoidRectangles")
        If remainder = 0 Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method isImageValid:Int(bufferedImage_l:BufferedImage)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method log()
        Local avoidVector:BasicArrayList = Self.getAvoidVector()
        Local size:Int = avoidVector.size()
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            Local avoidRectangle:Rectangle = Rectangle(avoidVector.get(index))
            Self.logUtil_t.putF("Avoid Rectangle: " + JR.str(avoidRectangle), Self, "log")
                index :+ 1
            Wend
        End If
    End Method
End Type

Type ImageComparatorConstraints_S
    Global jinst:ImageComparatorConstraints_S

    Function jc:ImageComparatorConstraints_S()
        If jinst = Null Then
            jinst = New ImageComparatorConstraints_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

