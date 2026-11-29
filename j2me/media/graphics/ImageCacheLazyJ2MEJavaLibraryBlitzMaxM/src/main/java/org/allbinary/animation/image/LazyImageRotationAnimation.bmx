' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses RotationAnimation LogUtil BaseImageAnimationFactory IndexedAnimation ScaleProperties AngleInfo AngleFactory CircularIndexUtil ImageCacheFactory ImageCache NullRotationAnimationFactory Exception Graphics AnimationBehavior GL BasicColor CommonSeps Image StringMaker

Type LazyImageRotationAnimation Extends RotationAnimation
    ' logUtil is the field of IndexedAnimation
    Field layoutIndex:Int
    Field instanceId:Int
    Field animationInterfaceFactoryInterface:BaseImageAnimationFactory
    Field NULL_INDEX_ANIMATION_LazyImageRotationAnimation:IndexedAnimation
    Field animation_LazyImageRotationAnimation:IndexedAnimation
    Field scaleProperties_t:ScaleProperties

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LazyImageRotationAnimation()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.scaleProperties_t = ScaleProperties_S.jc().instance
    End Method
    

    Method jinit_LazyImageRotationAnimation:LazyImageRotationAnimation(layoutIndex:Int, instanceId:Int, scaleProperties_l:ScaleProperties, animationInterfaceFactoryInterface:BaseImageAnimationFactory, animationBehavior_l:AnimationBehavior)
        Self.jinit_RotationAnimation(AngleInfo_S.getInstance(AngleFactory_S.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil_S.createInstance(4), animationBehavior_l)
        Self.jfields_LazyImageRotationAnimation()
        Self.layoutIndex = layoutIndex
        Self.instanceId = instanceId
        Self.animationInterfaceFactoryInterface = animationInterfaceFactoryInterface
        Local imageCache_l:ImageCache = ImageCacheFactory_S.getInstance()
        imageCache_l.add(Self)
        Self.scaleProperties_t = scaleProperties_l
        Self.NULL_INDEX_ANIMATION_LazyImageRotationAnimation = IndexedAnimation(NullRotationAnimationFactory_S.getFactoryInstance().getInstance(0))
        ' Java local class ActualRotationAnimation is not converted
        Self.animation_LazyImageRotationAnimation = New LazyImageRotationAnimation_ActualRotationAnimation.jinit_LazyImageRotationAnimation_ActualRotationAnimation(Self, Self)
        Return Self
    End Method
    

    Method setRealAnimation()
        Try
            Local animation:IndexedAnimation = Self.animation_LazyImageRotationAnimation
            Self.animationInterfaceFactoryInterface.setInitialScale(Self.scaleProperties_t)
            Self.animation_LazyImageRotationAnimation = IndexedAnimation(Self.animationInterfaceFactoryInterface.getInstance(Self.instanceId))
            Self.animation_LazyImageRotationAnimation.setState(animation)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, LazyImageRotationAnimation_S.jc().SET_REAL_ANIMATION, e)
        End Try
    End Method
    

    Method setScale(scaleX:Float, scaleY:Float)
        Self.animation_LazyImageRotationAnimation.setScale(scaleX, scaleY)
    End Method
    

    Method getAnimationBehavior:AnimationBehavior()
        Return Self.animation_LazyImageRotationAnimation.getAnimationBehavior()
    End Method
    

    Method set(gl_l:GL)
        Self.animation_LazyImageRotationAnimation.set(gl_l)
    End Method
    

    Method setAlpha(alpha:Int)
        Self.animation_LazyImageRotationAnimation.setAlpha(alpha)
    End Method
    

    Method setDx(dx:Int)
        Self.animation_LazyImageRotationAnimation.setDx(dx)
    End Method
    

    Method setDy(dy:Int)
        Self.animation_LazyImageRotationAnimation.setDy(dy)
    End Method
    

    Method setMaxScale(maxScaleX:Float, maxScaleY:Float)
        Self.animation_LazyImageRotationAnimation.setMaxScale(maxScaleX, maxScaleY)
    End Method
    

    Method nextRotation()
        Local rotationAnimation_l:RotationAnimation = (RotationAnimation(Self.animation_LazyImageRotationAnimation))
        rotationAnimation_l.nextRotation()
    End Method
    

    Method previousRotation()
        Local rotationAnimation_l:RotationAnimation = (RotationAnimation(Self.animation_LazyImageRotationAnimation))
        rotationAnimation_l.previousRotation()
    End Method
    

    Method nextRotationX()
        Local rotationAnimation_l:RotationAnimation = (RotationAnimation(Self.animation_LazyImageRotationAnimation))
        rotationAnimation_l.nextRotationX()
    End Method
    

    Method previousRotationX()
        Local rotationAnimation_l:RotationAnimation = (RotationAnimation(Self.animation_LazyImageRotationAnimation))
        rotationAnimation_l.previousRotationX()
    End Method
    

    Method nextRotationZ()
        Local rotationAnimation_l:RotationAnimation = (RotationAnimation(Self.animation_LazyImageRotationAnimation))
        rotationAnimation_l.nextRotationZ()
    End Method
    

    Method previousRotationZ()
        Local rotationAnimation_l:RotationAnimation = (RotationAnimation(Self.animation_LazyImageRotationAnimation))
        rotationAnimation_l.previousRotationZ()
    End Method
    

    Method changeBasicColor(basicColor_l:BasicColor)
        Self.animation_LazyImageRotationAnimation.changeBasicColor(basicColor_l)
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Self.animation_LazyImageRotationAnimation.getBasicColorP()
    End Method
    

    Method getChangeBasicColor:BasicColor()
        Return Self.animation_LazyImageRotationAnimation.getChangeBasicColor()
    End Method
    

    Method getChangeColor:Int()
        Return Self.animation_LazyImageRotationAnimation.getChangeColor()
    End Method
    

    Method getColor:Int()
        Return Self.animation_LazyImageRotationAnimation.getColor()
    End Method
    

    Method getDx:Int()
        Return Self.animation_LazyImageRotationAnimation.getDx()
    End Method
    

    Method getDy:Int()
        Return Self.animation_LazyImageRotationAnimation.getDy()
    End Method
    

    Method isThreed:Int()
        Return Self.animation_LazyImageRotationAnimation.isThreed()
    End Method
    

    Method nextFrame()
        Self.animation_LazyImageRotationAnimation.nextFrame()
    End Method
    

    Method reset()
        Self.animation_LazyImageRotationAnimation.reset()
    End Method
    

    Method setFrame(index:Int)
        Self.animation_LazyImageRotationAnimation.setFrame(index)
    End Method
    

    Method getFrame:Int()
        Return Self.animation_LazyImageRotationAnimation.getFrame()
    End Method
    

    Method getAnimationSize:Int()
        Return Self.animation_LazyImageRotationAnimation.getAnimationSize()
    End Method
    

    Method getSize:Int()
        Return Self.animation_LazyImageRotationAnimation.getSize()
    End Method
    

    Method previousFrame()
        Self.animation_LazyImageRotationAnimation.previousFrame()
    End Method
    

    Method isLastFrame:Int()
        Return Self.animation_LazyImageRotationAnimation.isLastFrame()
    End Method
    

    Method setSequence(sequence:Int[])
        Self.animation_LazyImageRotationAnimation.setSequence(sequence)
    End Method
    

    Method getSequence:Int[]()
        Return Self.animation_LazyImageRotationAnimation.getSequence()
    End Method
    

    Method getWidth:Int()
        Return Self.animation_LazyImageRotationAnimation.getWidth()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Try
            Self.animation_LazyImageRotationAnimation.paintXY(graphics_l, x, y)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.PROCESS, e)
        End Try
    End Method
    

    Method paintThreedXYZ(graphics_l:Graphics, x:Int, y:Int, z:Int)
        Try
            Self.animation_LazyImageRotationAnimation.paintThreedXYZ(graphics_l, x, y, z)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.PROCESS, e)
        End Try
    End Method
    

    Method toString:String()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Local image_l:Image = Self.animationInterfaceFactoryInterface.getImage()
        Return New StringMaker.jinit_StringMaker().append(Super.toString()).append(commonSeps_l.SPACE).append(image_l.getName()).append(commonSeps_l.SPACE).appendint(Int(image_l.getWidth())).append(commonSeps_l.SPACE).appendint(image_l.getHeight()).toString()
    End Method
End Type

Type LazyImageRotationAnimation_S
    Global jinst:LazyImageRotationAnimation_S
    Field SET_REAL_ANIMATION:String

    Function jc:LazyImageRotationAnimation_S()
        If jinst = Null Then
            jinst = New LazyImageRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SET_REAL_ANIMATION = "setRealAnimation"
    End Method
End Type

