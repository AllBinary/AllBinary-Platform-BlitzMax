' Generated Code Do Not Modify
' package org.allbinary.animation
' juses AnimationInterfaceFactoryInterface BasicColorFactory BasicColor AnimationBehaviorFactory VectorAnimation Animation Exception ScaleProperties

Type VectorAnimationInterfaceFactory Extends JObject Implements AnimationInterfaceFactoryInterface
    Field currentPoints_VectorAnimationInterfaceFactory:Int[][][]
    Field basicColor_VectorAnimationInterfaceFactory_t:BasicColor
    Field animationBehaviorFactory_t:AnimationBehaviorFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_VectorAnimationInterfaceFactory()
        Self.basicColor_VectorAnimationInterfaceFactory_t = BasicColorFactory_S.getInstance().WHITE
    End Method
    

    Method jinit_VectorAnimationInterfaceFactory:VectorAnimationInterfaceFactory(currentPoints:Int[][][], basicColor_l:BasicColor, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jfields_VectorAnimationInterfaceFactory()
        Self.currentPoints_VectorAnimationInterfaceFactory = currentPoints
        Self.setBasicColorP(basicColor_l)
        Self.animationBehaviorFactory_t = animationBehaviorFactory_l
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local jhaN68052:BasicColor = Self.getBasicColorP(); Return New VectorAnimation.jinit_VectorAnimation(Self.currentPoints_VectorAnimationInterfaceFactory, jhaN68052, Self.animationBehaviorFactory_t.getOrCreateInstance())
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Self.basicColor_VectorAnimationInterfaceFactory_t = basicColor_l
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Self.basicColor_VectorAnimationInterfaceFactory_t
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
    End Method
End Type

Type VectorAnimationInterfaceFactory_S
    Global jinst:VectorAnimationInterfaceFactory_S

    Function jc:VectorAnimationInterfaceFactory_S()
        If jinst = Null Then
            jinst = New VectorAnimationInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

