' Generated Code Do Not Modify
' package org.allbinary.animation.image.sprite
' juses IndexedAnimation ColorCompositeInterface Sprite Image BasicColor Exception StringMaker CommonLabels AnimationBehavior BasicColorFactory Graphics PrimitiveIntUtil Throwable

Type SpriteIndexedAnimation Extends IndexedAnimation Implements ColorCompositeInterface
    Field sprite_t:Sprite
    Field image_t:Image
    Field basicColorArray_SpriteIndexedAnimation:BasicColor[]
    

    Method jinit_SpriteIndexedAnimation:SpriteIndexedAnimation(sprite_l:Sprite, image_l:Image, basicColorArray:BasicColor[], animationBehavior_l:AnimationBehavior)
        Self.jinit_IndexedAnimation(animationBehavior_l)
        Self.sprite_t = sprite_l
        Self.image_t = image_l
        Self.basicColorArray_SpriteIndexedAnimation = basicColorArray
        If (Self.basicColorArray_SpriteIndexedAnimation.Length <> 0) And (Self.getSize() <> Self.basicColorArray_SpriteIndexedAnimation.Length) Then
            Throw New Exception.jinit_Exception(New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().TOTAL_LABEL).appendint(Self.getSize()).append("!=").appendint(Self.basicColorArray_SpriteIndexedAnimation.Length).toString())
        End If
        Return Self
    End Method
    

    Method getAnimationSize:Int()
        Return Self.getSize()
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < Self.basicColorArray_SpriteIndexedAnimation.Length
            If basicColor_l = Self.basicColorArray_SpriteIndexedAnimation[index] Then
                Self.setFrame(index)
                Exit jl1
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method getBasicColorP:BasicColor()
        If Self.basicColorArray_SpriteIndexedAnimation.Length < Self.getFrame() Then
            Return BasicColor(JR.agetO(Self.basicColorArray_SpriteIndexedAnimation, Self.getFrame()))
        Else
            Return BasicColorFactory_S.getInstance().WHITE
        End If
        Return Null
    End Method
    

    Method paintFrame(graphics_l:Graphics, frame:Int, x:Int, y:Int)
        Self.setFrame(frame)
        Self.sprite_t.setPosition(x, y)
        Self.sprite_t.paint(graphics_l)
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Self.sprite_t.setPosition(x, y)
        Self.sprite_t.paint(graphics_l)
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.sprite_t.paint(graphics_l)
    End Method
    

    Method nextFrame()
        Self.sprite_t.nextFrame()
    End Method
    

    Method previousFrame()
        Self.sprite_t.prevFrame()
    End Method
    

    Method getSize:Int()
        Return Self.sprite_t.getRawFrameCount()
    End Method
    

    Method setFrame(frame:Int)
        Self.sprite_t.setFrame(frame)
    End Method
    

    Method getFrame:Int()
        Return Self.sprite_t.getFrame()
    End Method
    

    Method isLastFrame:Int()
        If Self.sprite_t.getFrame() = (Self.getSize() - 1) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method getLastFrame:Int()
        Return Self.getSize()
    End Method
    

    Method setSequence(sequence:Int[])
    End Method
    

    Method getSequence:Int[]()
        Return PrimitiveIntUtil_S.getArrayInstance()
    End Method
    

    Method close()
    End Method
    

    Method finalize()
    End Method
End Type

Type SpriteIndexedAnimation_S
    Global jinst:SpriteIndexedAnimation_S

    Function jc:SpriteIndexedAnimation_S()
        If jinst = Null Then
            jinst = New SpriteIndexedAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

