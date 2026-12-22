' Generated Code Do Not Modify
' package org.allbinary.animation
' juses AnimationInterfaceFactoryInterface NullUtil BasicColorFactory BasicColor AnimationBehaviorFactory VectorRotationAnimation Animation Exception ScaleProperties

Type VectorRotationAnimationInterfaceFactory Extends JObject Implements AnimationInterfaceFactoryInterface
    Field currentPoints_VectorRotationAnimationInterfaceFactory:Int[][][]
    Field basicColor_VectorRotationAnimationInterfaceFactory_t:BasicColor
    Field animationBehaviorFactory_t:AnimationBehaviorFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_VectorRotationAnimationInterfaceFactory()
        Self.currentPoints_VectorRotationAnimationInterfaceFactory = NullUtil_S.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY
        Self.basicColor_VectorRotationAnimationInterfaceFactory_t = BasicColorFactory_S.getInstance().WHITE
    End Method
    

    Method jinit_VectorRotationAnimationInterfaceFactory:VectorRotationAnimationInterfaceFactory(currentPoints:Int[][][], basicColor_l:BasicColor, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jfields_VectorRotationAnimationInterfaceFactory()
        Self.currentPoints_VectorRotationAnimationInterfaceFactory = currentPoints
        Self.setBasicColorP(basicColor_l)
        Self.animationBehaviorFactory_t = animationBehaviorFactory_l
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local jhaN68643:BasicColor = Self.getBasicColorP(); Return New VectorRotationAnimation.jinit_VectorRotationAnimation(Self.currentPoints_VectorRotationAnimationInterfaceFactory, jhaN68643, Self.animationBehaviorFactory_t.getOrCreateInstance())
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Self.basicColor_VectorRotationAnimationInterfaceFactory_t = basicColor_l
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Self.basicColor_VectorRotationAnimationInterfaceFactory_t
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
    End Method
End Type

Type VectorRotationAnimationInterfaceFactory_S
    Global jinst:VectorRotationAnimationInterfaceFactory_S

    Function jc:VectorRotationAnimationInterfaceFactory_S()
        If jinst = Null Then
            jinst = New VectorRotationAnimationInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

