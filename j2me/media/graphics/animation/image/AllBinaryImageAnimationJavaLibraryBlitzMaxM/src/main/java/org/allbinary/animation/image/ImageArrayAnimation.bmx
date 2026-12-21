' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses IndexedAnimation NullImage Image CircularIndexUtil AnimationBehavior Exception PrimitiveIntUtil Anchor Graphics

Type ImageArrayAnimation Extends IndexedAnimation
    Field imageArray_ImageArrayAnimation:Image[]
    Field totalFrames_ImageArrayAnimation:Int
    Field circularIndexUtil_t:CircularIndexUtil
    Field anchor_ImageArrayAnimation:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageArrayAnimation()
        Self.imageArray_ImageArrayAnimation = NullImage_S.jc().NULL_IMAGE_ARRAY
        Self.circularIndexUtil_t = CircularIndexUtil_S.jc().NULL_CIRCULAR_INDEX_UTIL
        Self.anchor_ImageArrayAnimation = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_ImageArrayAnimation:ImageArrayAnimation(imageArray:Image[], animationBehavior_l:AnimationBehavior)
        Self.jinit_IndexedAnimation(animationBehavior_l)
        Self.jfields_ImageArrayAnimation()
        Self.setImageArray(imageArray)
        Return Self
    End Method
    

    Method getAnimationSize:Int()
        Return Self.getSize()
    End Method
    

    Method nextFrame()
        Self.circularIndexUtil_t.next_()
    End Method
    

    Method previousFrame()
        Self.circularIndexUtil_t.previous()
    End Method
    

    Method setFrame(index:Int)
        Self.circularIndexUtil_t.setIndex(index)
    End Method
    

    Method getFrame:Int()
        Return Self.circularIndexUtil_t.getIndex()
    End Method
    

    Method getSize:Int()
        Return Self.totalFrames_ImageArrayAnimation
    End Method
    

    Method setSequence(sequence:Int[])
    End Method
    

    Method getSequence:Int[]()
        Return PrimitiveIntUtil_S.getArrayInstance()
    End Method
    

    Method getImage:Image(index:Int)
        Return Self.imageArray_ImageArrayAnimation[index]
    End Method
    

    Method getImageArray:Image[]()
        Return Self.imageArray_ImageArrayAnimation
    End Method
    

    Method setImageArray(imageArray:Image[])
        Self.imageArray_ImageArrayAnimation = imageArray
        Self.totalFrames_ImageArrayAnimation = imageArray.Length
        Self.circularIndexUtil_t = CircularIndexUtil_S.createInstance(Self.totalFrames_ImageArrayAnimation)
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        graphics_l.drawImage(Image(JR.agetO(Self.imageArray_ImageArrayAnimation, Self.circularIndexUtil_t.getIndex())), x, y, Self.anchor_ImageArrayAnimation)
    End Method
End Type

Type ImageArrayAnimation_S
    Global jinst:ImageArrayAnimation_S

    Function jc:ImageArrayAnimation_S()
        If jinst = Null Then
            jinst = New ImageArrayAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

