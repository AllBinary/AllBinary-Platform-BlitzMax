' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ImageAnimation CircularIndexUtil Image AnimationBehavior Exception Graphics

Type ImageSegmentAnimation Extends ImageAnimation
    Field startX_ImageSegmentAnimation:Int
    Field startY_ImageSegmentAnimation:Int
    Field drawWidth_ImageSegmentAnimation:Int
    Field drawHeight_ImageSegmentAnimation:Int
    Field circularIndexUtil_ImageSegmentAnimation_t:CircularIndexUtil
    Field sequenceArray_ImageSegmentAnimation:Int[]
    

    Method jinit_ImageSegmentAnimation:ImageSegmentAnimation(image_l:Image, sequenceArray:Int[], animationBehavior_l:AnimationBehavior)
        Self.jinit_ImageAnimation(image_l, animationBehavior_l)
        Self.startX_ImageSegmentAnimation = 0
        Self.startY_ImageSegmentAnimation = 0
        Self.drawWidth_ImageSegmentAnimation = Self.getImage().getWidth()
        Self.drawHeight_ImageSegmentAnimation = Self.getImage().getHeight()
        Self.circularIndexUtil_ImageSegmentAnimation_t = CircularIndexUtil_S.createInstance(Self.drawHeight_ImageSegmentAnimation)
        Self.sequenceArray_ImageSegmentAnimation = sequenceArray
        Return Self
    End Method
    

    Method nextFrame()
        Self.circularIndexUtil_ImageSegmentAnimation_t.next_()
    End Method
    

    Method previousFrame()
        Self.circularIndexUtil_ImageSegmentAnimation_t.previous()
    End Method
    

    Method setFrame(index:Int)
        Self.circularIndexUtil_ImageSegmentAnimation_t.setIndex(index)
    End Method
    

    Method getFrame:Int()
        Return Self.circularIndexUtil_ImageSegmentAnimation_t.getIndex()
    End Method
    

    Method getSize:Int()
        Return Self.circularIndexUtil_ImageSegmentAnimation_t.getSize()
    End Method
    

    Method setSequence(sequenceArray:Int[])
        Self.sequenceArray_ImageSegmentAnimation = sequenceArray
    End Method
    

    Method getSequence:Int[]()
        Return Self.sequenceArray_ImageSegmentAnimation
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
    End Method
    

    Method getStartX:Int()
        Return Self.startX_ImageSegmentAnimation
    End Method
    

    Method setStartX(startX:Int)
        Self.startX_ImageSegmentAnimation = startX
    End Method
    

    Method getStartY:Int()
        Return Self.startY_ImageSegmentAnimation
    End Method
    

    Method setStartY(startY:Int)
        Self.startY_ImageSegmentAnimation = startY
    End Method
    

    Method getDrawWidth:Int()
        Return Self.drawWidth_ImageSegmentAnimation
    End Method
    

    Method setDrawWidth(drawWidth:Int)
        Self.drawWidth_ImageSegmentAnimation = drawWidth
    End Method
    

    Method getDrawHeight:Int()
        Return Self.drawHeight_ImageSegmentAnimation
    End Method
    

    Method setDrawHeight(drawHeight:Int)
        Self.drawHeight_ImageSegmentAnimation = drawHeight
    End Method
End Type

Type ImageSegmentAnimation_S
    Global jinst:ImageSegmentAnimation_S

    Function jc:ImageSegmentAnimation_S()
        If jinst = Null Then
            jinst = New ImageSegmentAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

