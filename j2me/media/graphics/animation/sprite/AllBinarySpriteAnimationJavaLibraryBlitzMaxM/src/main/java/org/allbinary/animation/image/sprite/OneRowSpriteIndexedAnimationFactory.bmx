' Generated Code Do Not Modify
' package org.allbinary.animation.image.sprite
' juses BaseImageAnimationFactory PrimitiveIntUtil Image AnimationBehaviorFactory Exception AnimationFactorySpriteScaleUtil Sprite SpriteIndexedAnimation BasicColorUtil AdjustedSpriteIndexedAnimation Animation

Type OneRowSpriteIndexedAnimationFactory Extends BaseImageAnimationFactory
    Field animationFactorySpriteScaleUtil_OneRowSpriteIndexedAnimationFactory_t:AnimationFactorySpriteScaleUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OneRowSpriteIndexedAnimationFactory()
        Self.animationFactorySpriteScaleUtil_OneRowSpriteIndexedAnimationFactory_t = AnimationFactorySpriteScaleUtil_S.getInstance()
    End Method
    

    Method jinit_OneRowSpriteIndexedAnimationFactory:OneRowSpriteIndexedAnimationFactory(image_l:Image, sequenceArray:Int[], width:Int, height:Int, dx:Int, dy:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jinit_BaseImageAnimationFactory(image_l, sequenceArray, width, height, dx, dy, animationBehaviorFactory_l)
        Self.jfields_OneRowSpriteIndexedAnimationFactory()
        Return Self
    End Method
    

    Method init(dx:Int, dy:Int)
        Self.animationFactoryInitializationVisitor_t.dx = dx
        Self.animationFactoryInitializationVisitor_t.dy = dy
    End Method
    

    Method initW(dx:Int)
        Self.init(dx, 0)
        Self.animationFactoryInitializationVisitor_t.dx :+ -(Self.animationFactoryInitializationVisitor_t.width Sar 2)
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local sprite_l:Sprite = Self.animationFactorySpriteScaleUtil_OneRowSpriteIndexedAnimationFactory_t.createImage(Self.getImage(), Self.animationFactoryInitializationVisitor_t.width, Self.animationFactoryInitializationVisitor_t.height, Self.scaleProperties_t.scaleWidth, Self.scaleProperties_t.scaleHeight)
        If (Self.animationFactoryInitializationVisitor_t.dx <> 0) Or (Self.animationFactoryInitializationVisitor_t.dy <> 0) Then
            Local jhaN75562:Image = Self.getImage(); Local jhaN75573:BasicColor[] = BasicColorUtil_S.getInstance().ZERO_ARRAY; Return New AdjustedSpriteIndexedAnimation.jinit_AdjustedSpriteIndexedAnimation(sprite_l, jhaN75562, jhaN75573, Self.animationFactoryInitializationVisitor_t.dx, Self.animationFactoryInitializationVisitor_t.dy, Self.animationBehaviorFactory_t.getOrCreateInstance())
        Else
            Local jhaN75474:Image = Self.getImage(); Local jhaN75485:BasicColor[] = BasicColorUtil_S.getInstance().ZERO_ARRAY; Return New SpriteIndexedAnimation.jinit_SpriteIndexedAnimation(sprite_l, jhaN75474, jhaN75485, Self.animationBehaviorFactory_t.getOrCreateInstance())
        End If
        Return Null
    End Method
End Type

Type OneRowSpriteIndexedAnimationFactory_S
    Global jinst:OneRowSpriteIndexedAnimationFactory_S

    Function jc:OneRowSpriteIndexedAnimationFactory_S()
        If jinst = Null Then
            jinst = New OneRowSpriteIndexedAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createFactoryDX:OneRowSpriteIndexedAnimationFactory(image_l:Image, dx:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Local jhaN73689:Int[] = PrimitiveIntUtil_S.getArrayInstance(); Local jhaN73705:Int = image_l.getHeight(); Local oneRowSpriteIndexedAnimationFactory_l:OneRowSpriteIndexedAnimationFactory = New OneRowSpriteIndexedAnimationFactory.jinit_OneRowSpriteIndexedAnimationFactory(image_l, jhaN73689, jhaN73705, image_l.getHeight(), 0, 0, animationBehaviorFactory_l)
        oneRowSpriteIndexedAnimationFactory_l.initW(dx)
        Return oneRowSpriteIndexedAnimationFactory_l
    End Function
    

    Function createFactoryDXY:OneRowSpriteIndexedAnimationFactory(image_l:Image, dx:Int, dy:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Local jhaN73969:Int[] = PrimitiveIntUtil_S.getArrayInstance(); Local jhaN73985:Int = image_l.getHeight(); Local oneRowSpriteIndexedAnimationFactory_l:OneRowSpriteIndexedAnimationFactory = New OneRowSpriteIndexedAnimationFactory.jinit_OneRowSpriteIndexedAnimationFactory(image_l, jhaN73969, jhaN73985, image_l.getHeight(), 0, 0, animationBehaviorFactory_l)
        oneRowSpriteIndexedAnimationFactory_l.init(dx, dy)
        Return oneRowSpriteIndexedAnimationFactory_l
    End Function
    

    Function createFactoryWH:OneRowSpriteIndexedAnimationFactory(image_l:Image, width:Int, height:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Return New OneRowSpriteIndexedAnimationFactory.jinit_OneRowSpriteIndexedAnimationFactory(image_l, PrimitiveIntUtil_S.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory_l)
    End Function
    

    Function createFactory:OneRowSpriteIndexedAnimationFactory(image_l:Image, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Local jhaN74485:Int[] = PrimitiveIntUtil_S.getArrayInstance(); Local jhaN74501:Int = image_l.getHeight(); Return New OneRowSpriteIndexedAnimationFactory.jinit_OneRowSpriteIndexedAnimationFactory(image_l, jhaN74485, jhaN74501, image_l.getHeight(), 0, 0, animationBehaviorFactory_l)
    End Function
End Type

