' Generated Code Do Not Modify
' package org.allbinary.animation
' juses ProceduralAnimationInterfaceFactoryInterface VectorExplosionGenerator BasicColorFactory BasicColor AnimationBehaviorFactory VectorAnimationInterface VectorRotationAnimation Animation Exception

Type VectorExplosionAnimationFactory Extends JObject Implements ProceduralAnimationInterfaceFactoryInterface
    Field vectorExplosionGenerator_VectorExplosionAnimationFactory_t:VectorExplosionGenerator
    Field basicColor_VectorExplosionAnimationFactory_t:BasicColor
    Field animationBehaviorFactory_t:AnimationBehaviorFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_VectorExplosionAnimationFactory()
        Self.vectorExplosionGenerator_VectorExplosionAnimationFactory_t = VectorExplosionGenerator_S.getInstance()
        Self.basicColor_VectorExplosionAnimationFactory_t = BasicColorFactory_S.getInstance().WHITE
    End Method
    

    Method jinit_VectorExplosionAnimationFactory:VectorExplosionAnimationFactory(basicColor_l:BasicColor, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jfields_VectorExplosionAnimationFactory()
        Self.animationBehaviorFactory_t = animationBehaviorFactory_l
        Self.setBasicColorP(basicColor_l)
        Return Self
    End Method
    

    Method getInstanceAnimation:Animation(animationInterface:Animation)
        Local vectorRotationAnimationInterface:VectorAnimationInterface = VectorAnimationInterface(animationInterface)
        Local frame:Int = vectorRotationAnimationInterface.getFrame()
        Local framePoints:Int[][] = vectorRotationAnimationInterface.getPoints(frame)
        Local points:Int[][][] = Self.vectorExplosionGenerator_VectorExplosionAnimationFactory_t.getInstance(framePoints, 6, Self.vectorExplosionGenerator_VectorExplosionAnimationFactory_t.ROTATION)
        Local jhaN68700:BasicColor = Self.getBasicColorP(); Return New VectorRotationAnimation.jinit_VectorRotationAnimation(points, jhaN68700, Self.animationBehaviorFactory_t.getOrCreateInstance())
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Self.basicColor_VectorExplosionAnimationFactory_t = basicColor_l
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Self.basicColor_VectorExplosionAnimationFactory_t
    End Method
End Type

Type VectorExplosionAnimationFactory_S
    Global jinst:VectorExplosionAnimationFactory_S

    Function jc:VectorExplosionAnimationFactory_S()
        If jinst = Null Then
            jinst = New VectorExplosionAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

